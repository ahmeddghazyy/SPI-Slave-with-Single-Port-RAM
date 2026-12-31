# SPI-Slave-with-Single-Port-RAM

**SPI slave interface with a 256 × 8 single-port synchronous RAM, written in Verilog HDL. The design includes an FSM-based SPI slave, a testbench simulated in QuestaSim and Vivado, Basys 3 (Artix-7) constraints with an ILA debug core, and the Vivado implementation outputs and results.**

Author: **Ahmed Ghazy**.

[[Introduction](#introduction)] [[Repository layout](#repository-layout)] [[Architecture](#architecture)] [[SPI protocol](#spi-protocol)] [[SPI slave FSM](#spi-slave-fsm)] [[Single-port RAM](#single-port-ram)] [[Verification](#verification)] [[FPGA implementation](#fpga-implementation)] [[Vivado results](#vivado-results)] [[Run it yourself](#run-it-yourself)] [[License and citation](#license-and-citation)]

## Introduction

This repository contains a complete digital design flow for an **SPI slave connected to a single-port RAM**, from RTL to FPGA:

1. An **SPI slave** written as a finite state machine (FSM). It receives 10-bit frames on MOSI and sends 8-bit read data back on MISO.
2. A **256 × 8 single-port synchronous RAM**. It decodes the two command bits of each frame to write an address, write data, read an address or read data.
3. A **top-level wrapper** that connects the two blocks through a register stage.
4. A **testbench** that preloads the memory and runs write and read transactions in QuestaSim or the Vivado simulator.
5. **FPGA implementation** on a Xilinx Artix-7 (Basys 3 board) with Vivado, including pin constraints, an **Integrated Logic Analyzer (ILA)** debug core and the generated bitstream.

The FSM encoding is set with the `fsm_encoding` synthesis attribute. Gray, one-hot and sequential encodings were compared for timing; the version in this repository uses **gray** encoding.

This work is licensed under **CC BY-NC 4.0**. You may use and adapt it for non-commercial purposes if you credit the author. See [License and citation](#license-and-citation).

| Block | File | Description |
|-------|------|-------------|
| SPI slave | [rtl/spi.v](rtl/spi.v) | 5-state FSM: serial-to-parallel (MOSI) and parallel-to-serial (MISO) |
| Single-port RAM | [rtl/ram.v](rtl/ram.v) | 256 × 8 synchronous RAM with command decoding |
| Top level | [rtl/SPI_wrapper.v](rtl/SPI_wrapper.v) | Connects SPI and RAM through a register stage |
| Testbench | [tb/SPItest.v](tb/SPItest.v) | Write / read transactions with MISO checks |
| Constraints | [constraints/Constraints_SPI.xdc](constraints/Constraints_SPI.xdc) | Basys 3 pins, 100 MHz clock, ILA debug core |

## Repository layout

```
SPI-Slave-with-Single-Port-RAM/
├── rtl/                     synthesizable Verilog
│   ├── spi.v                SPI slave FSM
│   ├── ram.v                256 x 8 single-port synchronous RAM
│   └── SPI_wrapper.v        top level (SPI + RAM)
├── tb/
│   └── SPItest.v            testbench
├── sim/                     QuestaSim / ModelSim
│   ├── run.do               compile + simulate + waveform script
│   └── mem.dat              initial RAM contents ($readmemh)
├── constraints/
│   └── Constraints_SPI.xdc  Basys 3 pin map, clock and ILA debug core
├── impl/                    Vivado 2018.2 outputs
│   ├── project_viv.v        post-implementation Verilog netlist
│   ├── project_netlist_viv.edn   EDIF netlist
│   └── write_bitstream.pb   bitstream generation report
├── docs/images/             Vivado screenshots used in this README
├── CITATION.cff
└── LICENSE
```

## Architecture

```mermaid
flowchart LR
    M["SPI master"] -- "MOSI, SS_n" --> S["SPI slave FSM<br/>(spi.v)"]
    S -- "MISO" --> M
    S -- "rx_data[9:0], rx_valid" --> B["Register stage<br/>(SPI_wrapper.v)"]
    B -- "din[9:0], rx_valid" --> R["Single-port RAM<br/>256 x 8 (ram.v)"]
    R -- "dout[7:0] = tx_data, tx_valid" --> S
```

| Port | Direction | Width | Description |
|------|:---------:|:-----:|-------------|
| `clk` | in | 1 | System clock (100 MHz on Basys 3) |
| `rst_n` | in | 1 | Active-low synchronous reset |
| `SS_n` | in | 1 | Slave select, active low. Pulling it low starts a frame; pulling it high ends it |
| `MOSI` | in | 1 | Master out, slave in (sampled on the rising clock edge) |
| `MISO` | out | 1 | Master in, slave out (registered output) |

Internal interface between the SPI slave and the RAM:

| Signal | Width | Description |
|--------|:-----:|-------------|
| `rx_data` | 10 | Received frame: `[9:8]` command, `[7:0]` address or data |
| `rx_valid` | 1 | A complete frame is ready for the RAM |
| `tx_data` | 8 | Byte read from the RAM, to be sent on MISO |
| `tx_valid` | 1 | `tx_data` is valid |

## SPI protocol

A transaction starts when the master pulls `SS_n` low. The first bit on MOSI selects the path, and the next 10 bits are the frame, MSB first:

```
SS_n  ‾‾‾\______________________________________________/‾‾‾
MOSI       | sel | c1 | c0 | d7 | d6 | ... | d1 | d0 |
             0 = write path, 1 = read path
             c1 c0 = command, d7..d0 = address or data
```

| `din[9:8]` | Command | First bit | RAM action |
|:----------:|---------|:---------:|------------|
| `00` | Write address | 0 | Store `din[7:0]` as the write address |
| `01` | Write data | 0 | `mem[write address] <= din[7:0]` |
| `10` | Read address | 1 | Store `din[7:0]` as the read address |
| `11` | Read data | 1 | `dout <= mem[read address]`, `tx_valid <= 1`; the byte is shifted out on MISO, MSB first |

A complete write is two transactions (write address, then write data). A complete read is also two transactions (read address, then read data).

## SPI slave FSM

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> CHK_CMD : SS_n = 0
    CHK_CMD --> WRITE : SS_n = 0, MOSI = 0
    CHK_CMD --> READ_ADD : SS_n = 0, MOSI = 1, no read address yet
    CHK_CMD --> READ_DATA : SS_n = 0, MOSI = 1, read address received
    CHK_CMD --> IDLE : SS_n = 1
    WRITE --> IDLE : SS_n = 1
    READ_ADD --> IDLE : SS_n = 1
    READ_DATA --> IDLE : SS_n = 1
```

| State | Code in RTL | Function |
|-------|:-----------:|----------|
| `IDLE` | `000` | Waits for `SS_n` to go low; clears counters (and registers on reset) |
| `CHK_CMD` | `001` | Reads the first MOSI bit to choose the write or read path |
| `WRITE` | `010` | Shifts 10 bits in, then raises `rx_valid` (write address or write data) |
| `READ_ADD` | `011` | Shifts 10 bits in, raises `rx_valid` and sets an internal flag so that the next read goes to `READ_DATA` |
| `READ_DATA` | `100` | Shifts the read-data command in, then serializes `tx_data` onto MISO when `tx_valid` is high; clears the flag |

With `fsm_encoding = "gray"`, Vivado re-encodes these states during synthesis as `000`, `001`, `011`, `010` and `111`.

The internal `chk_data` flag is what lets one MOSI value (`1`) lead to two different states: the first read transaction is always the address, and the second is always the data.

## Single-port RAM

- Depth 256, width 8 bits (`MEM_DEPTH = 256`, `ADDR_SIZE = 8`).
- Fully synchronous: every operation happens on the rising clock edge.
- Separate internal write-address and read-address registers, so a write address and a read address can be held at the same time.
- Active-low synchronous reset clears `dout` and `tx_valid`.
- For simulation, the memory is preloaded from [sim/mem.dat](sim/mem.dat) with `$readmemh`.

## Verification

The testbench [tb/SPItest.v](tb/SPItest.v) drives the top-level `SPI_wrapper` with a 2-time-unit clock and runs this sequence:

| Step | Path bit | Frame | Meaning |
|:----:|:--------:|-------|---------|
| 1 | – | – | Reset for 5 cycles, check `MISO = 0` |
| 2 | 0 | `00_00001011` | Write address `0x0B` |
| 3 | 0 | `01_00000010` | Write data `0x02` to address `0x0B` |
| 4 | 1 | `10_00000011` | Read address `0x03` |
| 5 | 1 | `11_10000010` | Read data: the RAM returns `mem[0x03]` and the slave shifts it out on MISO |
| 6 | 0 | `00_00001011` | A second write-address transaction |

After the write and read-address transactions the testbench checks that `MISO` stays at `0`, and it stops with an `Error` message if it does not. The read-data step is checked on the waveform: with the provided `mem.dat`, `mem[0x03]` is `0xE9`.

Signals to watch in the waveform (added by [sim/run.do](sim/run.do)): `SS_n`, `MOSI`, `MISO`, the FSM state `cs`, `rx_data_buf`, `rx_valid_buf`, `tx_data` and `tx_valid`.

## FPGA implementation

Target: **Xilinx Artix-7 xc7a35t (cpg236)** on the **Basys 3** board, implemented with **Vivado** (first in 2018.2, then rebuilt in 2022.2; see [Vivado results](#vivado-results)).

| Port | Pin | Basys 3 resource |
|------|:---:|------------------|
| `clk` | W5 | 100 MHz oscillator (`create_clock -period 10.000`) |
| `rst_n` | V17 | Switch SW0 |
| `SS_n` | V16 | Switch SW1 |
| `MOSI` | W16 | Switch SW2 |
| `MISO` | U16 | LED LD0 |

All I/O use the LVCMOS33 standard.

**On-chip debugging.** The constraints file adds an ILA core (`u_ila_0`, 1024-sample depth) clocked by `clk_IBUF_BUFG`. It probes:

- `rx_data_buf[9:0]` (the frame passed to the RAM)
- `MOSI`, `MISO`, `SS_n`, `rst_n`, `clk`

This allows the internal SPI-to-RAM traffic to be captured on the real hardware with the Vivado Hardware Manager.

The [impl/](impl/) folder contains the post-implementation Verilog netlist, the EDIF netlist and the bitstream generation report.

## Vivado results

The whole flow was run in **Vivado 2022.2** for the Basys 3 part (`xc7a35tcpg236-1`): behavioral simulation, synthesis, implementation and bitstream generation, with the RTL, testbench and constraints in this repository unchanged.

### Simulation

The full testbench in the Vivado simulator: write address, write data, read address, read data, then a second write address. It ends at the last `$stop` (196 ns) with no `Error` message.

![Vivado simulation of the full testbench](docs/images/vivado_sim_full.png)

`FSM_state` uses the RTL codes: 0 = `IDLE`, 1 = `CHK_CMD`, 2 = `WRITE`, 3 = `READ_ADD`, 4 = `READ_DATA`.

- **Write:** frames `0x00B` (address `0x0B`) and `0x102` (data `0x02`) reach the RAM, and `mem[0x0B]` changes from `0x5A` to `0x02`.
- **Read:** frames `0x203` (address `0x03`) and `0x382` (read command) make the RAM return `tx_data = 0xE9`, which matches `mem[0x03]` in [sim/mem.dat](sim/mem.dat).

Zoom on the read. MISO sends `1 1 1 0 1 0 0 1` = `0xE9`, MSB first, one bit per clock starting at 127 ns. The byte then repeats for as long as `SS_n` stays low.

![Vivado simulation, zoom on the read transaction](docs/images/vivado_sim_read.png)

### Elaborated schematic

![Vivado elaborated schematic of SPI_wrapper](docs/images/vivado_schematic.png)

### Implementation

![Vivado project summary after bitstream generation](docs/images/vivado_project_summary.png)

All timing constraints are met at 100 MHz, with no failing endpoints. The screenshot and the last column include the ILA debug core, which uses most of the logic.

| Post-implementation (gray encoding) | Design only | With ILA debug core |
|-------------------------------------|:-----------:|:-------------------:|
| Slice LUTs | 66 (0.32 %) | 1338 (6.43 %) |
| Slice registers | 87 (0.21 %) | 2144 (5.15 %) |
| Block RAM tiles | 0.5 | 1 |
| Worst setup slack (WNS) | 6.091 ns | 2.424 ns |
| Worst hold slack (WHS) | 0.069 ns | 0.035 ns |
| Total on-chip power (estimate) | 0.069 W | 0.081 W |

FSM encoding comparison (same constraints, without the ILA core):

| Encoding | WNS at 100 MHz | Slice LUTs | Slice registers |
|----------|:--------------:|:----------:|:---------------:|
| **gray** (used here) | **6.091 ns** | **66** | 87 |
| one-hot | 6.033 ns | 78 | 89 |
| sequential | 5.841 ns | 72 | 87 |

Gray encoding gives the best slack and the fewest LUTs, but the differences are small for an FSM of this size.

## Run it yourself

Pre-conditions:

- **Simulation:** QuestaSim or ModelSim (any recent version), or the simulator included in Vivado.
- **FPGA:** Vivado (2018.2 or newer) and a Basys 3 board (or another Artix-7 board, with the pins in the XDC changed).

**Option 1: simulate in QuestaSim**

```
cd sim
vsim -do run.do
```

`run.do` creates the `work` library, compiles the RTL and the testbench, loads `SPItest`, adds the main signals to the waveform window and runs until `$stop`. Run it from the `sim/` folder so that `$readmemh("mem.dat", ...)` finds the memory file.

**Option 2: simulate in Vivado**

```
cd sim
xvlog ../rtl/spi.v ../rtl/ram.v ../rtl/SPI_wrapper.v ../tb/SPItest.v
xelab -debug typical -timescale 1ns/1ps SPItest -s spi_sim
xsim spi_sim -gui
```

In the GUI, add the signals to the waveform and use **Run All**. In a Vivado project, add [tb/SPItest.v](tb/SPItest.v) and [sim/mem.dat](sim/mem.dat) as simulation sources, set `SPItest` as the simulation top and choose **Run Behavioral Simulation**.

**Option 3: build for the FPGA**

1. Create a Vivado RTL project for part `xc7a35tcpg236-1` (Basys 3).
2. Add the three files in [rtl/](rtl/) as design sources and set `SPI_wrapper` as the top module.
3. Add [constraints/Constraints_SPI.xdc](constraints/Constraints_SPI.xdc) as the constraints file.
4. Run Synthesis, Implementation and Generate Bitstream.
5. Program the board from the Hardware Manager, then open the ILA dashboard to capture the probes.

## License and citation

Copyright © 2025 **Ahmed Ghazy**.

This project is licensed under the [Creative Commons Attribution-NonCommercial 4.0 International License (CC BY-NC 4.0)](LICENSE). The license covers the RTL design, testbench, simulation scripts, constraints and implementation files. You may share and adapt the work for **non-commercial** purposes, as long as you:

- give appropriate credit to **Ahmed Ghazy**,
- link to this repository, and
- indicate any changes.

Commercial use requires prior written permission from the author.

Vivado is a product of AMD/Xilinx, and QuestaSim is a product of Siemens EDA. Neither is included here, and each needs its own license.

If you use this work, please cite it (see [CITATION.cff](CITATION.cff)):

```
A. Ghazy, "SPI Slave with Single Port RAM (Verilog, FPGA)," 2025.
[Online]. Available: https://github.com/ahmeddghazyy/SPI-Slave-with-Single-Port-RAM
```
