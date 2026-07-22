`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/08/04 16:13:03
// Design Name: 
// Module Name: temp_moniter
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


module temp_moniter(
    input               clk_50m,
    input               rst_50m,

    output  reg [31:0]  temp_value,
    inout               ds18b20_dq
    );

    wire            temp_update_i;
    wire    [15:0]  temp_value_i;

    always @(posedge clk_50m) begin
        if(rst_50m) begin
            temp_value <= 32'd0;
        end
        else if(temp_update_i)begin
            temp_value <= temp_value_i;
        end
    end

ds18b20_dri ds18b20_dri_inat(
	.clk				(clk_50m 		)		,		//系统时钟，50M
	.rst_n				(!rst_50m 		)    	,       //低电平有效的复位信号	
	.dq					( ds18b20_dq	)    	,		//单总线（双向信号）
    .data       		(temp_value_i 	)    	,
    .UpDate_flag		(temp_update_i 	)
);
endmodule
