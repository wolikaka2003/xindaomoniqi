`timescale 1ns/1ps
//1个aurora传2路,在ZU选择要大时延的路
//1个9P先做2通道 64*3*300m/8=7.2GB
//256->256->128->512   64占1addr 64Gb 30位宽的地址  ddr 512@300M
module Aurora_data_top (
    input               clk             ,
    input               rst             ,
    input               channel_up      ,
    input               aurora_clk      ,
    input logic [63:0]  i_data[1:0]     ,//外面选通道数据
   
    input logic         i_data_valid    ,
    output              i_data_ready    ,//复位时恒1？

    output [255:0]      o_data          ,
    output              o_data_valid    ,
    input               o_data_ready    ,

    input [255:0]f1_rfsoc1_m_axi_rx_tdata ,
    input f1_rfsoc1_m_axi_rx_tvalid,

    output [255:0]  bigdelay_rxdata ,
    output          bigdelay_rxvalid 
);
logic rstn;
assign rstn= (~rst) & channel_up;
logic [15:0]rstn1;
always @(posedge clk or negedge  rstn) begin
    if(!rstn)
        rstn1<='d0;
    else 
        rstn1<={rstn1,1'b1};
end

logic [255:0]data_st;
assign data_st={'d0, i_data[1],i_data[0]};


// fifo_aurora_cdc u_fifo_aurora_cdc (
//     .m_aclk                            (aurora_clk                ),// input wire m_aclk
//     .s_aclk                            (clk                       ),// input wire s_aclk
//     .s_aresetn                         (rstn1[15]                      ),// input wire s_aresetn
//     .s_axis_tvalid                     (   i_data_valid  &   rstn1[15]              ),// input wire s_axis_tvalid
//     .s_axis_tready                     (i_data_ready              ),// output wire s_axis_tready
//     .s_axis_tdata                      (data_st                   ),// input wire [255 : 0] s_axis_tdata
//     .m_axis_tvalid                     (o_data_valid              ),// output wire m_axis_tvalid
//     .m_axis_tready                     (o_data_ready              ),// input wire m_axis_tready
//     .m_axis_tdata                      (o_data                    ) // output wire [255 : 0] m_axis_tdata
// );

wire [31 : 0] axis_wr_data_count;
wire [31 : 0] axis_rd_data_count;
wire almost_empty;
wire almost_full;
axis_txd_fifo u_axis_txd_fifo (
  .s_axis_aresetn(rstn1[15]),          // input wire s_axis_aresetn
  .s_axis_aclk(clk),                // input wire s_axis_aclk
  .s_axis_tvalid(i_data_valid  &   rstn1[15] ),            // input wire s_axis_tvalid
  .s_axis_tready(i_data_ready),            // output wire s_axis_tready
  .s_axis_tdata(data_st),              // input wire [255 : 0] s_axis_tdata
  .m_axis_aclk(aurora_clk),                // input wire m_axis_aclk
  .m_axis_tvalid(o_data_valid),            // output wire m_axis_tvalid
  .m_axis_tready(o_data_ready),            // input wire m_axis_tready
  .m_axis_tdata(o_data),              // output wire [255 : 0] m_axis_tdata
  .axis_wr_data_count(axis_wr_data_count),  // output wire [31 : 0] axis_wr_data_count
  .axis_rd_data_count(axis_rd_data_count),  // output wire [31 : 0] axis_rd_data_count
  .almost_empty(almost_empty),              // output wire almost_empty
  .almost_full(almost_full)                 // output wire almost_full
);

// ila_aurora ila_aurora_2 (
// 	.clk(aurora_clk), // input wire clk


// 	.probe0(
//         {
//             o_data_valid,
//             o_data_ready,
//             o_data,
//             channel_up
//         }
//     ) // input wire [259:0] probe0
// );

// ila_aurora ila_aurora_1 (
// 	.clk(clk), // input wire clk


// 	.probe0(
//         {
//             rstn1[15],
//             rst,
//             i_data_ready,
//             data_st[63:0] ,
//             data_st[63+64:0+64],
//             almost_empty,
//             almost_full,
//             axis_rd_data_count,
//             axis_wr_data_count

//         }
//     ) // input wire [259:0] probe0
// );


//rx 转时钟


wire bigdelay_rx_ready;
axis_txd_fifo u_axis_rrxd_fifo (
  .s_axis_aresetn(rstn1[15]),          // input wire s_axis_aresetn
  .s_axis_aclk(aurora_clk),                // input wire s_axis_aclk
  .s_axis_tvalid(   f1_rfsoc1_m_axi_rx_tvalid),            // input wire s_axis_tvalid
  .s_axis_tready(bigdelay_rx_ready),            // output wire s_axis_tready
  .s_axis_tdata(f1_rfsoc1_m_axi_rx_tdata),              // input wire [255 : 0] s_axis_tdata
  .m_axis_aclk(clk),                // input wire m_axis_aclk
  .m_axis_tvalid( bigdelay_rxvalid),            // output wire m_axis_tvalid
  .m_axis_tready(1'b1 ),            // input wire m_axis_tready
  .m_axis_tdata( bigdelay_rxdata),              // output wire [255 : 0] m_axis_tdata
  .axis_wr_data_count( ),  // output wire [31 : 0] axis_wr_data_count
  .axis_rd_data_count( ),  // output wire [31 : 0] axis_rd_data_count
  .almost_empty( ),              // output wire almost_empty
  .almost_full( )                 // output wire almost_full
);

// ila_bigdelayrx ila_bigdelayrx (
// 	.clk(clk), // input wire clk


// 	.probe0(
//         {
//             bigdelay_rxvalid,
//             bigdelay_rxdata[63:0],
//             bigdelay_rx_ready,
//             i_data_ready,
//             rstn1[15]
//         }
//     ) // input wire [65:0] probe0
// );










    
endmodule