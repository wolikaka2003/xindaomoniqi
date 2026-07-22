`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2025 10:29:37 AM
// Design Name: 
// Module Name: tb_uram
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


module tb_uram(

    );
    
    reg clk=1;
    reg rst=1;
    
    always #5 clk=~clk;
    initial begin
    
        #2000  rst=0;
        
        end
    reg [15:0]addr_wr;
    
    always @(posedge clk)begin
        if(rst)
            addr_wr<=0;
        else if(addr_wr==4095)
            addr_wr<=0;
        else 
            addr_wr<=addr_wr+1;
    end
    
    
    wire [15:0]ram_out1;
        wire [15:0]ram_out2;
            wire [15:0]ram_out3;
                wire [15:0]ram_out4;
    
design_uram_wrapper u_design_uram_wrapper(
    .BRAM_PORTA_0_addr   (addr_wr[11:0]),
    .BRAM_PORTA_0_clk    (clk), 
    .BRAM_PORTA_0_din    ({4{addr_wr}}), 
    .BRAM_PORTA_0_en     (~rst),  
    .BRAM_PORTA_0_we     (1'b1),  
    .bp2_addr            (addr_wr[11:0]),         
    .bp2_clk             (clk),          
    .bp2_dout            ({ram_out1,ram_out2,ram_out3,ram_out4}),         
    .bp2_en              (~rst)   
     );   
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
endmodule
