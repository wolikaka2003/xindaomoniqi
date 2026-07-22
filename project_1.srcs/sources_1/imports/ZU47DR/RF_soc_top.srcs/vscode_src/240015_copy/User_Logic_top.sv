`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/26 10:39:12
// Design Name: 
// Module Name: User_Logic_top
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


module User_Logic_top(
	input	wire			userclk						,
	input	wire			userrst						,

	input 	wire [63:0]		data_36path_in1				,
	input 	wire [63:0]		data_2path_in_2				,
	input 	wire [63:0]		data_2path_in_3				,
	input 	wire [63:0]		data_2path_in_4				,
	input 	wire [63:0]		data_2path_in_5				,
	input 	wire [63:0]		data_2path_in_6				,
	input 	wire [63:0]		data_2path_in_7				,
	input 	wire [63:0]		data_2path_in_8				,
	
	output	logic [255:0]	data_36path_out1			,
	output	wire [255:0]	data_2path_out_2			,
	output	wire [255:0]	data_2path_out_3			,
	output	wire [255:0]	data_2path_out_4			,
	output	wire [255:0]	data_2path_out_5			,
	output	wire [255:0]	data_2path_out_6			,
	output	wire [255:0]	data_2path_out_7			,
	output	wire [255:0]	data_2path_out_8			,
	
	//通道参数
	//噪声部分
	/*
	input  wire   [31:0]   noise_fr_word                ,         
	input  wire            noise_choose                 ,
	input  wire            noise_en                     ,
	input  wire    [1:0]   choose_bw                    ,
	input  wire    [11:0]  amp_freq_noise               ,
	input  wire            noise_en_ch1                 ,
	input  wire            noise_en_ch2                 ,
	input  wire            noise_en_ch3                 ,
	input  wire            noise_en_ch4                 ,
	input  wire            noise_en_ch5                 ,
	input  wire            noise_en_ch6                 ,
	input  wire            noise_en_ch7                 ,
	input  wire            noise_en_ch8                 ,
	
	//通道1部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_1_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_2_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_3_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_4_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_5_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_6_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_7_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_8_ch1	 [35:0]			,
	input	wire[31 :0]		fade_freq_9_ch1	 [35:0]			,
    input	wire[31 :0]		fade_freq_10_ch1 [35:0]			,
	input	wire[2  :0]		sel_fade_ch1	 [35:0]			,
	input	wire[11 :0]		amp_path_ch1	 [35:0]			,
	input	wire[15 :0]		los_k_param_ch1	 [35:0]			,
    input	wire            sel_fade_etc_ch1 [35:0]          ,
    input	wire            sel_fade_guss_ch1[35:0]         ,
	input	wire[31 :0]     fr_word_ch1						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch1					,//频偏部分的幅值控制字,通道的


	//通道2部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch2	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch2	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch2 [11:0]			,
	input	wire[2  :0]		sel_fade_ch2	 [11:0]			,
	input	wire[11 :0]		amp_path_ch2	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch2	 [11:0]			,
    input	wire            sel_fade_etc_ch2 [11:0]         ,
    input	wire            sel_fade_guss_ch2[11:0]         ,
	input	wire[31 :0]     fr_word_ch2						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch2					,//频偏部分的幅值控制字,通道的

	//通道3部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch3	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch3	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch3 [11:0]			,
	input	wire[2  :0]		sel_fade_ch3	 [11:0]			,
	input	wire[11 :0]		amp_path_ch3	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch3	 [11:0]			,
    input	wire            sel_fade_etc_ch3 [11:0]         ,
    input	wire            sel_fade_guss_ch3[11:0]         ,
	input	wire[31 :0]     fr_word_ch3						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch3					,//频偏部分的幅值控制字,通道的


	//通道4部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch4	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch4	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch4 [11:0]			,
	input	wire[2  :0]		sel_fade_ch4	 [11:0]			,
	input	wire[11 :0]		amp_path_ch4	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch4	 [11:0]			,
    input	wire            sel_fade_etc_ch4 [11:0]         ,
    input	wire            sel_fade_guss_ch4[11:0]         ,
	input	wire[31 :0]     fr_word_ch4						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch4					,//频偏部分的幅值控制字,通道的
	
	//通道5部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch5	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch5	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch5 [11:0]			,
	input	wire[2  :0]		sel_fade_ch5	 [11:0]			,
	input	wire[11 :0]		amp_path_ch5	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch5  [11:0]			,
    input	wire            sel_fade_etc_ch5 [11:0]         ,
    input	wire            sel_fade_guss_ch5[11:0]         ,
	input	wire[31 :0]     fr_word_ch5						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch5					,//频偏部分的幅值控制字,通道的
	
	//通道6部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch6	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch6	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch6 [11:0]			,
	input	wire[2  :0]		sel_fade_ch6	 [11:0]			,
	input	wire[11 :0]		amp_path_ch6	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch6	 [11:0]			,
    input	wire            sel_fade_etc_ch6 [11:0]         ,
    input	wire            sel_fade_guss_ch6[11:0]         ,
	input	wire[31 :0]     fr_word_ch6						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch6					,//频偏部分的幅值控制字,通道的
	
	//通道7部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch7	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch7	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch7 [11:0]			,
	input	wire[2  :0]		sel_fade_ch7	 [11:0]			,
	input	wire[11 :0]		amp_path_ch7	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch7	 [11:0]			,
    input	wire            sel_fade_etc_ch7 [11:0]         ,
    input	wire            sel_fade_guss_ch7[11:0]         ,
	input	wire[31 :0]     fr_word_ch7						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch7					,//频偏部分的幅值控制字,通道的
	
	
	//通道8部分
	//====================================================
	//输入参数
	input	wire[13 :0]		delay_param_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_1_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_2_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_3_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_4_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_5_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_6_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_7_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_8_ch8	 [11:0]			,
	input	wire[31 :0]		fade_freq_9_ch8	 [11:0]			,
    input	wire[31 :0]		fade_freq_10_ch8 [11:0]			,
	input	wire[2  :0]		sel_fade_ch8	 [11:0]			,
	input	wire[11 :0]		amp_path_ch8	 [11:0]			,
	input	wire[15 :0]		los_k_param_ch8	 [11:0]			,
    input	wire            sel_fade_etc_ch8 [11:0]         ,
    input	wire            sel_fade_guss_ch8[11:0]         ,
	input	wire[31 :0]     fr_word_ch8						,//频偏部分的频率控制字,通道的
	input	wire[15 :0]	   	amp_freq_ch8					,//频偏部分的幅值控制字,通道的
	//-----------------------------------------------



	*/
	(*DONT_TOUCH="yes"*)if_logic_port.i1 if_logic_port_1,
	general_ch.i1 wave1,
	output	wire					ila_port
);

// TDMA 路损专用
logic [11 :0]		amp_path_ch1_2	 [35:0]			; 
logic [11 :0]		amp_path_ch2_2	 [11:0]			; 
logic [11 :0]		amp_path_ch3_2	 [11:0]			; 
logic [11 :0]		amp_path_ch4_2	 [11:0]			; 
logic [11 :0]		amp_path_ch5_2	 [11:0]			; 
logic [11 :0]		amp_path_ch6_2	 [11:0]			; 
logic [11 :0]		amp_path_ch7_2	 [11:0]			; 
logic [11 :0]		amp_path_ch8_2	 [11:0]			; 

wire[15 :0]	   	amp_freq_ch1_2	=16'hFFFF				;//频偏部分的幅值控制字,通道的
wire[15 :0]	   	amp_freq_ch2_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch3_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch4_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch5_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch6_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch7_2	=16'hFFFF				;
wire[15 :0]	   	amp_freq_ch8_2	=16'hFFFF				;

// genvar w;
// generate 
// for(w=0; w<36; w=w+1)begin :c1
	always_comb begin  
		amp_path_ch1_2[0]=12'hFFF;
		amp_path_ch1_2[1]=12'hFFF;
		amp_path_ch1_2[2]=12'hFFF;
		amp_path_ch1_2[3]=12'hFFF;
		amp_path_ch1_2[4]=12'hFFF;
		amp_path_ch1_2[5]=12'hFFF;
		amp_path_ch1_2[6]=12'hFFF;
		amp_path_ch1_2[7]=12'hFFF;
		amp_path_ch1_2[8]=12'hFFF;
		amp_path_ch1_2[9]=12'hFFF;

		amp_path_ch1_2[10]=12'hFFF;
		amp_path_ch1_2[11]=12'hFFF;
		amp_path_ch1_2[12]=12'hFFF;
		amp_path_ch1_2[13]=12'hFFF;
		amp_path_ch1_2[14]=12'hFFF;
		amp_path_ch1_2[15]=12'hFFF;
		amp_path_ch1_2[16]=12'hFFF;
		amp_path_ch1_2[17]=12'hFFF;
		amp_path_ch1_2[18]=12'hFFF;
		amp_path_ch1_2[19]=12'hFFF;

		amp_path_ch1_2[20]=12'hFFF;
		amp_path_ch1_2[21]=12'hFFF;
		amp_path_ch1_2[22]=12'hFFF;
		amp_path_ch1_2[23]=12'hFFF;
		amp_path_ch1_2[24]=12'hFFF;
		amp_path_ch1_2[25]=12'hFFF;
		amp_path_ch1_2[26]=12'hFFF;
		amp_path_ch1_2[27]=12'hFFF;
		amp_path_ch1_2[28]=12'hFFF;
		amp_path_ch1_2[29]=12'hFFF;
		
		amp_path_ch1_2[30]=12'hFFF;
		amp_path_ch1_2[31]=12'hFFF;
		amp_path_ch1_2[32]=12'hFFF;
		amp_path_ch1_2[33]=12'hFFF;
		amp_path_ch1_2[34]=12'hFFF;
		amp_path_ch1_2[35]=12'hFFF;
	end
//end
//endgenerate
//genvar u;
//generate
//for(u=0; u<12; u=u+1)begin :c2
	always_comb begin  
		amp_path_ch2_2[0]=12'hFFF;
		amp_path_ch2_2[1]=12'hFFF;
		amp_path_ch2_2[2]=12'hFFF;
		amp_path_ch2_2[3]=12'hFFF;
		amp_path_ch2_2[4]=12'hFFF;
		amp_path_ch2_2[5]=12'hFFF;
		amp_path_ch2_2[6]=12'hFFF;
		amp_path_ch2_2[7]=12'hFFF;
		amp_path_ch2_2[8]=12'hFFF;
		amp_path_ch2_2[9]=12'hFFF;
		amp_path_ch2_2[10]=12'hFFF;
		amp_path_ch2_2[11]=12'hFFF;

		amp_path_ch3_2[0]=12'hFFF;
		amp_path_ch3_2[1]=12'hFFF;
		amp_path_ch3_2[2]=12'hFFF;
		amp_path_ch3_2[3]=12'hFFF;
		amp_path_ch3_2[4]=12'hFFF;
		amp_path_ch3_2[5]=12'hFFF;
		amp_path_ch3_2[6]=12'hFFF;
		amp_path_ch3_2[7]=12'hFFF;
		amp_path_ch3_2[8]=12'hFFF;
		amp_path_ch3_2[9]=12'hFFF;
		amp_path_ch3_2[10]=12'hFFF;
		amp_path_ch3_2[11]=12'hFFF;

		amp_path_ch4_2[0]=12'hFFF;
		amp_path_ch4_2[1]=12'hFFF;
		amp_path_ch4_2[2]=12'hFFF;
		amp_path_ch4_2[3]=12'hFFF;
		amp_path_ch4_2[4]=12'hFFF;
		amp_path_ch4_2[5]=12'hFFF;
		amp_path_ch4_2[6]=12'hFFF;
		amp_path_ch4_2[7]=12'hFFF;
		amp_path_ch4_2[8]=12'hFFF;
		amp_path_ch4_2[9]=12'hFFF;
		amp_path_ch4_2[10]=12'hFFF;
		amp_path_ch4_2[11]=12'hFFF;

		amp_path_ch5_2[0]=12'hFFF;
		amp_path_ch5_2[1]=12'hFFF;
		amp_path_ch5_2[2]=12'hFFF;
		amp_path_ch5_2[3]=12'hFFF;
		amp_path_ch5_2[4]=12'hFFF;
		amp_path_ch5_2[5]=12'hFFF;
		amp_path_ch5_2[6]=12'hFFF;
		amp_path_ch5_2[7]=12'hFFF;
		amp_path_ch5_2[8]=12'hFFF;
		amp_path_ch5_2[9]=12'hFFF;
		amp_path_ch5_2[10]=12'hFFF;
		amp_path_ch5_2[11]=12'hFFF;

		amp_path_ch6_2[0]=12'hFFF;
		amp_path_ch6_2[1]=12'hFFF;
		amp_path_ch6_2[2]=12'hFFF;
		amp_path_ch6_2[3]=12'hFFF;
		amp_path_ch6_2[4]=12'hFFF;
		amp_path_ch6_2[5]=12'hFFF;
		amp_path_ch6_2[6]=12'hFFF;
		amp_path_ch6_2[7]=12'hFFF;
		amp_path_ch6_2[8]=12'hFFF;
		amp_path_ch6_2[9]=12'hFFF;
		amp_path_ch6_2[10]=12'hFFF;
		amp_path_ch6_2[11]=12'hFFF;

		amp_path_ch7_2[0]=12'hFFF;
		amp_path_ch7_2[1]=12'hFFF;
		amp_path_ch7_2[2]=12'hFFF;
		amp_path_ch7_2[3]=12'hFFF;
		amp_path_ch7_2[4]=12'hFFF;
		amp_path_ch7_2[5]=12'hFFF;
		amp_path_ch7_2[6]=12'hFFF;
		amp_path_ch7_2[7]=12'hFFF;
		amp_path_ch7_2[8]=12'hFFF;
		amp_path_ch7_2[9]=12'hFFF;
		amp_path_ch7_2[10]=12'hFFF;
		amp_path_ch7_2[11]=12'hFFF;

		amp_path_ch8_2[0]=12'hFFF;
		amp_path_ch8_2[1]=12'hFFF;
		amp_path_ch8_2[2]=12'hFFF;
		amp_path_ch8_2[3]=12'hFFF;
		amp_path_ch8_2[4]=12'hFFF;
		amp_path_ch8_2[5]=12'hFFF;
		amp_path_ch8_2[6]=12'hFFF;
		amp_path_ch8_2[7]=12'hFFF;
		amp_path_ch8_2[8]=12'hFFF;
		amp_path_ch8_2[9]=12'hFFF;
		amp_path_ch8_2[10]=12'hFFF;
		amp_path_ch8_2[11]=12'hFFF;



		// amp_path_ch3_2[u]=12'hFFF;
		// amp_path_ch4_2[u]=12'hFFF;
		// amp_path_ch5_2[u]=12'hFFF;
		// amp_path_ch6_2[u]=12'hFFF;
		// amp_path_ch7_2[u]=12'hFFF;
		// amp_path_ch8_2[u]=12'hFFF;
	end
//end
//endgenerate
vio_ch_general_para0 vio_ch_general_para0 (
  .clk(userclk),              // input wire clk
  .probe_in0( 
{	wave1.delay_param_ch[0] ,
	wave1.fade_freq_1_ch[0] ,
	wave1.fade_freq_2_ch[0] ,
	wave1.fade_freq_3_ch[0] ,
	wave1.fade_freq_4_ch[0] ,
	wave1.fade_freq_5_ch[0] ,
	wave1.fade_freq_6_ch[0] ,
	wave1.fade_freq_7_ch[0]  }

  )  // input wire [237 : 0] probe_in0
);
vio_ch_general_para1 vio_ch_general_para1 (
  .clk(userclk),              // input wire clk
  .probe_in0( 

	{	wave1.fade_freq_8_ch[0] 	,
		wave1.fade_freq_9_ch[0] 	,
		wave1.fade_freq_10_ch[0] 	,
		wave1.sel_fade_ch[0]	 	,
		amp_path_ch1_2[0]	 		,
		wave1.los_k_param_ch[0]	,
		wave1.sel_fade_etc_ch[0] 	,
		wave1.sel_fade_guss_ch[0] 	,
		wave1.fr_word_ch		,
		amp_freq_ch1_2		}



  )  // input wire [176 : 0] probe_in0
);




vio_spe_para vio_spe_para (
  .clk(userclk),              // input wire clk
  .probe_in0( 

	{if_logic_port_1.noise_fr_word  ,
	if_logic_port_1.noise_choose   ,
	if_logic_port_1.noise_en       ,
	if_logic_port_1.choose_bw      ,
	if_logic_port_1.amp_freq_noise ,
	if_logic_port_1.noise_en_ch1   ,
	if_logic_port_1.noise_en_ch2   ,
	if_logic_port_1.noise_en_ch3   ,
	if_logic_port_1.noise_en_ch4   ,
	if_logic_port_1.noise_en_ch5   ,
	if_logic_port_1.noise_en_ch6   ,
	if_logic_port_1.noise_en_ch7   ,
	if_logic_port_1.noise_en_ch8    }



  )  // input wire [55 : 0] probe_in0
);

//在此进行dds和实际信号输出 选择
wire input_sel;
wire output_sel;
wire [3 : 0] i_userdata_sel1;
wire [3 : 0] o_userdata_sel1;
wire [31 : 0] fr;
vio_io_datasel vio_io_datasel (
  .clk(userclk),                // input wire clk
  .probe_out0(input_sel),  // output wire [0 : 0] probe_out0
  .probe_out1(output_sel),  // output wire [0 : 0] probe_out1
  .probe_out2(i_userdata_sel1) , // output wire [3 : 0] probe_out2
  .probe_out3(o_userdata_sel1)  ,
  .probe_out4(fr)
);

wire [15 : 0] DDS_I0;
wire [15 : 0] DDS_I1;
wire [15 : 0] DDS_Q0;
wire [15 : 0] DDS_Q1;
dds_2chl_0 dds_2chl_0 (
  .fr(fr),      // input wire [31 : 0] fr
  .rst(userrst),    // input wire [0 : 0] rst
  .clk(userclk),    // input wire clk
  .cos0(DDS_I0),  // output wire [15 : 0] cos0
  .cos1(DDS_I1),  // output wire [15 : 0] cos1
  .sin0(DDS_Q0),  // output wire [15 : 0] sin0
  .sin1(DDS_Q1)   // output wire [15 : 0] sin1
);
logic [63:0]odata_0_process;
logic[63:0]data_1C,data_2C,data_3C,data_4C;
logic[63:0]data_5C,data_6C,data_7C,data_8C;
logic [63:0]data_vu1,data_vu2;
always @(posedge userclk) begin
	if(userrst)
		data_36path_out1<=0;
	else begin
		 data_36path_out1[63:0]<=output_sel ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
		 						:odata_0_process ;
	end
		
end
always @(posedge userclk) begin
		case(o_userdata_sel1)//选择DA1输出对应的信号
			'd1:odata_0_process<=data_1C;
			'd2:odata_0_process<=data_2C;
			'd3:odata_0_process<=data_3C;
			'd4:odata_0_process<=data_4C;
			'd5:odata_0_process<=data_5C;
			'd6:odata_0_process<=data_6C;
			'd7:odata_0_process<=data_7C;
			'd8:odata_0_process<=data_8C;
			'd9:odata_0_process<=data_vu1;
			'd10:odata_0_process<=data_vu2;
			default:odata_0_process<=0;
		endcase
end


//******************************************************************
//信道处理部分
//------------------------------------------------------------------
wire	[127:0]						data_36path_out1_i		;
wire	[127:0]						data_36path_out1_q		;
//assign data_36path_out1 = {data_36path_out1_i,data_36path_out1_q};
channel_sim_36path channel_sim_36path_inst(//36条径的
	.userclk					(userclk						),//用户时钟，300M
	.userrst					(userrst						),
	.din_i1						(data_36path_in1[63:48]			),//第一个I路输入
	.din_q1						(data_36path_in1[47:32]			),//第一个Q路输入
	.din_i2						(data_36path_in1[31:16]			),//第二个I路输入
	.din_q2						(data_36path_in1[15:0 ]			),//第二个Q路输入
	.data_out_i					(data_36path_out1_i			    ),
	.data_out_q					(data_36path_out1_q				),
	//==================================================================================================
	.noise_en			        (if_logic_port_1.noise_en                    ),
	.noise_data_i1			    ( noise_data_i1				),
	.noise_data_q1 			    (  noise_data_q1				),
	.noise_data_i2			    ( noise_data_i2					),
	.noise_data_q2 			    ( noise_data_q2					),	
	//====================================================
	//输入参数
	.delay_param				(wave1.delay_param_ch 	 			),
	.fade_freq_1				(wave1.fade_freq_1_ch 	 			),
	.fade_freq_2				(wave1.fade_freq_2_ch 	 			),
	.fade_freq_3				(wave1.fade_freq_3_ch 	 			),
	.fade_freq_4				(wave1.fade_freq_4_ch 	 			),
	.fade_freq_5				(wave1.fade_freq_5_ch 	 			),
	.fade_freq_6				(wave1.fade_freq_6_ch 	 			),
	.fade_freq_7				(wave1.fade_freq_7_ch 	 			),
	.fade_freq_8				(wave1.fade_freq_8_ch 	 			),
	.fade_freq_9				(wave1.fade_freq_9_ch 	 			),
    .fade_freq_10				(wave1.fade_freq_10_ch 	 			),
	.sel_fade					(wave1.sel_fade_ch	 	 			),
	.amp_path					( wave1.amp_path_ch 	 	 			),//amp_path_ch1_2
	.los_k_param				(wave1.los_k_param_ch	 			),
    .sel_fade_etc				(wave1.sel_fade_etc_ch 	 			),
    .sel_fade_guss				(wave1.sel_fade_guss_ch 	 			),
	.fr_word					(wave1.fr_word_ch		 			),//频偏部分的频率控制字,通道的
	.amp_freq					( wave1.amp_freq_ch		 			),//频偏部分的幅值控制字,通道的 amp_freq_ch1_2
	.ila_port					()
);
//------------------------------------------------------------------
//---------------------------------------------------------------------------------------------
/////////////////////////////////////////////////////////////////
//通道2

/*
wire	[127:0]						data_2path_out_2_i		;
wire	[127:0]						data_2path_out_2_q		;
assign	data_2path_out_2 = {data_2path_out_2_i,data_2path_out_2_q};
channel_sim_2ptah channel_sim_2ptah_inst_ch2(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_2[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_2[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_2[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_2[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_2_i				),
	.data_out_q						(data_2path_out_2_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch2                   ),
	.noise_data_i1			        (noise_data_i1 					),
	.noise_data_q1 			        (noise_data_q1 					),
	.noise_data_i2			        (noise_data_i2 					),
	.noise_data_q2 			        (noise_data_q2 					),	
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch2	 			),
	.fade_freq_1					(fade_freq_1_ch2	 			),
	.fade_freq_2					(fade_freq_2_ch2	 			),
	.fade_freq_3					(fade_freq_3_ch2	 			),
	.fade_freq_4					(fade_freq_4_ch2	 			),
	.fade_freq_5					(fade_freq_5_ch2	 			),
	.fade_freq_6					(fade_freq_6_ch2	 			),
	.fade_freq_7					(fade_freq_7_ch2	 			),
	.fade_freq_8					(fade_freq_8_ch2	 			),
	.fade_freq_9					(fade_freq_9_ch2	 			),
    .fade_freq_10					(fade_freq_10_ch2 	 			),
	.sel_fade						(sel_fade_ch2	 	 			),
	.amp_path						(amp_path_ch2_2	 	 			),
	.los_k_param					(los_k_param_ch2	 			),
    .sel_fade_etc					(sel_fade_etc_ch2 	 			),
    .sel_fade_guss					(sel_fade_guss_ch2 	 			),
	.fr_word						(fr_word_ch2		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch2_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);
/////////////////////////////////////////////////////////////////
//通道3
wire	[127:0]						data_2path_out_3_i		;
wire	[127:0]						data_2path_out_3_q		;
assign	data_2path_out_3 = {data_2path_out_3_i,data_2path_out_3_q};
channel_sim_2ptah channel_sim_2ptah_inst_ch3(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_3[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_3[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_3[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_3[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_3_i				),
	.data_out_q						(data_2path_out_3_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch3                   ),
	.noise_data_i1			        (noise_data_i1 					),
	.noise_data_q1 			        (noise_data_q1 					),
	.noise_data_i2			        (noise_data_i2 					),
	.noise_data_q2 			        (noise_data_q2 					),	
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch3	 			),
	.fade_freq_1					(fade_freq_1_ch3	 			),
	.fade_freq_2					(fade_freq_2_ch3	 			),
	.fade_freq_3					(fade_freq_3_ch3	 			),
	.fade_freq_4					(fade_freq_4_ch3	 			),
	.fade_freq_5					(fade_freq_5_ch3	 			),
	.fade_freq_6					(fade_freq_6_ch3	 			),
	.fade_freq_7					(fade_freq_7_ch3	 			),
	.fade_freq_8					(fade_freq_8_ch3	 			),
	.fade_freq_9					(fade_freq_9_ch3	 			),
    .fade_freq_10					(fade_freq_10_ch3 	 			),
	.sel_fade						(sel_fade_ch3	 	 			),
	.amp_path						(amp_path_ch3_2	 	 			),
	.los_k_param					(los_k_param_ch3	 			),
    .sel_fade_etc					(sel_fade_etc_ch3 	 			),
    .sel_fade_guss					(sel_fade_guss_ch3 	 			),
	.fr_word						(fr_word_ch3		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch3_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);

/////////////////////////////////////////////////////////////////
//通道4
wire	[127:0]						data_2path_out_4_i		;
wire	[127:0]						data_2path_out_4_q		;
assign	data_2path_out_4 = {data_2path_out_4_i,data_2path_out_4_q};
channel_sim_2ptah channel_sim_2ptah_inst_ch4(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_4[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_4[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_4[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_4[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_4_i				),
	.data_out_q						(data_2path_out_4_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch4                   ),
	.noise_data_i1			        (noise_data_i1 					),
	.noise_data_q1 			        (noise_data_q1 					),
	.noise_data_i2			        (noise_data_i2 					),
	.noise_data_q2 			        (noise_data_q2 					),	
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch4	 			),
	.fade_freq_1					(fade_freq_1_ch4	 			),
	.fade_freq_2					(fade_freq_2_ch4	 			),
	.fade_freq_3					(fade_freq_3_ch4	 			),
	.fade_freq_4					(fade_freq_4_ch4	 			),
	.fade_freq_5					(fade_freq_5_ch4	 			),
	.fade_freq_6					(fade_freq_6_ch4	 			),
	.fade_freq_7					(fade_freq_7_ch4	 			),
	.fade_freq_8					(fade_freq_8_ch4	 			),
	.fade_freq_9					(fade_freq_9_ch4	 			),
    .fade_freq_10					(fade_freq_10_ch4 	 			),
	.sel_fade						(sel_fade_ch4	 	 			),
	.amp_path						(amp_path_ch4_2	 	 			),
	.los_k_param					(los_k_param_ch4	 			),
    .sel_fade_etc					(sel_fade_etc_ch4 	 			),
    .sel_fade_guss					(sel_fade_guss_ch4 	 			),
	.fr_word						(fr_word_ch4		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch4_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);
/////////////////////////////////////////////////////////////////
//通道5
wire	[127:0]						data_2path_out_5_i		;
wire	[127:0]						data_2path_out_5_q		;
assign	data_2path_out_5 = {data_2path_out_5_i,data_2path_out_5_q};
channel_sim_1path channel_sim_1path_inst_ch5(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_5[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_5[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_5[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_5[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_5_i				),
	.data_out_q						(data_2path_out_5_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch5                   ),
	.noise_data_i1			        (noise_data_i1 					),
	.noise_data_q1 			        (noise_data_q1 					),
	.noise_data_i2			        (noise_data_i2 					),
	.noise_data_q2 			        (noise_data_q2 					),	
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch5	 			),
	.fade_freq_1					(fade_freq_1_ch5	 			),
	.fade_freq_2					(fade_freq_2_ch5	 			),
	.fade_freq_3					(fade_freq_3_ch5	 			),
	.fade_freq_4					(fade_freq_4_ch5	 			),
	.fade_freq_5					(fade_freq_5_ch5	 			),
	.fade_freq_6					(fade_freq_6_ch5	 			),
	.fade_freq_7					(fade_freq_7_ch5	 			),
	.fade_freq_8					(fade_freq_8_ch5	 			),
	.fade_freq_9					(fade_freq_9_ch5	 			),
    .fade_freq_10					(fade_freq_10_ch5 	 			),
	.sel_fade						(sel_fade_ch5	 	 			),
	.amp_path						(amp_path_ch5_2	 	 			),
	.los_k_param					(los_k_param_ch5	 			),
    .sel_fade_etc					(sel_fade_etc_ch5 	 			),
    .sel_fade_guss					(sel_fade_guss_ch5 	 			),
	.fr_word						(fr_word_ch5		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch5_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);
///////////////////////////////////////////////////////////////////
////通道6
wire	[127:0]						data_2path_out_6_i		;
wire	[127:0]						data_2path_out_6_q		;
assign	data_2path_out_6 = {data_2path_out_6_i,data_2path_out_6_q};

channel_sim_nopath channel_sim_nopath_inst_ch6(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_6[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_6[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_6[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_6[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_6_i				),
	.data_out_q						(data_2path_out_6_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch6                   ),
	.noise_data_i1			        (noise_data_i1 					),
	.noise_data_q1 			        (noise_data_q1 					),
	.noise_data_i2			        (noise_data_i2 					),
	.noise_data_q2 			        (noise_data_q2 					),	
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch6	 			),
	.fade_freq_1					(fade_freq_1_ch6	 			),
	.fade_freq_2					(fade_freq_2_ch6	 			),
	.fade_freq_3					(fade_freq_3_ch6	 			),
	.fade_freq_4					(fade_freq_4_ch6	 			),
	.fade_freq_5					(fade_freq_5_ch6	 			),
	.fade_freq_6					(fade_freq_6_ch6	 			),
	.fade_freq_7					(fade_freq_7_ch6	 			),
	.fade_freq_8					(fade_freq_8_ch6	 			),
	.fade_freq_9					(fade_freq_9_ch6	 			),
    .fade_freq_10					(fade_freq_10_ch6 	 			),
	.sel_fade						(sel_fade_ch6	 	 			),
	.amp_path						(amp_path_ch6_2	 	 			),
	.los_k_param					(los_k_param_ch6	 			),
    .sel_fade_etc					(sel_fade_etc_ch6 	 			),
    .sel_fade_guss					(sel_fade_guss_ch6 	 			),
	.fr_word						(fr_word_ch6		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch6_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);


///////////////////////////////////////////////////////////////////
//通道7
wire	[127:0]						data_2path_out_7_i		;
wire	[127:0]						data_2path_out_7_q		;
assign	data_2path_out_7 = {data_2path_out_7_i,data_2path_out_7_q};
channel_sim_nopath channel_sim_nopath_inst_ch7(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_7[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_7[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_7[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_7[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_7_i				),
	.data_out_q						(data_2path_out_7_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch7                   ),
	.noise_data_i1					(noise_data_i1 					),
	.noise_data_q1 					(noise_data_q1 					),
	.noise_data_i2					(noise_data_i2 					),
	.noise_data_q2 					(noise_data_q2 					),
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch7	 			),
	.fade_freq_1					(fade_freq_1_ch7	 			),
	.fade_freq_2					(fade_freq_2_ch7	 			),
	.fade_freq_3					(fade_freq_3_ch7	 			),
	.fade_freq_4					(fade_freq_4_ch7	 			),
	.fade_freq_5					(fade_freq_5_ch7	 			),
	.fade_freq_6					(fade_freq_6_ch7	 			),
	.fade_freq_7					(fade_freq_7_ch7	 			),
	.fade_freq_8					(fade_freq_8_ch7	 			),
	.fade_freq_9					(fade_freq_9_ch7	 			),
    .fade_freq_10					(fade_freq_10_ch7 	 			),
	.sel_fade						(sel_fade_ch7   	 			),
	.amp_path						(amp_path_ch7_2	 	 			),
	.los_k_param					(los_k_param_ch7	 			),
    .sel_fade_etc					(sel_fade_etc_ch7 	 			),
    .sel_fade_guss					(sel_fade_guss_ch7 	 			),
	.fr_word						(fr_word_ch7		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch7_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);
/////////////////////////////////////////////////////////////////
//通道8
wire	[127:0]						data_2path_out_8_i		;
wire	[127:0]						data_2path_out_8_q		;
assign	data_2path_out_8 = {data_2path_out_8_i,data_2path_out_8_q};
channel_sim_nopath channel_sim_nopath_inst_ch8(
	.userclk				        (userclk						),//用户时钟，300M
	.userrst				        (userrst						),
	
	.din_i1				       		(data_2path_in_8[63:48]			),//第一个I路输入
	.din_q1				       		(data_2path_in_8[47:32]			),//第一个Q路输入
	.din_i2				       		(data_2path_in_8[31:16]			),//第二个I路输入
	.din_q2				       		(data_2path_in_8[15:0 ]			),//第二个Q路输入
	.data_out_i						(data_2path_out_8_i				),
	.data_out_q						(data_2path_out_8_q				),
	////////////////////////////////////////////////////////////
	.noise_en			        	(noise_en_ch8                   ),
	.noise_data_i1					(noise_data_i1 					),
	.noise_data_q1 					(noise_data_q1 					),
	.noise_data_i2					(noise_data_i2 					),
	.noise_data_q2 					(noise_data_q2 					),
	//====================================================
	//输入参数
	.delay_param					(delay_param_ch8	 			),
	.fade_freq_1					(fade_freq_1_ch8	 			),
	.fade_freq_2					(fade_freq_2_ch8	 			),
	.fade_freq_3					(fade_freq_3_ch8	 			),
	.fade_freq_4					(fade_freq_4_ch8	 			),
	.fade_freq_5					(fade_freq_5_ch8	 			),
	.fade_freq_6					(fade_freq_6_ch8	 			),
	.fade_freq_7					(fade_freq_7_ch8	 			),
	.fade_freq_8					(fade_freq_8_ch8	 			),
	.fade_freq_9					(fade_freq_9_ch8	 			),
    .fade_freq_10					(fade_freq_10_ch8 	 			),
	.sel_fade						(sel_fade_ch8   	 			),
	.amp_path						(amp_path_ch8_2	 	 			),
	.los_k_param					(los_k_param_ch8	 			),
    .sel_fade_etc					(sel_fade_etc_ch8 	 			),
    .sel_fade_guss					(sel_fade_guss_ch8 	 			),
	.fr_word						(fr_word_ch8		 			),//频偏部分的频率控制字,通道的
	.amp_freq						(amp_freq_ch8_2		 			),//频偏部分的幅值控制字,通道的
	.ila_port						()
);
*/
//---------------------------------------------------------------------------------------------
wire    [15:0]          noise_data_i1        ;
wire    [15:0]          noise_data_q1        ;
wire    [15:0]          noise_data_i2        ;
wire    [15:0]          noise_data_q2        ;
/*
noise_gen_source noise_gen_source_isnt(
	.userclk			 (userclk       ),
	.userrst			 (userrst       ),
	.fr_word			 (if_logic_port_1.noise_fr_word ),
	.noise_choose	     (if_logic_port_1.noise_choose  ),
	.noise_en		     (if_logic_port_1.noise_en      ),
	.choose_bw           (if_logic_port_1.choose_bw     ),
	.amp_freq            (if_logic_port_1.amp_freq_noise),
	.noise_dout_i1	     (noise_data_i1 ),
	.noise_dout_q1	     (noise_data_q1 ),
	.noise_dout_i2	     (noise_data_i2 ),
	.noise_dout_q2	     (noise_data_q2 )
);

//******************************************************************
ila_ch1 ila_noise (
	.clk(userclk), // input wire clk


	.probe0({
        noise_data_i1,
        noise_data_q1,
        noise_data_i2,
        noise_data_q2 
        
        }
    

    ) // input wire [63:0] probe0
);
*/
endmodule