//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Thu Nov 13 14:28:16 2025
//Host        : DESKTOP-G684K9E running 64-bit major release  (build 9200)
//Command     : generate_target bd_dds_wrapper.bd
//Design      : bd_dds_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_dds_wrapper
   (M_AXIS_0_tdata,
    M_AXIS_0_tready,
    M_AXIS_0_tvalid,
    M_AXIS_1_tdata,
    M_AXIS_1_tready,
    M_AXIS_1_tvalid,
    M_AXIS_2_tdata,
    M_AXIS_2_tready,
    M_AXIS_2_tvalid,
    M_AXIS_3_tdata,
    M_AXIS_3_tready,
    M_AXIS_3_tvalid,
    M_AXIS_4_tdata,
    M_AXIS_4_tready,
    M_AXIS_4_tvalid,
    M_AXIS_5_tdata,
    M_AXIS_5_tready,
    M_AXIS_5_tvalid,
    M_AXIS_6_tdata,
    M_AXIS_6_tready,
    M_AXIS_6_tvalid,
    M_AXIS_7_tdata,
    M_AXIS_7_tready,
    M_AXIS_7_tvalid,
    M_AXIS_8_tdata,
    M_AXIS_8_tready,
    M_AXIS_8_tvalid,
    M_AXIS_9_tdata,
    M_AXIS_9_tready,
    M_AXIS_9_tvalid,
    S_AXIS_CONFIG1_tdata,
    S_AXIS_CONFIG1_tready,
    S_AXIS_CONFIG1_tvalid,
    S_AXIS_CONFIG2_tdata,
    S_AXIS_CONFIG2_tready,
    S_AXIS_CONFIG2_tvalid,
    S_AXIS_CONFIG3_tdata,
    S_AXIS_CONFIG3_tready,
    S_AXIS_CONFIG3_tvalid,
    S_AXIS_CONFIG4_tdata,
    S_AXIS_CONFIG4_tready,
    S_AXIS_CONFIG4_tvalid,
    S_AXIS_CONFIG5_tdata,
    S_AXIS_CONFIG5_tready,
    S_AXIS_CONFIG5_tvalid,
    S_AXIS_CONFIG6_tdata,
    S_AXIS_CONFIG6_tready,
    S_AXIS_CONFIG6_tvalid,
    S_AXIS_CONFIG7_tdata,
    S_AXIS_CONFIG7_tready,
    S_AXIS_CONFIG7_tvalid,
    S_AXIS_CONFIG8_tdata,
    S_AXIS_CONFIG8_tready,
    S_AXIS_CONFIG8_tvalid,
    S_AXIS_CONFIG9_tdata,
    S_AXIS_CONFIG9_tready,
    S_AXIS_CONFIG9_tvalid,
    S_AXIS_CONFIG_tdata,
    S_AXIS_CONFIG_tready,
    S_AXIS_CONFIG_tvalid,
    clk_300M,
    clk_host,
    resetn);
  output [63:0]M_AXIS_0_tdata;
  input M_AXIS_0_tready;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_1_tdata;
  input M_AXIS_1_tready;
  output M_AXIS_1_tvalid;
  output [63:0]M_AXIS_2_tdata;
  input M_AXIS_2_tready;
  output M_AXIS_2_tvalid;
  output [63:0]M_AXIS_3_tdata;
  input M_AXIS_3_tready;
  output M_AXIS_3_tvalid;
  output [63:0]M_AXIS_4_tdata;
  input M_AXIS_4_tready;
  output M_AXIS_4_tvalid;
  output [63:0]M_AXIS_5_tdata;
  input M_AXIS_5_tready;
  output M_AXIS_5_tvalid;
  output [63:0]M_AXIS_6_tdata;
  input M_AXIS_6_tready;
  output M_AXIS_6_tvalid;
  output [63:0]M_AXIS_7_tdata;
  input M_AXIS_7_tready;
  output M_AXIS_7_tvalid;
  output [63:0]M_AXIS_8_tdata;
  input M_AXIS_8_tready;
  output M_AXIS_8_tvalid;
  output [63:0]M_AXIS_9_tdata;
  input M_AXIS_9_tready;
  output M_AXIS_9_tvalid;
  input [31:0]S_AXIS_CONFIG1_tdata;
  output S_AXIS_CONFIG1_tready;
  input S_AXIS_CONFIG1_tvalid;
  input [31:0]S_AXIS_CONFIG2_tdata;
  output S_AXIS_CONFIG2_tready;
  input S_AXIS_CONFIG2_tvalid;
  input [31:0]S_AXIS_CONFIG3_tdata;
  output S_AXIS_CONFIG3_tready;
  input S_AXIS_CONFIG3_tvalid;
  input [31:0]S_AXIS_CONFIG4_tdata;
  output S_AXIS_CONFIG4_tready;
  input S_AXIS_CONFIG4_tvalid;
  input [31:0]S_AXIS_CONFIG5_tdata;
  output S_AXIS_CONFIG5_tready;
  input S_AXIS_CONFIG5_tvalid;
  input [31:0]S_AXIS_CONFIG6_tdata;
  output S_AXIS_CONFIG6_tready;
  input S_AXIS_CONFIG6_tvalid;
  input [31:0]S_AXIS_CONFIG7_tdata;
  output S_AXIS_CONFIG7_tready;
  input S_AXIS_CONFIG7_tvalid;
  input [31:0]S_AXIS_CONFIG8_tdata;
  output S_AXIS_CONFIG8_tready;
  input S_AXIS_CONFIG8_tvalid;
  input [31:0]S_AXIS_CONFIG9_tdata;
  output S_AXIS_CONFIG9_tready;
  input S_AXIS_CONFIG9_tvalid;
  input [31:0]S_AXIS_CONFIG_tdata;
  output S_AXIS_CONFIG_tready;
  input S_AXIS_CONFIG_tvalid;
  input clk_300M;
  input clk_host;
  input resetn;

  wire [63:0]M_AXIS_0_tdata;
  wire M_AXIS_0_tready;
  wire M_AXIS_0_tvalid;
  wire [63:0]M_AXIS_1_tdata;
  wire M_AXIS_1_tready;
  wire M_AXIS_1_tvalid;
  wire [63:0]M_AXIS_2_tdata;
  wire M_AXIS_2_tready;
  wire M_AXIS_2_tvalid;
  wire [63:0]M_AXIS_3_tdata;
  wire M_AXIS_3_tready;
  wire M_AXIS_3_tvalid;
  wire [63:0]M_AXIS_4_tdata;
  wire M_AXIS_4_tready;
  wire M_AXIS_4_tvalid;
  wire [63:0]M_AXIS_5_tdata;
  wire M_AXIS_5_tready;
  wire M_AXIS_5_tvalid;
  wire [63:0]M_AXIS_6_tdata;
  wire M_AXIS_6_tready;
  wire M_AXIS_6_tvalid;
  wire [63:0]M_AXIS_7_tdata;
  wire M_AXIS_7_tready;
  wire M_AXIS_7_tvalid;
  wire [63:0]M_AXIS_8_tdata;
  wire M_AXIS_8_tready;
  wire M_AXIS_8_tvalid;
  wire [63:0]M_AXIS_9_tdata;
  wire M_AXIS_9_tready;
  wire M_AXIS_9_tvalid;
  wire [31:0]S_AXIS_CONFIG1_tdata;
  wire S_AXIS_CONFIG1_tready;
  wire S_AXIS_CONFIG1_tvalid;
  wire [31:0]S_AXIS_CONFIG2_tdata;
  wire S_AXIS_CONFIG2_tready;
  wire S_AXIS_CONFIG2_tvalid;
  wire [31:0]S_AXIS_CONFIG3_tdata;
  wire S_AXIS_CONFIG3_tready;
  wire S_AXIS_CONFIG3_tvalid;
  wire [31:0]S_AXIS_CONFIG4_tdata;
  wire S_AXIS_CONFIG4_tready;
  wire S_AXIS_CONFIG4_tvalid;
  wire [31:0]S_AXIS_CONFIG5_tdata;
  wire S_AXIS_CONFIG5_tready;
  wire S_AXIS_CONFIG5_tvalid;
  wire [31:0]S_AXIS_CONFIG6_tdata;
  wire S_AXIS_CONFIG6_tready;
  wire S_AXIS_CONFIG6_tvalid;
  wire [31:0]S_AXIS_CONFIG7_tdata;
  wire S_AXIS_CONFIG7_tready;
  wire S_AXIS_CONFIG7_tvalid;
  wire [31:0]S_AXIS_CONFIG8_tdata;
  wire S_AXIS_CONFIG8_tready;
  wire S_AXIS_CONFIG8_tvalid;
  wire [31:0]S_AXIS_CONFIG9_tdata;
  wire S_AXIS_CONFIG9_tready;
  wire S_AXIS_CONFIG9_tvalid;
  wire [31:0]S_AXIS_CONFIG_tdata;
  wire S_AXIS_CONFIG_tready;
  wire S_AXIS_CONFIG_tvalid;
  wire clk_300M;
  wire clk_host;
  wire resetn;

  bd_dds bd_dds_i
       (.M_AXIS_0_tdata(M_AXIS_0_tdata),
        .M_AXIS_0_tready(M_AXIS_0_tready),
        .M_AXIS_0_tvalid(M_AXIS_0_tvalid),
        .M_AXIS_1_tdata(M_AXIS_1_tdata),
        .M_AXIS_1_tready(M_AXIS_1_tready),
        .M_AXIS_1_tvalid(M_AXIS_1_tvalid),
        .M_AXIS_2_tdata(M_AXIS_2_tdata),
        .M_AXIS_2_tready(M_AXIS_2_tready),
        .M_AXIS_2_tvalid(M_AXIS_2_tvalid),
        .M_AXIS_3_tdata(M_AXIS_3_tdata),
        .M_AXIS_3_tready(M_AXIS_3_tready),
        .M_AXIS_3_tvalid(M_AXIS_3_tvalid),
        .M_AXIS_4_tdata(M_AXIS_4_tdata),
        .M_AXIS_4_tready(M_AXIS_4_tready),
        .M_AXIS_4_tvalid(M_AXIS_4_tvalid),
        .M_AXIS_5_tdata(M_AXIS_5_tdata),
        .M_AXIS_5_tready(M_AXIS_5_tready),
        .M_AXIS_5_tvalid(M_AXIS_5_tvalid),
        .M_AXIS_6_tdata(M_AXIS_6_tdata),
        .M_AXIS_6_tready(M_AXIS_6_tready),
        .M_AXIS_6_tvalid(M_AXIS_6_tvalid),
        .M_AXIS_7_tdata(M_AXIS_7_tdata),
        .M_AXIS_7_tready(M_AXIS_7_tready),
        .M_AXIS_7_tvalid(M_AXIS_7_tvalid),
        .M_AXIS_8_tdata(M_AXIS_8_tdata),
        .M_AXIS_8_tready(M_AXIS_8_tready),
        .M_AXIS_8_tvalid(M_AXIS_8_tvalid),
        .M_AXIS_9_tdata(M_AXIS_9_tdata),
        .M_AXIS_9_tready(M_AXIS_9_tready),
        .M_AXIS_9_tvalid(M_AXIS_9_tvalid),
        .S_AXIS_CONFIG1_tdata(S_AXIS_CONFIG1_tdata),
        .S_AXIS_CONFIG1_tready(S_AXIS_CONFIG1_tready),
        .S_AXIS_CONFIG1_tvalid(S_AXIS_CONFIG1_tvalid),
        .S_AXIS_CONFIG2_tdata(S_AXIS_CONFIG2_tdata),
        .S_AXIS_CONFIG2_tready(S_AXIS_CONFIG2_tready),
        .S_AXIS_CONFIG2_tvalid(S_AXIS_CONFIG2_tvalid),
        .S_AXIS_CONFIG3_tdata(S_AXIS_CONFIG3_tdata),
        .S_AXIS_CONFIG3_tready(S_AXIS_CONFIG3_tready),
        .S_AXIS_CONFIG3_tvalid(S_AXIS_CONFIG3_tvalid),
        .S_AXIS_CONFIG4_tdata(S_AXIS_CONFIG4_tdata),
        .S_AXIS_CONFIG4_tready(S_AXIS_CONFIG4_tready),
        .S_AXIS_CONFIG4_tvalid(S_AXIS_CONFIG4_tvalid),
        .S_AXIS_CONFIG5_tdata(S_AXIS_CONFIG5_tdata),
        .S_AXIS_CONFIG5_tready(S_AXIS_CONFIG5_tready),
        .S_AXIS_CONFIG5_tvalid(S_AXIS_CONFIG5_tvalid),
        .S_AXIS_CONFIG6_tdata(S_AXIS_CONFIG6_tdata),
        .S_AXIS_CONFIG6_tready(S_AXIS_CONFIG6_tready),
        .S_AXIS_CONFIG6_tvalid(S_AXIS_CONFIG6_tvalid),
        .S_AXIS_CONFIG7_tdata(S_AXIS_CONFIG7_tdata),
        .S_AXIS_CONFIG7_tready(S_AXIS_CONFIG7_tready),
        .S_AXIS_CONFIG7_tvalid(S_AXIS_CONFIG7_tvalid),
        .S_AXIS_CONFIG8_tdata(S_AXIS_CONFIG8_tdata),
        .S_AXIS_CONFIG8_tready(S_AXIS_CONFIG8_tready),
        .S_AXIS_CONFIG8_tvalid(S_AXIS_CONFIG8_tvalid),
        .S_AXIS_CONFIG9_tdata(S_AXIS_CONFIG9_tdata),
        .S_AXIS_CONFIG9_tready(S_AXIS_CONFIG9_tready),
        .S_AXIS_CONFIG9_tvalid(S_AXIS_CONFIG9_tvalid),
        .S_AXIS_CONFIG_tdata(S_AXIS_CONFIG_tdata),
        .S_AXIS_CONFIG_tready(S_AXIS_CONFIG_tready),
        .S_AXIS_CONFIG_tvalid(S_AXIS_CONFIG_tvalid),
        .clk_300M(clk_300M),
        .clk_host(clk_host),
        .resetn(resetn));
endmodule
