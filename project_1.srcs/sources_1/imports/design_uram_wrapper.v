//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (lin64) Build 3367213 Tue Oct 19 02:47:39 MDT 2021
//Date        : Sun Dec 21 18:54:10 2025
//Host        : yangshuozhi running 64-bit Ubuntu 22.04.5 LTS
//Command     : generate_target design_uram_wrapper.bd
//Design      : design_uram_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_uram_wrapper
   (BRAM_PORTA_0_addr,
    BRAM_PORTA_0_clk,
    BRAM_PORTA_0_din,
    BRAM_PORTA_0_en,
    BRAM_PORTA_0_we,
    bp2_addr,
    bp2_clk,
    bp2_dout,
    bp2_en);
  input [11:0]BRAM_PORTA_0_addr;
  input BRAM_PORTA_0_clk;
  input [63:0]BRAM_PORTA_0_din;
  input BRAM_PORTA_0_en;
  input [0:0]BRAM_PORTA_0_we;
  input [11:0]bp2_addr;
  input bp2_clk;
  output [63:0]bp2_dout;
  input bp2_en;

  wire [11:0]BRAM_PORTA_0_addr;
  wire BRAM_PORTA_0_clk;
  wire [63:0]BRAM_PORTA_0_din;
  wire BRAM_PORTA_0_en;
  wire [0:0]BRAM_PORTA_0_we;
  wire [11:0]bp2_addr;
  wire bp2_clk;
  wire [63:0]bp2_dout;
  wire bp2_en;

  design_uram design_uram_i
       (.BRAM_PORTA_0_addr(BRAM_PORTA_0_addr),
        .BRAM_PORTA_0_clk(BRAM_PORTA_0_clk),
        .BRAM_PORTA_0_din(BRAM_PORTA_0_din),
        .BRAM_PORTA_0_en(BRAM_PORTA_0_en),
        .BRAM_PORTA_0_we(BRAM_PORTA_0_we),
        .bp2_addr(bp2_addr),
        .bp2_clk(bp2_clk),
        .bp2_dout(bp2_dout),
        .bp2_en(bp2_en));
endmodule
