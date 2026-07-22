`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/13 11:53:25
// Design Name: 
// Module Name: top_round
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


module top_round(
input clk,
input rst
    );
    
    wire [31 : 0] fr=3276800;
    dds_8chl_tt dds_8chl_tt (
  .fr(fr),      // input wire [31 : 0] fr
  .rst(rst),    // input wire [0 : 0] rst
  .clk(clk),    // input wire clk
  .cos0(cos0),  // output wire [13 : 0] cos0
  .cos1(cos1),  // output wire [13 : 0] cos1
  .sin0(sin0),  // output wire [13 : 0] sin0
  .sin1(sin1)   // output wire [13 : 0] sin1
);
    
    wire [13 : 0] cos0 ;   
wire [13 : 0] cos1   ; 
wire [13 : 0] sin0   ; 
wire [13 : 0] sin1    ;
    
    
    
    
    
    
    
endmodule
