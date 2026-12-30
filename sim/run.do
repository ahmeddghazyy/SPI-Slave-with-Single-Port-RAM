# QuestaSim / ModelSim script. Run from this folder:  vsim -do run.do
vlib work
vlog ../rtl/spi.v ../rtl/ram.v ../rtl/SPI_wrapper.v ../tb/SPItest.v
vsim -voptargs=+acc work.SPItest
add wave *
add wave -position end sim:/SPItest/dut/dut/cs
add wave -position end sim:/SPItest/dut/rx_data_buf
add wave -position end sim:/SPItest/dut/rx_valid_buf
add wave -position end sim:/SPItest/dut/tx_data
add wave -position end sim:/SPItest/dut/tx_valid
run -all
#quit -sim
