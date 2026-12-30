// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Tue Aug  5 23:18:02 2025
// Host        : ROAA running 64-bit major release  (build 9200)
// Command     : write_verilog D:/Roaa/Engineering/Digital/course/projects/2/project/project_viv/project_viv.v
// Design      : SPI_wrapper
// Purpose     : This is a Verilog netlist of the current design or from a specific cell of the design. The output is an
//               IEEE 1364-2001 compliant Verilog HDL file that contains netlist information obtained from the input
//               design files.
// Device      : xc7a35ticpg236-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* STRUCTURAL_NETLIST = "yes" *)
module SPI_wrapper
   (MOSI,
    MISO,
    SS_n,
    clk,
    rst_n);
  input MOSI;
  output MISO;
  input SS_n;
  input clk;
  input rst_n;

  wire \<const0> ;
  wire \<const1> ;
  wire MISO;
  wire MISO_OBUF;
  wire MOSI;
  wire MOSI_IBUF;
  wire SS_n;
  wire SS_n_IBUF;
  wire add_rd;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire [6:0]dout;
  wire dut_n_2;
  wire mem_reg_i_12_n_0;
  wire mem_reg_i_13_n_0;
  wire mem_reg_i_14_n_0;
  wire mem_reg_i_15_n_0;
  wire mem_reg_i_16_n_0;
  wire mem_reg_i_17_n_0;
  wire mem_reg_i_18_n_0;
  wire mem_reg_i_19_n_0;
  wire rst_n;
  wire rst_n_IBUF;
  wire [9:0]rx_data;
  wire [9:0]rx_data_buf;
  wire rx_valid;
  wire rx_valid_buf;
  wire [7:7]tx_data;
  wire tx_valid;

  GND GND
       (.G(\<const0> ));
  OBUF MISO_OBUF_inst
       (.I(MISO_OBUF),
        .O(MISO));
  IBUF MOSI_IBUF_inst
       (.I(MOSI),
        .O(MOSI_IBUF));
  IBUF SS_n_IBUF_inst
       (.I(SS_n),
        .O(SS_n_IBUF));
  VCC VCC
       (.P(\<const1> ));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  spi dut
       (.MISO_OBUF(MISO_OBUF),
        .MOSI_IBUF(MOSI_IBUF),
        .Q(rx_data),
        .SR(dut_n_2),
        .SS_n_IBUF(SS_n_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .dout0({tx_data,dout}),
        .rst_n_IBUF(rst_n_IBUF),
        .rx_valid(rx_valid),
        .tx_valid(tx_valid));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_12
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[7]),
        .Q(mem_reg_i_12_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_13
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[6]),
        .Q(mem_reg_i_13_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_14
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[5]),
        .Q(mem_reg_i_14_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_15
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[4]),
        .Q(mem_reg_i_15_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_16
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[3]),
        .Q(mem_reg_i_16_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_17
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[2]),
        .Q(mem_reg_i_17_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_18
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[1]),
        .Q(mem_reg_i_18_n_0),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    mem_reg_i_19
       (.C(clk_IBUF_BUFG),
        .CE(add_rd),
        .D(rx_data_buf[0]),
        .Q(mem_reg_i_19_n_0),
        .R(\<const0> ));
  LUT4 #(
    .INIT(16'h0800)) 
    mem_reg_i_20
       (.I0(rx_data_buf[9]),
        .I1(rst_n_IBUF),
        .I2(rx_data_buf[8]),
        .I3(rx_valid_buf),
        .O(add_rd));
  Single_Port_synch_ram ram1
       (.Q(rx_data_buf),
        .SR(dut_n_2),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .dout0({tx_data,dout}),
        .mem_reg_i_12(mem_reg_i_12_n_0),
        .mem_reg_i_13(mem_reg_i_13_n_0),
        .mem_reg_i_14(mem_reg_i_14_n_0),
        .mem_reg_i_15(mem_reg_i_15_n_0),
        .mem_reg_i_16(mem_reg_i_16_n_0),
        .mem_reg_i_17(mem_reg_i_17_n_0),
        .mem_reg_i_18(mem_reg_i_18_n_0),
        .mem_reg_i_19(mem_reg_i_19_n_0),
        .rst_n_IBUF(rst_n_IBUF),
        .rx_valid_buf(rx_valid_buf),
        .tx_valid(tx_valid));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[0]),
        .Q(rx_data_buf[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[1]),
        .Q(rx_data_buf[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[2]),
        .Q(rx_data_buf[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[3]),
        .Q(rx_data_buf[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[4]),
        .Q(rx_data_buf[4]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[5]),
        .Q(rx_data_buf[5]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[6]),
        .Q(rx_data_buf[6]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[7]),
        .Q(rx_data_buf[7]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[8]),
        .Q(rx_data_buf[8]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_buf_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_data[9]),
        .Q(rx_data_buf[9]));
  FDCE #(
    .INIT(1'b0)) 
    rx_valid_buf_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(dut_n_2),
        .D(rx_valid),
        .Q(rx_valid_buf));
endmodule

module Single_Port_synch_ram
   (dout0,
    tx_valid,
    clk_IBUF_BUFG,
    rst_n_IBUF,
    SR,
    Q,
    rx_valid_buf,
    mem_reg_i_19,
    mem_reg_i_18,
    mem_reg_i_17,
    mem_reg_i_16,
    mem_reg_i_15,
    mem_reg_i_14,
    mem_reg_i_13,
    mem_reg_i_12);
  output [7:0]dout0;
  output tx_valid;
  input clk_IBUF_BUFG;
  input rst_n_IBUF;
  input [0:0]SR;
  input [9:0]Q;
  input rx_valid_buf;
  input mem_reg_i_19;
  input mem_reg_i_18;
  input mem_reg_i_17;
  input mem_reg_i_16;
  input mem_reg_i_15;
  input mem_reg_i_14;
  input mem_reg_i_13;
  input mem_reg_i_12;

  wire \<const0> ;
  wire \<const1> ;
  wire [9:0]Q;
  wire [0:0]SR;
  wire [7:0]add_wr;
  wire \add_wr[7]_i_1_n_0 ;
  wire clk_IBUF_BUFG;
  wire [7:0]dout0;
  wire mem;
  wire mem_reg_i_10_n_0;
  wire mem_reg_i_12;
  wire mem_reg_i_13;
  wire mem_reg_i_14;
  wire mem_reg_i_15;
  wire mem_reg_i_16;
  wire mem_reg_i_17;
  wire mem_reg_i_18;
  wire mem_reg_i_19;
  wire mem_reg_i_1_n_0;
  wire mem_reg_i_3_n_0;
  wire mem_reg_i_4_n_0;
  wire mem_reg_i_5_n_0;
  wire mem_reg_i_6_n_0;
  wire mem_reg_i_7_n_0;
  wire mem_reg_i_8_n_0;
  wire mem_reg_i_9_n_0;
  wire rst_n_IBUF;
  wire rx_valid_buf;
  wire tx_valid;
  wire tx_valid_i_1_n_0;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  LUT4 #(
    .INIT(16'h0400)) 
    \add_wr[7]_i_1 
       (.I0(Q[9]),
        .I1(rst_n_IBUF),
        .I2(Q[8]),
        .I3(rx_valid_buf),
        .O(\add_wr[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[0]),
        .Q(add_wr[0]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[1]),
        .Q(add_wr[1]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[2]),
        .Q(add_wr[2]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[3]),
        .Q(add_wr[3]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[4]),
        .Q(add_wr[4]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[5]),
        .Q(add_wr[5]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[6]),
        .Q(add_wr[6]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \add_wr_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\add_wr[7]_i_1_n_0 ),
        .D(Q[7]),
        .Q(add_wr[7]),
        .R(\<const0> ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-16 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "mem" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "1023" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "7" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(1),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(18),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(18)) 
    mem_reg
       (.ADDRARDADDR({\<const1> ,\<const1> ,add_wr,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .ADDRBWRADDR({\<const1> ,\<const1> ,mem_reg_i_3_n_0,mem_reg_i_4_n_0,mem_reg_i_5_n_0,mem_reg_i_6_n_0,mem_reg_i_7_n_0,mem_reg_i_8_n_0,mem_reg_i_9_n_0,mem_reg_i_10_n_0,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .CLKARDCLK(clk_IBUF_BUFG),
        .CLKBWRCLK(clk_IBUF_BUFG),
        .DIADI({\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,Q[7:0]}),
        .DIBDI({\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .DIPADIP({\<const0> ,\<const0> }),
        .DIPBDIP({\<const0> ,\<const0> }),
        .DOBDO(dout0),
        .ENARDEN(rst_n_IBUF),
        .ENBWREN(\<const1> ),
        .REGCEAREGCE(\<const0> ),
        .REGCEB(mem_reg_i_1_n_0),
        .RSTRAMARSTRAM(\<const0> ),
        .RSTRAMB(\<const0> ),
        .RSTREGARSTREG(\<const0> ),
        .RSTREGB(SR),
        .WEA({mem,mem}),
        .WEBWE({\<const0> ,\<const0> ,\<const0> ,\<const0> }));
  LUT3 #(
    .INIT(8'h80)) 
    mem_reg_i_1
       (.I0(rx_valid_buf),
        .I1(Q[8]),
        .I2(Q[9]),
        .O(mem_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_10
       (.I0(Q[0]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_19),
        .O(mem_reg_i_10_n_0));
  LUT3 #(
    .INIT(8'h08)) 
    mem_reg_i_11
       (.I0(rx_valid_buf),
        .I1(Q[8]),
        .I2(Q[9]),
        .O(mem));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_3
       (.I0(Q[7]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_12),
        .O(mem_reg_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_4
       (.I0(Q[6]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_13),
        .O(mem_reg_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_5
       (.I0(Q[5]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_14),
        .O(mem_reg_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_6
       (.I0(Q[4]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_15),
        .O(mem_reg_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_7
       (.I0(Q[3]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_16),
        .O(mem_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_8
       (.I0(Q[2]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_17),
        .O(mem_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    mem_reg_i_9
       (.I0(Q[1]),
        .I1(Q[9]),
        .I2(rst_n_IBUF),
        .I3(Q[8]),
        .I4(rx_valid_buf),
        .I5(mem_reg_i_18),
        .O(mem_reg_i_9_n_0));
  LUT4 #(
    .INIT(16'h8F80)) 
    tx_valid_i_1
       (.I0(Q[8]),
        .I1(Q[9]),
        .I2(rx_valid_buf),
        .I3(tx_valid),
        .O(tx_valid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    tx_valid_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(tx_valid_i_1_n_0),
        .Q(tx_valid),
        .R(SR));
endmodule

module spi
   (MISO_OBUF,
    rx_valid,
    SR,
    Q,
    clk_IBUF_BUFG,
    tx_valid,
    rst_n_IBUF,
    MOSI_IBUF,
    dout0,
    SS_n_IBUF);
  output MISO_OBUF;
  output rx_valid;
  output [0:0]SR;
  output [9:0]Q;
  input clk_IBUF_BUFG;
  input tx_valid;
  input rst_n_IBUF;
  input MOSI_IBUF;
  input [7:0]dout0;
  input SS_n_IBUF;

  wire \<const0> ;
  wire \<const1> ;
  wire \FSM_gray_cs[0]_i_1_n_0 ;
  wire \FSM_gray_cs[1]_i_1_n_0 ;
  wire \FSM_gray_cs[2]_i_1_n_0 ;
  wire MISO_OBUF;
  wire MISO_reg__0;
  wire MISO_reg__0_0;
  wire MISO_reg_i_1_n_0;
  wire MOSI_IBUF;
  wire [9:0]Q;
  wire [0:0]SR;
  wire SS_n_IBUF;
  wire chk_data_i_1_n_0;
  wire chk_data_reg_n_0;
  wire clk_IBUF_BUFG;
  wire cnt1;
  wire \cnt1[0]_i_1_n_0 ;
  wire \cnt1[1]_i_1_n_0 ;
  wire \cnt1[2]_i_1_n_0 ;
  wire \cnt1[3]_i_2_n_0 ;
  wire \cnt1_reg_n_0_[0] ;
  wire \cnt1_reg_n_0_[1] ;
  wire \cnt1_reg_n_0_[2] ;
  wire \cnt1_reg_n_0_[3] ;
  wire cnt2;
  wire \cnt2[0]_i_1_n_0 ;
  wire \cnt2[1]_i_1_n_0 ;
  wire \cnt2[2]_i_1_n_0 ;
  wire \cnt2[3]_i_1_n_0 ;
  wire \cnt2[3]_i_3_n_0 ;
  wire \cnt2_reg_n_0_[0] ;
  wire \cnt2_reg_n_0_[1] ;
  wire \cnt2_reg_n_0_[2] ;
  wire \cnt2_reg_n_0_[3] ;
  wire cnt_rd;
  wire \cnt_rd[0]_i_1_n_0 ;
  wire \cnt_rd[1]_i_1_n_0 ;
  wire \cnt_rd[2]_i_1_n_0 ;
  wire \cnt_rd[3]_i_2_n_0 ;
  wire \cnt_rd_reg_n_0_[0] ;
  wire \cnt_rd_reg_n_0_[1] ;
  wire \cnt_rd_reg_n_0_[2] ;
  wire \cnt_rd_reg_n_0_[3] ;
  wire \cnt_wr[0]_i_1_n_0 ;
  wire \cnt_wr[1]_i_1_n_0 ;
  wire \cnt_wr[2]_i_1_n_0 ;
  wire \cnt_wr[3]_i_1_n_0 ;
  wire \cnt_wr[3]_i_2_n_0 ;
  wire \cnt_wr_reg_n_0_[0] ;
  wire \cnt_wr_reg_n_0_[1] ;
  wire \cnt_wr_reg_n_0_[2] ;
  wire \cnt_wr_reg_n_0_[3] ;
  (* RTL_KEEP = "yes" *) wire [2:0]cs;
  wire [7:0]dout0;
  wire [9:1]in14;
  wire [9:1]in16;
  wire rst_n_IBUF;
  wire \rx_data[0]_i_1_n_0 ;
  wire \rx_data[1]_i_1_n_0 ;
  wire \rx_data[2]_i_1_n_0 ;
  wire \rx_data[3]_i_1_n_0 ;
  wire \rx_data[4]_i_1_n_0 ;
  wire \rx_data[5]_i_1_n_0 ;
  wire \rx_data[6]_i_1_n_0 ;
  wire \rx_data[7]_i_1_n_0 ;
  wire \rx_data[8]_i_1_n_0 ;
  wire \rx_data[9]_i_1_n_0 ;
  wire \rx_data[9]_i_2_n_0 ;
  wire \rx_data[9]_i_3_n_0 ;
  wire \rx_data[9]_i_4_n_0 ;
  wire \rx_data[9]_i_5_n_0 ;
  wire \rx_data[9]_i_6_n_0 ;
  wire \rx_data[9]_i_7_n_0 ;
  wire rx_valid;
  wire rx_valid_i_1_n_0;
  wire rx_valid_i_2_n_0;
  wire rx_valid_i_3_n_0;
  wire rx_valid_i_4_n_0;
  wire rx_valid_i_5_n_0;
  wire temp_reg;
  wire \temp_reg1[0]_i_1_n_0 ;
  wire \temp_reg1[1]_i_1_n_0 ;
  wire \temp_reg1[2]_i_1_n_0 ;
  wire \temp_reg1[3]_i_1_n_0 ;
  wire \temp_reg1[4]_i_1_n_0 ;
  wire \temp_reg1[5]_i_1_n_0 ;
  wire \temp_reg1[6]_i_1_n_0 ;
  wire \temp_reg1[7]_i_1_n_0 ;
  wire \temp_reg1[8]_i_1_n_0 ;
  wire \temp_reg1[8]_i_2_n_0 ;
  wire \temp_reg2[0]_i_1_n_0 ;
  wire \temp_reg2[0]_i_2_n_0 ;
  wire \temp_reg2[1]_i_1_n_0 ;
  wire \temp_reg2[2]_i_1_n_0 ;
  wire \temp_reg2[3]_i_1_n_0 ;
  wire \temp_reg2[4]_i_1_n_0 ;
  wire \temp_reg2[5]_i_1_n_0 ;
  wire \temp_reg2[6]_i_2_n_0 ;
  wire \temp_reg2[6]_i_3_n_0 ;
  wire \temp_reg2_reg_n_0_[0] ;
  wire \temp_reg2_reg_n_0_[1] ;
  wire \temp_reg2_reg_n_0_[2] ;
  wire \temp_reg2_reg_n_0_[3] ;
  wire \temp_reg2_reg_n_0_[4] ;
  wire \temp_reg2_reg_n_0_[5] ;
  wire \temp_reg2_reg_n_0_[6] ;
  wire \temp_reg[0]_i_1_n_0 ;
  wire \temp_reg[1]_i_1_n_0 ;
  wire \temp_reg[2]_i_1_n_0 ;
  wire \temp_reg[3]_i_1_n_0 ;
  wire \temp_reg[4]_i_1_n_0 ;
  wire \temp_reg[5]_i_1_n_0 ;
  wire \temp_reg[6]_i_1_n_0 ;
  wire \temp_reg[7]_i_1_n_0 ;
  wire \temp_reg[8]_i_1_n_0 ;
  wire \temp_reg[9]_i_2_n_0 ;
  wire \temp_reg[9]_i_3_n_0 ;
  wire \temp_reg_reg_n_0_[9] ;
  wire tx_valid;

  LUT6 #(
    .INIT(64'h5555555554550505)) 
    \FSM_gray_cs[0]_i_1 
       (.I0(SS_n_IBUF),
        .I1(chk_data_reg_n_0),
        .I2(cs[1]),
        .I3(MOSI_IBUF),
        .I4(cs[0]),
        .I5(cs[2]),
        .O(\FSM_gray_cs[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5554)) 
    \FSM_gray_cs[1]_i_1 
       (.I0(SS_n_IBUF),
        .I1(cs[2]),
        .I2(cs[0]),
        .I3(cs[1]),
        .O(\FSM_gray_cs[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5555555510000000)) 
    \FSM_gray_cs[2]_i_1 
       (.I0(SS_n_IBUF),
        .I1(cs[1]),
        .I2(chk_data_reg_n_0),
        .I3(cs[0]),
        .I4(MOSI_IBUF),
        .I5(cs[2]),
        .O(\FSM_gray_cs[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,READ_DATA:111,IDLE:000" *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(\FSM_gray_cs[0]_i_1_n_0 ),
        .Q(cs[0]),
        .R(SR));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,READ_DATA:111,IDLE:000" *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(\FSM_gray_cs[1]_i_1_n_0 ),
        .Q(cs[1]),
        .R(SR));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,READ_DATA:111,IDLE:000" *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(\FSM_gray_cs[2]_i_1_n_0 ),
        .Q(cs[2]),
        .R(SR));
  GND GND
       (.G(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    MISO_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(MISO_reg__0),
        .Q(MISO_OBUF),
        .R(\<const0> ));
  LUT5 #(
    .INIT(32'hE2000000)) 
    MISO_reg_i_1
       (.I0(dout0[7]),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(\temp_reg2_reg_n_0_[6] ),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(MISO_reg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    MISO_reg_reg
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(MISO_reg_i_1_n_0),
        .Q(MISO_reg__0),
        .R(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  LUT6 #(
    .INIT(64'h0FFAFFFC00050000)) 
    chk_data_i_1
       (.I0(\rx_data[9]_i_3_n_0 ),
        .I1(rst_n_IBUF),
        .I2(cs[2]),
        .I3(cs[0]),
        .I4(cs[1]),
        .I5(chk_data_reg_n_0),
        .O(chk_data_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    chk_data_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(chk_data_i_1_n_0),
        .Q(chk_data_reg_n_0),
        .R(\<const0> ));
  LUT3 #(
    .INIT(8'h40)) 
    \cnt1[0]_i_1 
       (.I0(\cnt1_reg_n_0_[0] ),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\cnt1[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000F000B0000000)) 
    \cnt1[1]_i_1 
       (.I0(\cnt1_reg_n_0_[2] ),
        .I1(\cnt1_reg_n_0_[3] ),
        .I2(cs[0]),
        .I3(cs[1]),
        .I4(\cnt1_reg_n_0_[0] ),
        .I5(\cnt1_reg_n_0_[1] ),
        .O(\cnt1[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h08808080)) 
    \cnt1[2]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(\cnt1_reg_n_0_[2] ),
        .I3(\cnt1_reg_n_0_[0] ),
        .I4(\cnt1_reg_n_0_[1] ),
        .O(\cnt1[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0181)) 
    \cnt1[3]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(tx_valid),
        .O(cnt1));
  LUT6 #(
    .INIT(64'h6A8A000000000000)) 
    \cnt1[3]_i_2 
       (.I0(\cnt1_reg_n_0_[3] ),
        .I1(\cnt1_reg_n_0_[1] ),
        .I2(\cnt1_reg_n_0_[0] ),
        .I3(\cnt1_reg_n_0_[2] ),
        .I4(cs[1]),
        .I5(cs[0]),
        .O(\cnt1[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt1_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt1),
        .D(\cnt1[0]_i_1_n_0 ),
        .Q(\cnt1_reg_n_0_[0] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt1_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt1),
        .D(\cnt1[1]_i_1_n_0 ),
        .Q(\cnt1_reg_n_0_[1] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt1_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt1),
        .D(\cnt1[2]_i_1_n_0 ),
        .Q(\cnt1_reg_n_0_[2] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt1_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt1),
        .D(\cnt1[3]_i_2_n_0 ),
        .Q(\cnt1_reg_n_0_[3] ),
        .R(\<const0> ));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt2[0]_i_1 
       (.I0(\cnt2_reg_n_0_[0] ),
        .O(\cnt2[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt2[1]_i_1 
       (.I0(\cnt2_reg_n_0_[0] ),
        .I1(\cnt2_reg_n_0_[1] ),
        .O(\cnt2[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \cnt2[2]_i_1 
       (.I0(\cnt2_reg_n_0_[2] ),
        .I1(\cnt2_reg_n_0_[1] ),
        .I2(\cnt2_reg_n_0_[0] ),
        .O(\cnt2[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000055)) 
    \cnt2[3]_i_1 
       (.I0(cs[2]),
        .I1(tx_valid),
        .I2(\cnt2_reg_n_0_[3] ),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\cnt2[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8003)) 
    \cnt2[3]_i_2 
       (.I0(tx_valid),
        .I1(cs[2]),
        .I2(cs[0]),
        .I3(cs[1]),
        .O(cnt2));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \cnt2[3]_i_3 
       (.I0(\cnt2_reg_n_0_[2] ),
        .I1(\cnt2_reg_n_0_[1] ),
        .I2(\cnt2_reg_n_0_[0] ),
        .O(\cnt2[3]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt2_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt2),
        .D(\cnt2[0]_i_1_n_0 ),
        .Q(\cnt2_reg_n_0_[0] ),
        .R(\cnt2[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt2_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt2),
        .D(\cnt2[1]_i_1_n_0 ),
        .Q(\cnt2_reg_n_0_[1] ),
        .R(\cnt2[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt2_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt2),
        .D(\cnt2[2]_i_1_n_0 ),
        .Q(\cnt2_reg_n_0_[2] ),
        .R(\cnt2[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt2_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt2),
        .D(\cnt2[3]_i_3_n_0 ),
        .Q(\cnt2_reg_n_0_[3] ),
        .R(\cnt2[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \cnt_rd[0]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_rd_reg_n_0_[0] ),
        .O(\cnt_rd[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00AAA200)) 
    \cnt_rd[1]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_rd_reg_n_0_[3] ),
        .I2(\cnt_rd_reg_n_0_[2] ),
        .I3(\cnt_rd_reg_n_0_[0] ),
        .I4(\cnt_rd_reg_n_0_[1] ),
        .O(\cnt_rd[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2A80)) 
    \cnt_rd[2]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_rd_reg_n_0_[1] ),
        .I2(\cnt_rd_reg_n_0_[0] ),
        .I3(\cnt_rd_reg_n_0_[2] ),
        .O(\cnt_rd[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \cnt_rd[3]_i_1 
       (.I0(cs[0]),
        .I1(cs[2]),
        .O(cnt_rd));
  LUT5 #(
    .INIT(32'h28808888)) 
    \cnt_rd[3]_i_2 
       (.I0(cs[1]),
        .I1(\cnt_rd_reg_n_0_[3] ),
        .I2(\cnt_rd_reg_n_0_[2] ),
        .I3(\cnt_rd_reg_n_0_[1] ),
        .I4(\cnt_rd_reg_n_0_[0] ),
        .O(\cnt_rd[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_rd_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt_rd),
        .D(\cnt_rd[0]_i_1_n_0 ),
        .Q(\cnt_rd_reg_n_0_[0] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_rd_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt_rd),
        .D(\cnt_rd[1]_i_1_n_0 ),
        .Q(\cnt_rd_reg_n_0_[1] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_rd_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt_rd),
        .D(\cnt_rd[2]_i_1_n_0 ),
        .Q(\cnt_rd_reg_n_0_[2] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_rd_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(cnt_rd),
        .D(\cnt_rd[3]_i_2_n_0 ),
        .Q(\cnt_rd_reg_n_0_[3] ),
        .R(\<const0> ));
  LUT5 #(
    .INIT(32'h22220222)) 
    \cnt_wr[0]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_wr_reg_n_0_[0] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[3] ),
        .I4(\cnt_wr_reg_n_0_[2] ),
        .O(\cnt_wr[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h28280828)) 
    \cnt_wr[1]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_wr_reg_n_0_[0] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[3] ),
        .I4(\cnt_wr_reg_n_0_[2] ),
        .O(\cnt_wr[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2888)) 
    \cnt_wr[2]_i_1 
       (.I0(cs[1]),
        .I1(\cnt_wr_reg_n_0_[2] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[0] ),
        .O(\cnt_wr[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h41)) 
    \cnt_wr[3]_i_1 
       (.I0(cs[2]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\cnt_wr[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2A808A00)) 
    \cnt_wr[3]_i_2 
       (.I0(cs[1]),
        .I1(\cnt_wr_reg_n_0_[0] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[3] ),
        .I4(\cnt_wr_reg_n_0_[2] ),
        .O(\cnt_wr[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_wr_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\cnt_wr[3]_i_1_n_0 ),
        .D(\cnt_wr[0]_i_1_n_0 ),
        .Q(\cnt_wr_reg_n_0_[0] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_wr_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\cnt_wr[3]_i_1_n_0 ),
        .D(\cnt_wr[1]_i_1_n_0 ),
        .Q(\cnt_wr_reg_n_0_[1] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_wr_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\cnt_wr[3]_i_1_n_0 ),
        .D(\cnt_wr[2]_i_1_n_0 ),
        .Q(\cnt_wr_reg_n_0_[2] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_wr_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\cnt_wr[3]_i_1_n_0 ),
        .D(\cnt_wr[3]_i_2_n_0 ),
        .Q(\cnt_wr_reg_n_0_[3] ),
        .R(\<const0> ));
  LUT1 #(
    .INIT(2'h1)) 
    mem_reg_i_2
       (.I0(rst_n_IBUF),
        .O(SR));
  LUT6 #(
    .INIT(64'hFBF8FFFC0B080300)) 
    \rx_data[0]_i_1 
       (.I0(in16[1]),
        .I1(cs[1]),
        .I2(cs[2]),
        .I3(rst_n_IBUF),
        .I4(cs[0]),
        .I5(MOSI_IBUF),
        .O(\rx_data[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[1]_i_1 
       (.I0(in16[1]),
        .I1(in16[2]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[1]),
        .O(\rx_data[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[2]_i_1 
       (.I0(in16[2]),
        .I1(in16[3]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[2]),
        .O(\rx_data[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[3]_i_1 
       (.I0(in16[3]),
        .I1(in16[4]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[3]),
        .O(\rx_data[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[4]_i_1 
       (.I0(in16[4]),
        .I1(in16[5]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[4]),
        .O(\rx_data[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[5]_i_1 
       (.I0(in16[5]),
        .I1(in16[6]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[5]),
        .O(\rx_data[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[6]_i_1 
       (.I0(in16[6]),
        .I1(in16[7]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[6]),
        .O(\rx_data[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[7]_i_1 
       (.I0(in16[7]),
        .I1(in16[8]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[7]),
        .O(\rx_data[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[8]_i_1 
       (.I0(in16[8]),
        .I1(in16[9]),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[8]),
        .O(\rx_data[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF5700)) 
    \rx_data[9]_i_1 
       (.I0(\temp_reg[9]_i_3_n_0 ),
        .I1(\rx_data[9]_i_3_n_0 ),
        .I2(cs[0]),
        .I3(\rx_data[9]_i_4_n_0 ),
        .I4(\rx_data[9]_i_5_n_0 ),
        .I5(\rx_data[9]_i_6_n_0 ),
        .O(\rx_data[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rx_data[9]_i_2 
       (.I0(in16[9]),
        .I1(\temp_reg_reg_n_0_[9] ),
        .I2(\rx_data[9]_i_4_n_0 ),
        .I3(rst_n_IBUF),
        .I4(\rx_data[9]_i_7_n_0 ),
        .I5(in14[9]),
        .O(\rx_data[9]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFDFF)) 
    \rx_data[9]_i_3 
       (.I0(\cnt_rd_reg_n_0_[0] ),
        .I1(\cnt_rd_reg_n_0_[1] ),
        .I2(\cnt_rd_reg_n_0_[2] ),
        .I3(\cnt_rd_reg_n_0_[3] ),
        .O(\rx_data[9]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rx_data[9]_i_4 
       (.I0(cs[1]),
        .I1(cs[2]),
        .O(\rx_data[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    \rx_data[9]_i_5 
       (.I0(tx_valid),
        .I1(\cnt1_reg_n_0_[2] ),
        .I2(\cnt1_reg_n_0_[3] ),
        .I3(\cnt1_reg_n_0_[0] ),
        .I4(\cnt1_reg_n_0_[1] ),
        .I5(cs[2]),
        .O(\rx_data[9]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \rx_data[9]_i_6 
       (.I0(cs[2]),
        .I1(cs[0]),
        .I2(cs[1]),
        .I3(rst_n_IBUF),
        .O(\rx_data[9]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \rx_data[9]_i_7 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .O(\rx_data[9]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[0]_i_1_n_0 ),
        .Q(Q[0]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[1]_i_1_n_0 ),
        .Q(Q[1]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[2]_i_1_n_0 ),
        .Q(Q[2]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[3]_i_1_n_0 ),
        .Q(Q[3]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[4]_i_1_n_0 ),
        .Q(Q[4]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[5]_i_1_n_0 ),
        .Q(Q[5]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[6]_i_1_n_0 ),
        .Q(Q[6]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[7]_i_1_n_0 ),
        .Q(Q[7]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[8]_i_1_n_0 ),
        .Q(Q[8]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(\rx_data[9]_i_2_n_0 ),
        .Q(Q[9]),
        .R(\<const0> ));
  LUT6 #(
    .INIT(64'h0000FFFF00E00000)) 
    rx_valid_i_1
       (.I0(rx_valid_i_2_n_0),
        .I1(rx_valid_i_3_n_0),
        .I2(cs[1]),
        .I3(rx_valid_i_4_n_0),
        .I4(rx_valid_i_5_n_0),
        .I5(rx_valid),
        .O(rx_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000001000000000)) 
    rx_valid_i_2
       (.I0(cs[0]),
        .I1(cs[2]),
        .I2(\cnt_rd_reg_n_0_[3] ),
        .I3(\cnt_rd_reg_n_0_[2] ),
        .I4(\cnt_rd_reg_n_0_[1] ),
        .I5(\cnt_rd_reg_n_0_[0] ),
        .O(rx_valid_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFF004000000000)) 
    rx_valid_i_3
       (.I0(\cnt_wr_reg_n_0_[2] ),
        .I1(\cnt_wr_reg_n_0_[3] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[0] ),
        .I4(cs[2]),
        .I5(cs[0]),
        .O(rx_valid_i_3_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAA8AAAAAA)) 
    rx_valid_i_4
       (.I0(cs[2]),
        .I1(tx_valid),
        .I2(\cnt1_reg_n_0_[2] ),
        .I3(\cnt1_reg_n_0_[3] ),
        .I4(\cnt1_reg_n_0_[0] ),
        .I5(\cnt1_reg_n_0_[1] ),
        .O(rx_valid_i_4_n_0));
  LUT3 #(
    .INIT(8'hC5)) 
    rx_valid_i_5
       (.I0(cs[2]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(rx_valid_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rx_valid_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(rx_valid_i_1_n_0),
        .Q(rx_valid),
        .R(\<const0> ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[0]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(MOSI_IBUF),
        .O(\temp_reg1[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[1]_i_1 
       (.I0(in14[1]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[2]_i_1 
       (.I0(in14[2]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[3]_i_1 
       (.I0(in14[3]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[4]_i_1 
       (.I0(in14[4]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[5]_i_1 
       (.I0(in14[5]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[6]_i_1 
       (.I0(in14[6]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[7]_i_1 
       (.I0(in14[7]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hC001)) 
    \temp_reg1[8]_i_1 
       (.I0(rst_n_IBUF),
        .I1(cs[2]),
        .I2(cs[0]),
        .I3(cs[1]),
        .O(\temp_reg1[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \temp_reg1[8]_i_2 
       (.I0(in14[8]),
        .I1(cs[1]),
        .I2(cs[0]),
        .O(\temp_reg1[8]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[0]_i_1_n_0 ),
        .Q(in14[1]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[1]_i_1_n_0 ),
        .Q(in14[2]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[2]_i_1_n_0 ),
        .Q(in14[3]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[3]_i_1_n_0 ),
        .Q(in14[4]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[4]_i_1_n_0 ),
        .Q(in14[5]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[5]_i_1_n_0 ),
        .Q(in14[6]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[6]_i_1_n_0 ),
        .Q(in14[7]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[7]_i_1_n_0 ),
        .Q(in14[8]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg1_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\temp_reg1[8]_i_1_n_0 ),
        .D(\temp_reg1[8]_i_2_n_0 ),
        .Q(in14[9]),
        .R(\<const0> ));
  LUT6 #(
    .INIT(64'h0000000000010000)) 
    \temp_reg2[0]_i_1 
       (.I0(\cnt2_reg_n_0_[0] ),
        .I1(\cnt2_reg_n_0_[1] ),
        .I2(\cnt2_reg_n_0_[3] ),
        .I3(\cnt2_reg_n_0_[2] ),
        .I4(dout0[0]),
        .I5(\temp_reg2[0]_i_2_n_0 ),
        .O(\temp_reg2[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \temp_reg2[0]_i_2 
       (.I0(cs[0]),
        .I1(cs[1]),
        .O(\temp_reg2[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \temp_reg2[1]_i_1 
       (.I0(\temp_reg2_reg_n_0_[0] ),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(dout0[1]),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hE2000000)) 
    \temp_reg2[2]_i_1 
       (.I0(dout0[2]),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(\temp_reg2_reg_n_0_[1] ),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hE2000000)) 
    \temp_reg2[3]_i_1 
       (.I0(dout0[3]),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(\temp_reg2_reg_n_0_[2] ),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \temp_reg2[4]_i_1 
       (.I0(\temp_reg2_reg_n_0_[3] ),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(dout0[4]),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \temp_reg2[5]_i_1 
       (.I0(\temp_reg2_reg_n_0_[4] ),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(dout0[5]),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h440000000000000F)) 
    \temp_reg2[6]_i_1 
       (.I0(\cnt2_reg_n_0_[3] ),
        .I1(tx_valid),
        .I2(rst_n_IBUF),
        .I3(cs[1]),
        .I4(cs[0]),
        .I5(cs[2]),
        .O(MISO_reg__0_0));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \temp_reg2[6]_i_2 
       (.I0(\temp_reg2_reg_n_0_[5] ),
        .I1(\temp_reg2[6]_i_3_n_0 ),
        .I2(dout0[6]),
        .I3(cs[0]),
        .I4(cs[1]),
        .O(\temp_reg2[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \temp_reg2[6]_i_3 
       (.I0(\cnt2_reg_n_0_[2] ),
        .I1(\cnt2_reg_n_0_[3] ),
        .I2(\cnt2_reg_n_0_[1] ),
        .I3(\cnt2_reg_n_0_[0] ),
        .O(\temp_reg2[6]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[0]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[0] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[1]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[1] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[2]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[2] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[3]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[3] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[4]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[4] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[5]_i_1_n_0 ),
        .Q(\temp_reg2_reg_n_0_[5] ),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg2_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(MISO_reg__0_0),
        .D(\temp_reg2[6]_i_2_n_0 ),
        .Q(\temp_reg2_reg_n_0_[6] ),
        .R(\<const0> ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[0]_i_1 
       (.I0(MOSI_IBUF),
        .I1(cs[1]),
        .O(\temp_reg[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[1]_i_1 
       (.I0(in16[1]),
        .I1(cs[1]),
        .O(\temp_reg[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[2]_i_1 
       (.I0(in16[2]),
        .I1(cs[1]),
        .O(\temp_reg[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[3]_i_1 
       (.I0(in16[3]),
        .I1(cs[1]),
        .O(\temp_reg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[4]_i_1 
       (.I0(in16[4]),
        .I1(cs[1]),
        .O(\temp_reg[4]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[5]_i_1 
       (.I0(in16[5]),
        .I1(cs[1]),
        .O(\temp_reg[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[6]_i_1 
       (.I0(in16[6]),
        .I1(cs[1]),
        .O(\temp_reg[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[7]_i_1 
       (.I0(in16[7]),
        .I1(cs[1]),
        .O(\temp_reg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[8]_i_1 
       (.I0(in16[8]),
        .I1(cs[1]),
        .O(\temp_reg[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000A0A2)) 
    \temp_reg[9]_i_1 
       (.I0(\temp_reg[9]_i_3_n_0 ),
        .I1(rst_n_IBUF),
        .I2(cs[1]),
        .I3(cs[0]),
        .I4(cs[2]),
        .O(temp_reg));
  LUT2 #(
    .INIT(4'h8)) 
    \temp_reg[9]_i_2 
       (.I0(in16[9]),
        .I1(cs[1]),
        .O(\temp_reg[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFDFFF)) 
    \temp_reg[9]_i_3 
       (.I0(cs[0]),
        .I1(\cnt_wr_reg_n_0_[0] ),
        .I2(\cnt_wr_reg_n_0_[1] ),
        .I3(\cnt_wr_reg_n_0_[3] ),
        .I4(\cnt_wr_reg_n_0_[2] ),
        .O(\temp_reg[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[0]_i_1_n_0 ),
        .Q(in16[1]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[1]_i_1_n_0 ),
        .Q(in16[2]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[2]_i_1_n_0 ),
        .Q(in16[3]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[3]_i_1_n_0 ),
        .Q(in16[4]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[4]_i_1_n_0 ),
        .Q(in16[5]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[5]_i_1_n_0 ),
        .Q(in16[6]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[6]_i_1_n_0 ),
        .Q(in16[7]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[7]_i_1_n_0 ),
        .Q(in16[8]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[8]_i_1_n_0 ),
        .Q(in16[9]),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \temp_reg_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(temp_reg),
        .D(\temp_reg[9]_i_2_n_0 ),
        .Q(\temp_reg_reg_n_0_[9] ),
        .R(\<const0> ));
endmodule
