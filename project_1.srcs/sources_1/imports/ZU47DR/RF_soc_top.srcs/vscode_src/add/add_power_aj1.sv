`timescale 1ns/1ps


module add_power_aj1 (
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


mult_12 mult_121 (
  .CLK(clk),    // input wire CLK
  .A(delay_i1),        // input wire [15 : 0] A
  .B(amp_path),        // input wire [11 : 0] B
  
  .P(dout_i1)        // output wire [15 : 0] P
);
mult_12 mult_122 (
  .CLK(clk),    // input wire CLK
  .A(delay_q1),        // input wire [15 : 0] A
  .B(amp_path),        // input wire [11 : 0] B
  
  .P(dout_q1)        // output wire [15 : 0] P
);
mult_12 mult_123 (
  .CLK(clk),    // input wire CLK
  .A(delay_i2),        // input wire [15 : 0] A
  .B(amp_path),        // input wire [11 : 0] B
  
  .P(dout_i2)        // output wire [15 : 0] P
);
mult_12 mult_124 (
  .CLK(clk),    // input wire CLK
  .A(delay_q2),        // input wire [15 : 0] A
  .B(amp_path),        // input wire [11 : 0] B
  
  .P(dout_q2)        // output wire [15 : 0] P
);
    
endmodule