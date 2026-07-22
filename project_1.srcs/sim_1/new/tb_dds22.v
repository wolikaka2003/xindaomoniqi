`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/12 15:13:12
// Design Name: 
// Module Name: tb_dds22
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_dds22(

    );
reg clk600=1;
reg clk300=1;

always #0.83 clk600=~clk600;
always #1.66 clk300=~clk300;
reg rst=1;
initial begin #2000 rst=0; end

wire [31:0]pinc_hz=32'd45545534;
 wire m_axis_data_tvalid         ;
 wire [31 : 0] m_axis_data_tdata ;
 
 
 
 
  wire [63:0]M_AXIS_0_tdata;
  wire M_AXIS_0_tready=1;
  wire M_AXIS_0_tvalid;
  wire [63:0]M_AXIS_1_tdata;
  wire M_AXIS_1_tready=1;
  wire M_AXIS_1_tvalid;
  wire [63:0]M_AXIS_2_tdata;
  wire M_AXIS_2_tready=1;
  wire M_AXIS_2_tvalid;
  wire [63:0]M_AXIS_3_tdata;
  wire M_AXIS_3_tready=1;
  wire M_AXIS_3_tvalid;
  wire [63:0]M_AXIS_4_tdata;
  wire M_AXIS_4_tready=1;
  wire M_AXIS_4_tvalid;
  wire [63:0]M_AXIS_5_tdata;
  wire M_AXIS_5_tready=1;
  wire M_AXIS_5_tvalid;
  wire [63:0]M_AXIS_6_tdata;
  wire M_AXIS_6_tready=1;
  wire M_AXIS_6_tvalid;
  wire [63:0]M_AXIS_7_tdata;
  wire M_AXIS_7_tready=1;
  wire M_AXIS_7_tvalid;
  wire [63:0]M_AXIS_8_tdata;
  wire M_AXIS_8_tready=1;
  wire M_AXIS_8_tvalid;
  wire [63:0]M_AXIS_9_tdata;
  wire M_AXIS_9_tready=1;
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
//dds_compiler_600 dds_compiler_600 (
//  .aclk(clk600),                                  // input wire aclk
//  .s_axis_config_tvalid(1'b1),  // input wire s_axis_config_tvalid
//  .s_axis_config_tdata({32'd0,pinc_hz}),    // input wire [63 : 0] s_axis_config_tdata
//  .m_axis_data_tvalid(m_axis_data_tvalid),      // output wire m_axis_data_tvalid
//  .m_axis_data_tdata(m_axis_data_tdata)         // output wire [31 : 0] m_axis_data_tdata
//);

// wire m_axis_data_tvalid1            ;
// wire [31 : 0] m_axis_data_tdata1    ;
//  wire m_axis_data_tvalid2            ;
// wire [31 : 0] m_axis_data_tdata2    ;

//dds_compiler_300 dds_compiler_300 (
//  .aclk(clk300),                                  // input wire aclk
//  .s_axis_config_tvalid(1'b1),  // input wire s_axis_config_tvalid
//  .s_axis_config_tdata({32'd0,pinc_hz[30:0],1'b0}),    // input wire [63 : 0] s_axis_config_tdata
//  .m_axis_data_tvalid(m_axis_data_tvalid1),      // output wire m_axis_data_tvalid
//  .m_axis_data_tdata(m_axis_data_tdata1)         // output wire [31 : 0] m_axis_data_tdata
//);


//dds_compiler_300 dds_compiler_3002 (
//  .aclk(clk300),                                  // input wire aclk
//  .s_axis_config_tvalid(1'b1),  // input wire s_axis_config_tvalid
//  .s_axis_config_tdata({pinc_hz,pinc_hz[30:0],1'b0}),    // input wire [63 : 0] s_axis_config_tdata
//  .m_axis_data_tvalid(m_axis_data_tvalid2),      // output wire m_axis_data_tvalid
//  .m_axis_data_tdata(m_axis_data_tdata2)         // output wire [31 : 0] m_axis_data_tdata
//);
bd_dds_wrapper u_bd_dds_wrapper(

    .M_AXIS_0_tdata         ( M_AXIS_0_tdata         )   ,
    .M_AXIS_0_tready        (  M_AXIS_0_tready       )   ,
    .M_AXIS_0_tvalid        (  M_AXIS_0_tvalid       )   ,
    .M_AXIS_1_tdata         ( M_AXIS_1_tdata         )   ,
    .M_AXIS_1_tready        (  M_AXIS_1_tready       )   ,
    .M_AXIS_1_tvalid        (  M_AXIS_1_tvalid       )   ,
    .M_AXIS_2_tdata         ( M_AXIS_2_tdata         )   ,
    .M_AXIS_2_tready        (  M_AXIS_2_tready       )   ,
    .M_AXIS_2_tvalid        (  M_AXIS_2_tvalid       )   ,
    .M_AXIS_3_tdata         ( M_AXIS_3_tdata         )   ,
    .M_AXIS_3_tready        (  M_AXIS_3_tready       )   ,
    .M_AXIS_3_tvalid        (  M_AXIS_3_tvalid       )   ,
    .M_AXIS_4_tdata         ( M_AXIS_4_tdata         )   ,
    .M_AXIS_4_tready        (  M_AXIS_4_tready       )   ,
    .M_AXIS_4_tvalid        (  M_AXIS_4_tvalid       )   ,
    .M_AXIS_5_tdata         ( M_AXIS_5_tdata         )   ,
    .M_AXIS_5_tready        (  M_AXIS_5_tready       )   ,
    .M_AXIS_5_tvalid        (  M_AXIS_5_tvalid       )   ,
    .M_AXIS_6_tdata         ( M_AXIS_6_tdata         )   ,
    .M_AXIS_6_tready        (  M_AXIS_6_tready       )   ,
    .M_AXIS_6_tvalid        (  M_AXIS_6_tvalid       )   ,
    .M_AXIS_7_tdata         ( M_AXIS_7_tdata         )   ,
    .M_AXIS_7_tready        (  M_AXIS_7_tready       )   ,
    .M_AXIS_7_tvalid        (  M_AXIS_7_tvalid       )   ,
    .M_AXIS_8_tdata         ( M_AXIS_8_tdata         )   ,
    .M_AXIS_8_tready        (  M_AXIS_8_tready       )   ,
    .M_AXIS_8_tvalid        (  M_AXIS_8_tvalid       )   ,
    .M_AXIS_9_tdata         ( M_AXIS_9_tdata         )   ,
    .M_AXIS_9_tready        (  M_AXIS_9_tready       )   ,
    .M_AXIS_9_tvalid        (  M_AXIS_9_tvalid       )   ,
    .S_AXIS_CONFIG1_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG1_tready  (              ),
    .S_AXIS_CONFIG1_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG2_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG2_tready  (              ),
    .S_AXIS_CONFIG2_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG3_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG3_tready  (              ),
    .S_AXIS_CONFIG3_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG4_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG4_tready  (              ),
    .S_AXIS_CONFIG4_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG5_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG5_tready  (              ),
    .S_AXIS_CONFIG5_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG6_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG6_tready  (              ),
    .S_AXIS_CONFIG6_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG7_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG7_tready  (              ),
    .S_AXIS_CONFIG7_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG8_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG8_tready  (              ),
    .S_AXIS_CONFIG8_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG9_tdata   (       pinc_hz       ),
    .S_AXIS_CONFIG9_tready  (              ),
    .S_AXIS_CONFIG9_tvalid  (        1'b1     ),
    .S_AXIS_CONFIG_tdata    (      pinc_hz         ),
    .S_AXIS_CONFIG_tready   (               ),
    .S_AXIS_CONFIG_tvalid   (       1'b1       ),
    .clk_300M               (       clk300                   ),
    .clk_host               (       clk600                   ),
    .resetn                 (       ~rst                     ) 


);

endmodule
