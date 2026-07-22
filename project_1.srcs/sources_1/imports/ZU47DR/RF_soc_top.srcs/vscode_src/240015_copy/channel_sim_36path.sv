`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/26 15:29:52
// Design Name: 
// Module Name: channel_sim_36path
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


module channel_sim_36path(
	input	wire		    userclk				,//用户时钟，300M
	input	wire		    userrst				,
	
	input	wire [15:0]	    din_i1				,//第一个I路输入
	input	wire [15:0]	    din_q1				,//第一个Q路输入
	input	wire [15:0]	    din_i2				,//第二个I路输入
	input	wire [15:0]	    din_q2				,//第二个Q路输入
	
	output	wire [127:0]	data_out_i			,
	output	wire [127:0]	data_out_q			,
	//====================================================
	//输入参数
	input	logic [13 :0]		delay_param	[35:0]			,
	input	logic [31 :0]		fade_freq_1	[35:0]			,
	input	logic [31 :0]		fade_freq_2	[35:0]			,
	input	logic [31 :0]		fade_freq_3	[35:0]			,
	input	logic [31 :0]		fade_freq_4	[35:0]			,
	input	logic [31 :0]		fade_freq_5	[35:0]			,
	input	logic [31 :0]		fade_freq_6	[35:0]			,
	input	logic [31 :0]		fade_freq_7	[35:0]			,
	input	logic [31 :0]		fade_freq_8	[35:0]			,
	input	logic [31 :0]		fade_freq_9	[35:0]			,
    input	logic [31 :0]		fade_freq_10[35:0]			,
	input	logic [2  :0]		sel_fade	[35:0]			,
	input	logic [11 :0]		amp_path	[35:0]			,
	input	logic [15 :0]		los_k_param	[35:0]			,
    input	logic             sel_fade_etc[35:0]          ,
    input	logic             sel_fade_guss[35:0]         ,

	input	wire[31 :0]     fr_word						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq					,//频偏部分的幅值控制字,通道的
	/////////////////////////////////
	/////////////////////////////////
	input	wire		   noise_en		               ,
	input  wire  [15:0]	   noise_data_i1   	           ,
	input  wire  [15:0]	   noise_data_q1               ,
	input  wire  [15:0]	   noise_data_i2   	           ,
	input  wire  [15:0]	   noise_data_q2               ,
	
	output	wire		    ila_port
);
//=========================================================

//=================================================================
reg [15:0]din_i1_reg        ;//i1为并行度最高位，i2为并行度最低位，q也是如此
reg [15:0]din_q1_reg        ;
reg [15:0]din_i2_reg        ;
reg [15:0]din_q2_reg        ;
always @ (posedge userclk) begin
    din_i1_reg        <= {din_i1[13:0],2'b0};
    din_q1_reg        <= {din_q1[13:0],2'b0};
    din_i2_reg        <= {din_i2[13:0],2'b0};
    din_q2_reg        <= {din_q2[13:0],2'b0};
end
channel_process_36path channel_process_36path_isnt(//信道处理部分
	.userclk				(userclk						)   ,//用户时钟，300M
	.userrst				(userrst						)   ,
	
	.din_i1					(din_i1_reg						)   ,//第一个I路输入
	.din_q1					(din_q1_reg						)   ,//第一个Q路输入
	.din_i2					(din_i2_reg						)   ,//第二个I路输入
	.din_q2					(din_q2_reg						)   ,//第二个Q路输入
	 //参数输入口
    .los_k_param            (los_k_param                	)   ,
    .delay_param   			(delay_param					)   ,//小时延的延迟参数 //[13:0]
    .sel_fade     			(sel_fade  	    				)   ,//选择是否衰落 //[2:0]
    .sel_fade_etc           (sel_fade_etc               	)   ,//选择配置莱斯还是瑞丽
    .sel_fade_guss          (sel_fade_guss              	)   ,//选择高斯还是瑞丽和莱斯
    .amp_path     			(amp_path   					)   ,//过完高斯和Jake后的信号幅度值调整参数 //[11:0]
    .fade_freq_1   			(fade_freq_1					)   ,//信道谱的频率参数 //[31:0]
    .fade_freq_2   			(fade_freq_2					)   ,//信道谱的频率参数 //[31:0]
    .fade_freq_3   			(fade_freq_3					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_4   			(fade_freq_4					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_5   			(fade_freq_5					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_6   			(fade_freq_6					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_7   			(fade_freq_7					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_8   			(fade_freq_8					)   ,//信道谱的频率参数 //【31:0】
    .fade_freq_9            (fade_freq_9                	)   ,
    .fade_freq_10           (fade_freq_10               	)   ,
	.fr_word	  			(fr_word						)   ,//频偏部分的频率控制字 //[31:0]
	.amp_freq	  			(amp_freq						)	,//频偏部分的幅度控制字 //[15:0]
	.data_out_i			  	(data_out_i						),
	.data_out_q			  	(data_out_q						),
	.noise_en			    (noise_en                       ),
	.noise_data_i1			(noise_data_i1 					),
	.noise_data_q1 			(noise_data_q1 					),
	.noise_data_i2			(noise_data_i2 					),
	.noise_data_q2 			(noise_data_q2 					),	
	.ila_port	  			(								)
);
endmodule
