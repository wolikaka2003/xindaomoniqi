`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2025 03:42:28 PM
// Design Name: 
// Module Name: tb_jam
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


module tb_jam(

    );
reg clk=1;
reg rst=1;
always #5 clk=~clk;
initial begin
    #2000    
    rst=0;
    end
    
    
    
    Jam u_Jam(
.clk        (clk        ),
.rst        (rst        ),
.pect_sel   (1'b0   ),
.jam_sel    (5'd4   ),
.data_i1    ( 'd0    ),
.data_q1    ( 'd0    ),
.data_i2    ( 'd0    ),
.data_q2    ( 'd0    ),
.jam_data_i1( ),
.jam_data_q1( ),
.jam_data_i2( ),
.jam_data_q2( )





);
    
    
    
    
    
    
    
    
    
endmodule
