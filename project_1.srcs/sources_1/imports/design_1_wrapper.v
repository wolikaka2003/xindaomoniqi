//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Thu Jun 25 21:22:11 2026
//Host        : LAPTOP-9ULSMD5V running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (TCK_0,
    TDI_0,
    TDO_0,
    TMS_0,
    adc0_clk_0_0_clk_n,
    adc0_clk_0_0_clk_p,
    adc1_clk_0_0_clk_n,
    adc1_clk_0_0_clk_p,
    adc2_clk_0_0_clk_n,
    adc2_clk_0_0_clk_p,
    adc3_clk_0_0_clk_n,
    adc3_clk_0_0_clk_p,
    axi_c2c_link_status_out_vu9p0,
    axi_c2c_link_status_out_vu9p1,
    axi_c2c_selio_rx_clk_in_vu9p0,
    axi_c2c_selio_rx_clk_in_vu9p1,
    axi_c2c_selio_rx_data_in_vu9p0,
    axi_c2c_selio_rx_data_in_vu9p1,
    axi_c2c_selio_tx_clk_out_vu9p0,
    axi_c2c_selio_tx_clk_out_vu9p1,
    axi_c2c_selio_tx_data_out_vu9p0,
    axi_c2c_selio_tx_data_out_vu9p1,
    clk_100m,
    clk_200m,
    clk_300m,
    clk_50m,
    dac0_clk_0_0_clk_n,
    dac0_clk_0_0_clk_p,
    dac2_clk_0_0_clk_n,
    dac2_clk_0_0_clk_p,
    dma_read_tdata,
    dma_read_tlast,
    dma_read_tready,
    dma_read_tvalid,
    dma_write_tdata,
    dma_write_tlast,
    dma_write_tready,
    dma_write_tvalid,
    local_clk_vu9p,
    local_rdadd_vu9p,
    local_rdcs_vu9p,
    local_rddat_vu9p,
    local_rden_vu9p,
    local_rdvad_vu9p,
    local_rst_vu9p,
    local_wradd_vu9p,
    local_wrcs_vu9p,
    local_wrdat_vu9p,
    local_wren_vu9p,
    m00_axis_0_0_tdata,
    m00_axis_0_0_tready,
    m00_axis_0_0_tvalid,
    m01_axis_0_0_tdata,
    m01_axis_0_0_tready,
    m01_axis_0_0_tvalid,
    m02_axis_0_0_tdata,
    m02_axis_0_0_tready,
    m02_axis_0_0_tvalid,
    m03_axis_0_0_tdata,
    m03_axis_0_0_tready,
    m03_axis_0_0_tvalid,
    m10_axis_0_0_tdata,
    m10_axis_0_0_tready,
    m10_axis_0_0_tvalid,
    m11_axis_0_0_tdata,
    m11_axis_0_0_tready,
    m11_axis_0_0_tvalid,
    m12_axis_0_0_tdata,
    m12_axis_0_0_tready,
    m12_axis_0_0_tvalid,
    m13_axis_0_0_tdata,
    m13_axis_0_0_tready,
    m13_axis_0_0_tvalid,
    m20_axis_0_0_tdata,
    m20_axis_0_0_tready,
    m20_axis_0_0_tvalid,
    m21_axis_0_0_tdata,
    m21_axis_0_0_tready,
    m21_axis_0_0_tvalid,
    m22_axis_0_0_tdata,
    m22_axis_0_0_tready,
    m22_axis_0_0_tvalid,
    m23_axis_0_0_tdata,
    m23_axis_0_0_tready,
    m23_axis_0_0_tvalid,
    m30_axis_0_0_tdata,
    m30_axis_0_0_tready,
    m30_axis_0_0_tvalid,
    m31_axis_0_0_tdata,
    m31_axis_0_0_tready,
    m31_axis_0_0_tvalid,
    m32_axis_0_0_tdata,
    m32_axis_0_0_tready,
    m32_axis_0_0_tvalid,
    m33_axis_0_0_tdata,
    m33_axis_0_0_tready,
    m33_axis_0_0_tvalid,
    rst_100m,
    rst_200m,
    rst_300m,
    rst_50m,
    s00_axis_0_0_tdata,
    s00_axis_0_0_tready,
    s00_axis_0_0_tvalid,
    s02_axis_0_0_tdata,
    s02_axis_0_0_tready,
    s02_axis_0_0_tvalid,
    s10_axis_0_0_tdata,
    s10_axis_0_0_tready,
    s10_axis_0_0_tvalid,
    s12_axis_0_0_tdata,
    s12_axis_0_0_tready,
    s12_axis_0_0_tvalid,
    s20_axis_0_0_tdata,
    s20_axis_0_0_tready,
    s20_axis_0_0_tvalid,
    s22_axis_0_0_tdata,
    s22_axis_0_0_tready,
    s22_axis_0_0_tvalid,
    s30_axis_0_0_tdata,
    s30_axis_0_0_tready,
    s30_axis_0_0_tvalid,
    s32_axis_0_0_tdata,
    s32_axis_0_0_tready,
    s32_axis_0_0_tvalid,
    sysref_in_0_0_diff_n,
    sysref_in_0_0_diff_p,
    user_sysref_adc_0_0,
    user_sysref_dac_0_0,
    vin0_01_0_0_v_n,
    vin0_01_0_0_v_p,
    vin0_23_0_0_v_n,
    vin0_23_0_0_v_p,
    vin1_01_0_0_v_n,
    vin1_01_0_0_v_p,
    vin1_23_0_0_v_n,
    vin1_23_0_0_v_p,
    vin2_01_0_0_v_n,
    vin2_01_0_0_v_p,
    vin2_23_0_0_v_n,
    vin2_23_0_0_v_p,
    vin3_01_0_0_v_n,
    vin3_01_0_0_v_p,
    vin3_23_0_0_v_n,
    vin3_23_0_0_v_p,
    vout00_0_0_v_n,
    vout00_0_0_v_p,
    vout02_0_0_v_n,
    vout02_0_0_v_p,
    vout10_0_0_v_n,
    vout10_0_0_v_p,
    vout12_0_0_v_n,
    vout12_0_0_v_p,
    vout20_0_0_v_n,
    vout20_0_0_v_p,
    vout22_0_0_v_n,
    vout22_0_0_v_p,
    vout30_0_0_v_n,
    vout30_0_0_v_p,
    vout32_0_0_v_n,
    vout32_0_0_v_p);
  output TCK_0;
  output TDI_0;
  input TDO_0;
  output TMS_0;
  input adc0_clk_0_0_clk_n;
  input adc0_clk_0_0_clk_p;
  input adc1_clk_0_0_clk_n;
  input adc1_clk_0_0_clk_p;
  input adc2_clk_0_0_clk_n;
  input adc2_clk_0_0_clk_p;
  input adc3_clk_0_0_clk_n;
  input adc3_clk_0_0_clk_p;
  output axi_c2c_link_status_out_vu9p0;
  output axi_c2c_link_status_out_vu9p1;
  input axi_c2c_selio_rx_clk_in_vu9p0;
  input axi_c2c_selio_rx_clk_in_vu9p1;
  input [8:0]axi_c2c_selio_rx_data_in_vu9p0;
  input [8:0]axi_c2c_selio_rx_data_in_vu9p1;
  output axi_c2c_selio_tx_clk_out_vu9p0;
  output axi_c2c_selio_tx_clk_out_vu9p1;
  output [8:0]axi_c2c_selio_tx_data_out_vu9p0;
  output [8:0]axi_c2c_selio_tx_data_out_vu9p1;
  input clk_100m;
  input clk_200m;
  input clk_300m;
  input clk_50m;
  input dac0_clk_0_0_clk_n;
  input dac0_clk_0_0_clk_p;
  input dac2_clk_0_0_clk_n;
  input dac2_clk_0_0_clk_p;
  output [31:0]dma_read_tdata;
  output dma_read_tlast;
  input dma_read_tready;
  output dma_read_tvalid;
  input [31:0]dma_write_tdata;
  input dma_write_tlast;
  output dma_write_tready;
  input dma_write_tvalid;
  output local_clk_vu9p;
  output [19:0]local_rdadd_vu9p;
  output [15:0]local_rdcs_vu9p;
  input [511:0]local_rddat_vu9p;
  output local_rden_vu9p;
  input [15:0]local_rdvad_vu9p;
  output local_rst_vu9p;
  output [19:0]local_wradd_vu9p;
  output [15:0]local_wrcs_vu9p;
  output [31:0]local_wrdat_vu9p;
  output local_wren_vu9p;
  output [127:0]m00_axis_0_0_tdata;
  input m00_axis_0_0_tready;
  output m00_axis_0_0_tvalid;
  output [127:0]m01_axis_0_0_tdata;
  input m01_axis_0_0_tready;
  output m01_axis_0_0_tvalid;
  output [127:0]m02_axis_0_0_tdata;
  input m02_axis_0_0_tready;
  output m02_axis_0_0_tvalid;
  output [127:0]m03_axis_0_0_tdata;
  input m03_axis_0_0_tready;
  output m03_axis_0_0_tvalid;
  output [127:0]m10_axis_0_0_tdata;
  input m10_axis_0_0_tready;
  output m10_axis_0_0_tvalid;
  output [127:0]m11_axis_0_0_tdata;
  input m11_axis_0_0_tready;
  output m11_axis_0_0_tvalid;
  output [127:0]m12_axis_0_0_tdata;
  input m12_axis_0_0_tready;
  output m12_axis_0_0_tvalid;
  output [127:0]m13_axis_0_0_tdata;
  input m13_axis_0_0_tready;
  output m13_axis_0_0_tvalid;
  output [127:0]m20_axis_0_0_tdata;
  input m20_axis_0_0_tready;
  output m20_axis_0_0_tvalid;
  output [127:0]m21_axis_0_0_tdata;
  input m21_axis_0_0_tready;
  output m21_axis_0_0_tvalid;
  output [127:0]m22_axis_0_0_tdata;
  input m22_axis_0_0_tready;
  output m22_axis_0_0_tvalid;
  output [127:0]m23_axis_0_0_tdata;
  input m23_axis_0_0_tready;
  output m23_axis_0_0_tvalid;
  output [127:0]m30_axis_0_0_tdata;
  input m30_axis_0_0_tready;
  output m30_axis_0_0_tvalid;
  output [127:0]m31_axis_0_0_tdata;
  input m31_axis_0_0_tready;
  output m31_axis_0_0_tvalid;
  output [127:0]m32_axis_0_0_tdata;
  input m32_axis_0_0_tready;
  output m32_axis_0_0_tvalid;
  output [127:0]m33_axis_0_0_tdata;
  input m33_axis_0_0_tready;
  output m33_axis_0_0_tvalid;
  input rst_100m;
  input rst_200m;
  input rst_300m;
  input rst_50m;
  input [63:0]s00_axis_0_0_tdata;
  output s00_axis_0_0_tready;
  input s00_axis_0_0_tvalid;
  input [63:0]s02_axis_0_0_tdata;
  output s02_axis_0_0_tready;
  input s02_axis_0_0_tvalid;
  input [63:0]s10_axis_0_0_tdata;
  output s10_axis_0_0_tready;
  input s10_axis_0_0_tvalid;
  input [63:0]s12_axis_0_0_tdata;
  output s12_axis_0_0_tready;
  input s12_axis_0_0_tvalid;
  input [63:0]s20_axis_0_0_tdata;
  output s20_axis_0_0_tready;
  input s20_axis_0_0_tvalid;
  input [63:0]s22_axis_0_0_tdata;
  output s22_axis_0_0_tready;
  input s22_axis_0_0_tvalid;
  input [63:0]s30_axis_0_0_tdata;
  output s30_axis_0_0_tready;
  input s30_axis_0_0_tvalid;
  input [63:0]s32_axis_0_0_tdata;
  output s32_axis_0_0_tready;
  input s32_axis_0_0_tvalid;
  input sysref_in_0_0_diff_n;
  input sysref_in_0_0_diff_p;
  input user_sysref_adc_0_0;
  input user_sysref_dac_0_0;
  input vin0_01_0_0_v_n;
  input vin0_01_0_0_v_p;
  input vin0_23_0_0_v_n;
  input vin0_23_0_0_v_p;
  input vin1_01_0_0_v_n;
  input vin1_01_0_0_v_p;
  input vin1_23_0_0_v_n;
  input vin1_23_0_0_v_p;
  input vin2_01_0_0_v_n;
  input vin2_01_0_0_v_p;
  input vin2_23_0_0_v_n;
  input vin2_23_0_0_v_p;
  input vin3_01_0_0_v_n;
  input vin3_01_0_0_v_p;
  input vin3_23_0_0_v_n;
  input vin3_23_0_0_v_p;
  output vout00_0_0_v_n;
  output vout00_0_0_v_p;
  output vout02_0_0_v_n;
  output vout02_0_0_v_p;
  output vout10_0_0_v_n;
  output vout10_0_0_v_p;
  output vout12_0_0_v_n;
  output vout12_0_0_v_p;
  output vout20_0_0_v_n;
  output vout20_0_0_v_p;
  output vout22_0_0_v_n;
  output vout22_0_0_v_p;
  output vout30_0_0_v_n;
  output vout30_0_0_v_p;
  output vout32_0_0_v_n;
  output vout32_0_0_v_p;

  wire TCK_0;
  wire TDI_0;
  wire TDO_0;
  wire TMS_0;
  wire adc0_clk_0_0_clk_n;
  wire adc0_clk_0_0_clk_p;
  wire adc1_clk_0_0_clk_n;
  wire adc1_clk_0_0_clk_p;
  wire adc2_clk_0_0_clk_n;
  wire adc2_clk_0_0_clk_p;
  wire adc3_clk_0_0_clk_n;
  wire adc3_clk_0_0_clk_p;
  wire axi_c2c_link_status_out_vu9p0;
  wire axi_c2c_link_status_out_vu9p1;
  wire axi_c2c_selio_rx_clk_in_vu9p0;
  wire axi_c2c_selio_rx_clk_in_vu9p1;
  wire [8:0]axi_c2c_selio_rx_data_in_vu9p0;
  wire [8:0]axi_c2c_selio_rx_data_in_vu9p1;
  wire axi_c2c_selio_tx_clk_out_vu9p0;
  wire axi_c2c_selio_tx_clk_out_vu9p1;
  wire [8:0]axi_c2c_selio_tx_data_out_vu9p0;
  wire [8:0]axi_c2c_selio_tx_data_out_vu9p1;
  wire clk_100m;
  wire clk_200m;
  wire clk_300m;
  wire clk_50m;
  wire dac0_clk_0_0_clk_n;
  wire dac0_clk_0_0_clk_p;
  wire dac2_clk_0_0_clk_n;
  wire dac2_clk_0_0_clk_p;
  wire [31:0]dma_read_tdata;
  wire dma_read_tlast;
  wire dma_read_tready;
  wire dma_read_tvalid;
  wire [31:0]dma_write_tdata;
  wire dma_write_tlast;
  wire dma_write_tready;
  wire dma_write_tvalid;
  wire local_clk_vu9p;
  wire [19:0]local_rdadd_vu9p;
  wire [15:0]local_rdcs_vu9p;
  wire [511:0]local_rddat_vu9p;
  wire local_rden_vu9p;
  wire [15:0]local_rdvad_vu9p;
  wire local_rst_vu9p;
  wire [19:0]local_wradd_vu9p;
  wire [15:0]local_wrcs_vu9p;
  wire [31:0]local_wrdat_vu9p;
  wire local_wren_vu9p;
  wire [127:0]m00_axis_0_0_tdata;
  wire m00_axis_0_0_tready;
  wire m00_axis_0_0_tvalid;
  wire [127:0]m01_axis_0_0_tdata;
  wire m01_axis_0_0_tready;
  wire m01_axis_0_0_tvalid;
  wire [127:0]m02_axis_0_0_tdata;
  wire m02_axis_0_0_tready;
  wire m02_axis_0_0_tvalid;
  wire [127:0]m03_axis_0_0_tdata;
  wire m03_axis_0_0_tready;
  wire m03_axis_0_0_tvalid;
  wire [127:0]m10_axis_0_0_tdata;
  wire m10_axis_0_0_tready;
  wire m10_axis_0_0_tvalid;
  wire [127:0]m11_axis_0_0_tdata;
  wire m11_axis_0_0_tready;
  wire m11_axis_0_0_tvalid;
  wire [127:0]m12_axis_0_0_tdata;
  wire m12_axis_0_0_tready;
  wire m12_axis_0_0_tvalid;
  wire [127:0]m13_axis_0_0_tdata;
  wire m13_axis_0_0_tready;
  wire m13_axis_0_0_tvalid;
  wire [127:0]m20_axis_0_0_tdata;
  wire m20_axis_0_0_tready;
  wire m20_axis_0_0_tvalid;
  wire [127:0]m21_axis_0_0_tdata;
  wire m21_axis_0_0_tready;
  wire m21_axis_0_0_tvalid;
  wire [127:0]m22_axis_0_0_tdata;
  wire m22_axis_0_0_tready;
  wire m22_axis_0_0_tvalid;
  wire [127:0]m23_axis_0_0_tdata;
  wire m23_axis_0_0_tready;
  wire m23_axis_0_0_tvalid;
  wire [127:0]m30_axis_0_0_tdata;
  wire m30_axis_0_0_tready;
  wire m30_axis_0_0_tvalid;
  wire [127:0]m31_axis_0_0_tdata;
  wire m31_axis_0_0_tready;
  wire m31_axis_0_0_tvalid;
  wire [127:0]m32_axis_0_0_tdata;
  wire m32_axis_0_0_tready;
  wire m32_axis_0_0_tvalid;
  wire [127:0]m33_axis_0_0_tdata;
  wire m33_axis_0_0_tready;
  wire m33_axis_0_0_tvalid;
  wire rst_100m;
  wire rst_200m;
  wire rst_300m;
  wire rst_50m;
  wire [63:0]s00_axis_0_0_tdata;
  wire s00_axis_0_0_tready;
  wire s00_axis_0_0_tvalid;
  wire [63:0]s02_axis_0_0_tdata;
  wire s02_axis_0_0_tready;
  wire s02_axis_0_0_tvalid;
  wire [63:0]s10_axis_0_0_tdata;
  wire s10_axis_0_0_tready;
  wire s10_axis_0_0_tvalid;
  wire [63:0]s12_axis_0_0_tdata;
  wire s12_axis_0_0_tready;
  wire s12_axis_0_0_tvalid;
  wire [63:0]s20_axis_0_0_tdata;
  wire s20_axis_0_0_tready;
  wire s20_axis_0_0_tvalid;
  wire [63:0]s22_axis_0_0_tdata;
  wire s22_axis_0_0_tready;
  wire s22_axis_0_0_tvalid;
  wire [63:0]s30_axis_0_0_tdata;
  wire s30_axis_0_0_tready;
  wire s30_axis_0_0_tvalid;
  wire [63:0]s32_axis_0_0_tdata;
  wire s32_axis_0_0_tready;
  wire s32_axis_0_0_tvalid;
  wire sysref_in_0_0_diff_n;
  wire sysref_in_0_0_diff_p;
  wire user_sysref_adc_0_0;
  wire user_sysref_dac_0_0;
  wire vin0_01_0_0_v_n;
  wire vin0_01_0_0_v_p;
  wire vin0_23_0_0_v_n;
  wire vin0_23_0_0_v_p;
  wire vin1_01_0_0_v_n;
  wire vin1_01_0_0_v_p;
  wire vin1_23_0_0_v_n;
  wire vin1_23_0_0_v_p;
  wire vin2_01_0_0_v_n;
  wire vin2_01_0_0_v_p;
  wire vin2_23_0_0_v_n;
  wire vin2_23_0_0_v_p;
  wire vin3_01_0_0_v_n;
  wire vin3_01_0_0_v_p;
  wire vin3_23_0_0_v_n;
  wire vin3_23_0_0_v_p;
  wire vout00_0_0_v_n;
  wire vout00_0_0_v_p;
  wire vout02_0_0_v_n;
  wire vout02_0_0_v_p;
  wire vout10_0_0_v_n;
  wire vout10_0_0_v_p;
  wire vout12_0_0_v_n;
  wire vout12_0_0_v_p;
  wire vout20_0_0_v_n;
  wire vout20_0_0_v_p;
  wire vout22_0_0_v_n;
  wire vout22_0_0_v_p;
  wire vout30_0_0_v_n;
  wire vout30_0_0_v_p;
  wire vout32_0_0_v_n;
  wire vout32_0_0_v_p;

  design_1 design_1_i
       (.TCK_0(TCK_0),
        .TDI_0(TDI_0),
        .TDO_0(TDO_0),
        .TMS_0(TMS_0),
        .adc0_clk_0_0_clk_n(adc0_clk_0_0_clk_n),
        .adc0_clk_0_0_clk_p(adc0_clk_0_0_clk_p),
        .adc1_clk_0_0_clk_n(adc1_clk_0_0_clk_n),
        .adc1_clk_0_0_clk_p(adc1_clk_0_0_clk_p),
        .adc2_clk_0_0_clk_n(adc2_clk_0_0_clk_n),
        .adc2_clk_0_0_clk_p(adc2_clk_0_0_clk_p),
        .adc3_clk_0_0_clk_n(adc3_clk_0_0_clk_n),
        .adc3_clk_0_0_clk_p(adc3_clk_0_0_clk_p),
        .axi_c2c_link_status_out_vu9p0(axi_c2c_link_status_out_vu9p0),
        .axi_c2c_link_status_out_vu9p1(axi_c2c_link_status_out_vu9p1),
        .axi_c2c_selio_rx_clk_in_vu9p0(axi_c2c_selio_rx_clk_in_vu9p0),
        .axi_c2c_selio_rx_clk_in_vu9p1(axi_c2c_selio_rx_clk_in_vu9p1),
        .axi_c2c_selio_rx_data_in_vu9p0(axi_c2c_selio_rx_data_in_vu9p0),
        .axi_c2c_selio_rx_data_in_vu9p1(axi_c2c_selio_rx_data_in_vu9p1),
        .axi_c2c_selio_tx_clk_out_vu9p0(axi_c2c_selio_tx_clk_out_vu9p0),
        .axi_c2c_selio_tx_clk_out_vu9p1(axi_c2c_selio_tx_clk_out_vu9p1),
        .axi_c2c_selio_tx_data_out_vu9p0(axi_c2c_selio_tx_data_out_vu9p0),
        .axi_c2c_selio_tx_data_out_vu9p1(axi_c2c_selio_tx_data_out_vu9p1),
        .clk_100m(clk_100m),
        .clk_200m(clk_200m),
        .clk_300m(clk_300m),
        .clk_50m(clk_50m),
        .dac0_clk_0_0_clk_n(dac0_clk_0_0_clk_n),
        .dac0_clk_0_0_clk_p(dac0_clk_0_0_clk_p),
        .dac2_clk_0_0_clk_n(dac2_clk_0_0_clk_n),
        .dac2_clk_0_0_clk_p(dac2_clk_0_0_clk_p),
        .dma_read_tdata(dma_read_tdata),
        .dma_read_tlast(dma_read_tlast),
        .dma_read_tready(dma_read_tready),
        .dma_read_tvalid(dma_read_tvalid),
        .dma_write_tdata(dma_write_tdata),
        .dma_write_tlast(dma_write_tlast),
        .dma_write_tready(dma_write_tready),
        .dma_write_tvalid(dma_write_tvalid),
        .local_clk_vu9p(local_clk_vu9p),
        .local_rdadd_vu9p(local_rdadd_vu9p),
        .local_rdcs_vu9p(local_rdcs_vu9p),
        .local_rddat_vu9p(local_rddat_vu9p),
        .local_rden_vu9p(local_rden_vu9p),
        .local_rdvad_vu9p(local_rdvad_vu9p),
        .local_rst_vu9p(local_rst_vu9p),
        .local_wradd_vu9p(local_wradd_vu9p),
        .local_wrcs_vu9p(local_wrcs_vu9p),
        .local_wrdat_vu9p(local_wrdat_vu9p),
        .local_wren_vu9p(local_wren_vu9p),
        .m00_axis_0_0_tdata(m00_axis_0_0_tdata),
        .m00_axis_0_0_tready(m00_axis_0_0_tready),
        .m00_axis_0_0_tvalid(m00_axis_0_0_tvalid),
        .m01_axis_0_0_tdata(m01_axis_0_0_tdata),
        .m01_axis_0_0_tready(m01_axis_0_0_tready),
        .m01_axis_0_0_tvalid(m01_axis_0_0_tvalid),
        .m02_axis_0_0_tdata(m02_axis_0_0_tdata),
        .m02_axis_0_0_tready(m02_axis_0_0_tready),
        .m02_axis_0_0_tvalid(m02_axis_0_0_tvalid),
        .m03_axis_0_0_tdata(m03_axis_0_0_tdata),
        .m03_axis_0_0_tready(m03_axis_0_0_tready),
        .m03_axis_0_0_tvalid(m03_axis_0_0_tvalid),
        .m10_axis_0_0_tdata(m10_axis_0_0_tdata),
        .m10_axis_0_0_tready(m10_axis_0_0_tready),
        .m10_axis_0_0_tvalid(m10_axis_0_0_tvalid),
        .m11_axis_0_0_tdata(m11_axis_0_0_tdata),
        .m11_axis_0_0_tready(m11_axis_0_0_tready),
        .m11_axis_0_0_tvalid(m11_axis_0_0_tvalid),
        .m12_axis_0_0_tdata(m12_axis_0_0_tdata),
        .m12_axis_0_0_tready(m12_axis_0_0_tready),
        .m12_axis_0_0_tvalid(m12_axis_0_0_tvalid),
        .m13_axis_0_0_tdata(m13_axis_0_0_tdata),
        .m13_axis_0_0_tready(m13_axis_0_0_tready),
        .m13_axis_0_0_tvalid(m13_axis_0_0_tvalid),
        .m20_axis_0_0_tdata(m20_axis_0_0_tdata),
        .m20_axis_0_0_tready(m20_axis_0_0_tready),
        .m20_axis_0_0_tvalid(m20_axis_0_0_tvalid),
        .m21_axis_0_0_tdata(m21_axis_0_0_tdata),
        .m21_axis_0_0_tready(m21_axis_0_0_tready),
        .m21_axis_0_0_tvalid(m21_axis_0_0_tvalid),
        .m22_axis_0_0_tdata(m22_axis_0_0_tdata),
        .m22_axis_0_0_tready(m22_axis_0_0_tready),
        .m22_axis_0_0_tvalid(m22_axis_0_0_tvalid),
        .m23_axis_0_0_tdata(m23_axis_0_0_tdata),
        .m23_axis_0_0_tready(m23_axis_0_0_tready),
        .m23_axis_0_0_tvalid(m23_axis_0_0_tvalid),
        .m30_axis_0_0_tdata(m30_axis_0_0_tdata),
        .m30_axis_0_0_tready(m30_axis_0_0_tready),
        .m30_axis_0_0_tvalid(m30_axis_0_0_tvalid),
        .m31_axis_0_0_tdata(m31_axis_0_0_tdata),
        .m31_axis_0_0_tready(m31_axis_0_0_tready),
        .m31_axis_0_0_tvalid(m31_axis_0_0_tvalid),
        .m32_axis_0_0_tdata(m32_axis_0_0_tdata),
        .m32_axis_0_0_tready(m32_axis_0_0_tready),
        .m32_axis_0_0_tvalid(m32_axis_0_0_tvalid),
        .m33_axis_0_0_tdata(m33_axis_0_0_tdata),
        .m33_axis_0_0_tready(m33_axis_0_0_tready),
        .m33_axis_0_0_tvalid(m33_axis_0_0_tvalid),
        .rst_100m(rst_100m),
        .rst_200m(rst_200m),
        .rst_300m(rst_300m),
        .rst_50m(rst_50m),
        .s00_axis_0_0_tdata(s00_axis_0_0_tdata),
        .s00_axis_0_0_tready(s00_axis_0_0_tready),
        .s00_axis_0_0_tvalid(s00_axis_0_0_tvalid),
        .s02_axis_0_0_tdata(s02_axis_0_0_tdata),
        .s02_axis_0_0_tready(s02_axis_0_0_tready),
        .s02_axis_0_0_tvalid(s02_axis_0_0_tvalid),
        .s10_axis_0_0_tdata(s10_axis_0_0_tdata),
        .s10_axis_0_0_tready(s10_axis_0_0_tready),
        .s10_axis_0_0_tvalid(s10_axis_0_0_tvalid),
        .s12_axis_0_0_tdata(s12_axis_0_0_tdata),
        .s12_axis_0_0_tready(s12_axis_0_0_tready),
        .s12_axis_0_0_tvalid(s12_axis_0_0_tvalid),
        .s20_axis_0_0_tdata(s20_axis_0_0_tdata),
        .s20_axis_0_0_tready(s20_axis_0_0_tready),
        .s20_axis_0_0_tvalid(s20_axis_0_0_tvalid),
        .s22_axis_0_0_tdata(s22_axis_0_0_tdata),
        .s22_axis_0_0_tready(s22_axis_0_0_tready),
        .s22_axis_0_0_tvalid(s22_axis_0_0_tvalid),
        .s30_axis_0_0_tdata(s30_axis_0_0_tdata),
        .s30_axis_0_0_tready(s30_axis_0_0_tready),
        .s30_axis_0_0_tvalid(s30_axis_0_0_tvalid),
        .s32_axis_0_0_tdata(s32_axis_0_0_tdata),
        .s32_axis_0_0_tready(s32_axis_0_0_tready),
        .s32_axis_0_0_tvalid(s32_axis_0_0_tvalid),
        .sysref_in_0_0_diff_n(sysref_in_0_0_diff_n),
        .sysref_in_0_0_diff_p(sysref_in_0_0_diff_p),
        .user_sysref_adc_0_0(user_sysref_adc_0_0),
        .user_sysref_dac_0_0(user_sysref_dac_0_0),
        .vin0_01_0_0_v_n(vin0_01_0_0_v_n),
        .vin0_01_0_0_v_p(vin0_01_0_0_v_p),
        .vin0_23_0_0_v_n(vin0_23_0_0_v_n),
        .vin0_23_0_0_v_p(vin0_23_0_0_v_p),
        .vin1_01_0_0_v_n(vin1_01_0_0_v_n),
        .vin1_01_0_0_v_p(vin1_01_0_0_v_p),
        .vin1_23_0_0_v_n(vin1_23_0_0_v_n),
        .vin1_23_0_0_v_p(vin1_23_0_0_v_p),
        .vin2_01_0_0_v_n(vin2_01_0_0_v_n),
        .vin2_01_0_0_v_p(vin2_01_0_0_v_p),
        .vin2_23_0_0_v_n(vin2_23_0_0_v_n),
        .vin2_23_0_0_v_p(vin2_23_0_0_v_p),
        .vin3_01_0_0_v_n(vin3_01_0_0_v_n),
        .vin3_01_0_0_v_p(vin3_01_0_0_v_p),
        .vin3_23_0_0_v_n(vin3_23_0_0_v_n),
        .vin3_23_0_0_v_p(vin3_23_0_0_v_p),
        .vout00_0_0_v_n(vout00_0_0_v_n),
        .vout00_0_0_v_p(vout00_0_0_v_p),
        .vout02_0_0_v_n(vout02_0_0_v_n),
        .vout02_0_0_v_p(vout02_0_0_v_p),
        .vout10_0_0_v_n(vout10_0_0_v_n),
        .vout10_0_0_v_p(vout10_0_0_v_p),
        .vout12_0_0_v_n(vout12_0_0_v_n),
        .vout12_0_0_v_p(vout12_0_0_v_p),
        .vout20_0_0_v_n(vout20_0_0_v_n),
        .vout20_0_0_v_p(vout20_0_0_v_p),
        .vout22_0_0_v_n(vout22_0_0_v_n),
        .vout22_0_0_v_p(vout22_0_0_v_p),
        .vout30_0_0_v_n(vout30_0_0_v_n),
        .vout30_0_0_v_p(vout30_0_0_v_p),
        .vout32_0_0_v_n(vout32_0_0_v_n),
        .vout32_0_0_v_p(vout32_0_0_v_p));
endmodule
