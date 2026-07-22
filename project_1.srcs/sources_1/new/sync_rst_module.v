`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/25 15:11:29
// Design Name: 
// Module Name: sync_rst_module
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

module sync_rst_module(
    input               locked           ,
    input               clk_300m         ,
    input               clk_50m          ,
    input               clk_100m         ,
    input               clk_200m         ,
    output  reg         rst_300m         ,    
    output  reg         rst_50m          ,      
    output  reg         rst_100m         ,    
    output  reg         rst_200m               
    );
//********************************************************************//
//-----------------INTERNAL VARIABLE DEFINITION------------------
//********************************************************************//    
    wire                reset           ;
    reg     [3:0]       rst300m_cnt	= 0 ;
    reg     [3:0]       rst50m_cnt	= 0 ;
    reg     [3:0]       rst100m_cnt	= 0 ;
    reg     [3:0]       rst200m_cnt	= 0 ;

//********************************************************************//
//----------------------------MAIN LOGIC----------------------------
//********************************************************************//
    (* DONT_TOUCH = "1" *) assign  reset   =   ~locked         ;

   always  @(posedge clk_300m) begin
       if(reset) begin
           rst_300m  <= 1'b1;
           rst300m_cnt <= 0;
       end
       else if(rst300m_cnt < 4'hf) begin
           rst_300m <= 1'b1;
           rst300m_cnt <= rst300m_cnt + 1;
       end
       else begin
           rst_300m <= 1'b0;
           rst300m_cnt <= rst300m_cnt;
       end
   end

    always  @(posedge clk_50m) begin
        if(reset) begin
            rst_50m  <= 1'b1;
            rst50m_cnt <= 0;
        end
        else if(rst50m_cnt < 4'hf) begin
            rst_50m <= 1'b1;
            rst50m_cnt <= rst50m_cnt + 1;
        end
        else begin
            rst_50m <= 1'b0;
            rst50m_cnt <= rst50m_cnt;
        end
    end

   always  @(posedge clk_100m) begin
       if(reset) begin
           rst_100m  <= 1'b1;
           rst100m_cnt <= 0;
       end
       else if(rst100m_cnt < 4'hf) begin
           rst_100m <= 1'b1;
           rst100m_cnt <= rst100m_cnt + 1;
       end
       else begin
           rst_100m <= 1'b0;
           rst100m_cnt <= rst100m_cnt;
       end
   end

    always  @(posedge clk_200m) begin
        if(reset) begin
            rst_200m  <= 1'b1;
            rst200m_cnt <= 0;
        end
        else if(rst200m_cnt < 4'hf) begin
            rst_200m <= 1'b1;
            rst200m_cnt <= rst200m_cnt + 1;
        end
        else begin
            rst_200m <= 1'b0;
            rst200m_cnt <= rst200m_cnt;
        end
    end

endmodule
