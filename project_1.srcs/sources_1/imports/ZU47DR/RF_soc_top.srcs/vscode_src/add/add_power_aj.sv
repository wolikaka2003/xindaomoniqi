`timescale 1ns/1ps


module add_power_aj (
    input  wire                         clk                        ,
    input                               rst                        ,
    input              [  11:0]         amp_path                   ,
    input              [  15:0]         delay_i1                   ,
    input              [  15:0]         delay_q1                   ,
    input              [  15:0]         delay_i2                   ,
    input              [  15:0]         delay_q2                   ,
    output             [  15:0]         dout_i1                    ,
    output             [  15:0]         dout_i2                    ,
    output             [  15:0]         dout_q1                    ,
    output             [  15:0]         dout_q2                     
);


amp_2ch_v01 amp_2ch_v01_inst (
  .a0           (amp_path       ),// input wire [11 : 0] a0
  .din_i0       (delay_i1   ),// input wire [15 : 0] din_i0
  .din_q0       (delay_q1   ),// input wire [15 : 0] din_q0
  .clk          (clk        ),// input wire clk
  .dout_i0      (dout_i1        ),// output wire [15 : 0] dout_i0
  .dout_q0      (dout_q1        ) // output wire [15 : 0] dout_q0
);
amp_2ch_v01 amp_2ch_v01_inst_2 (
  .a0           (amp_path       ),// input wire [11 : 0] a0
  .din_i0       (delay_i2   ),// input wire [15 : 0] din_i0
  .din_q0       (delay_q2   ),// input wire [15 : 0] din_q0
  .clk          (clk        ),// input wire clk
  .dout_i0      (dout_i2        ),// output wire [15 : 0] dout_i0
  .dout_q0      (dout_q2        ) // output wire [15 : 0] dout_q0
);



    
endmodule