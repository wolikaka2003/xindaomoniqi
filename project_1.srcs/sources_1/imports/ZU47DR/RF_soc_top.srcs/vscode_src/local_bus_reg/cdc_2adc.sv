`timescale 1ns/100ps


//定义一片空间专门用于配置ad-da的寄存器

module cdc_2adc 
    #(
//====================================================================//
//--------------------------- 传递参数 -------------------------------//
//====================================================================//
    parameter           LOCALBUS_ADDR   = 12,
    parameter           MK          = "true",   // mark_debug & keep_true
    parameter           TEST_SEC    = 1'b1      // test area effetive or not
)
 (
   
    input                               rst1             ,
    input                               clk             ,
    input                               local_rst       ,
    input                               local_clk       ,
    input                               local_wrcs      ,//high active
    input                               local_wren      ,// 写之前存一遍寄存器用于回读 跨时钟之后存寄存器用于配置
    input       [LOCALBUS_ADDR-1:0]     local_wradd     ,
    input       [31:0]                  local_wrdat     ,
    //input                               local_rdcs      ,
    //input                               local_rden      ,
    //input       [LOCALBUS_ADDR-1:0]     local_rdadd     ,
    //output reg  [31:0]                  local_rddat = 0 ,
    //output reg                          local_rdvad = 0  ,

    output wire                         local_wren_o               ,
    output wire        [LOCALBUS_ADDR-1:0]local_wradd_o              ,
    output wire        [  31:0]         local_wrdat_o                

   // if_user_reg.master if_user_reg



);

wire rst;
assign rst=rst1|local_rst;
wire [63 : 0] din;
wire [63 : 0] dout;
wire full;
wire empty;
wire valid;
assign din={    {(32-LOCALBUS_ADDR){1'd0}},
                local_wradd,local_wrdat};

fifo_reg_cdc u_fifo_reg_cdc (
  .rst(rst),        // input wire rst
  .wr_clk(local_clk),  // input wire wr_clk
  .rd_clk(clk),  // input wire rd_clk
  .din(din),        // input wire [63 : 0] din
  .wr_en(local_wren&local_wrcs),    // input wire wr_en
  .rd_en(~empty),    // input wire rd_en
  .dout(dout),      // output wire [63 : 0] dout
  .full(full),      // output wire full
  .empty(empty),    // output wire empty
  .valid(valid)     // output wire valid
);

 

assign local_wren_o=valid;
assign local_wradd_o=dout[31+LOCALBUS_ADDR: 32];
assign local_wrdat_o=dout[31:0];

endmodule //cdc_2adc