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
// 1-大时延（可bypass）
// 2-多径
// 3-小尺度模型
// 4-多普勒
// 5-伪码多普勒
// 6-最后加噪声




module User_Logic_Top_3(
	input	wire			userclk						,
	input	wire			userrst						,

input wire [31:0]dds_fr,
	input 	wire [63:0]		data_36path_in1				,
	input 	wire [63:0]		data_2path_in_2				,
	input 	wire [63:0]		data_2path_in_3				,
	input 	wire [63:0]		data_2path_in_4				,
	input 	wire [63:0]		data_2path_in_5				,
	input 	wire [63:0]		data_2path_in_6				,
	input 	wire [63:0]		data_2path_in_7				,
	input 	wire [63:0]		data_2path_in_8				,
	
	output	logic [255:0]	data_36path_out1			,
	output	logic [255:0]	data_2path_out_2			,
	output	logic [255:0]	data_2path_out_3			,
	output	logic [255:0]	data_2path_out_4			,
	output	logic [255:0]	data_2path_out_5			,
	output	logic [255:0]	data_2path_out_6			,
	output	logic [255:0]	data_2path_out_7			,
	output	logic [255:0]	data_2path_out_8			,
	
	
	 
	 

    Multipath_para.i1 Multipath_para1 ,
    C_para.i1 C_para1,
	   naka_param.i1 naka_p[7:0],
	output	wire					ila_port,//没用
//	output logic [3:0]i_userdata_sel2[7:0] ,
	input logic [3:0]vio_ADDA_SEL,
	multipath_select.i1 multipath_select_0,

	input wire [19 : 0]code_delay   ,
    input wire [31 : 0]code_simtime ,
    input wire [0 : 0] code_en      ,
    input wire [0 : 0] code_polar    ,
	input wire [3 : 0] o_userdata_sel1[7:0] );
 logic [63:0]C_odata[7:0];
 logic clk,rst;
 assign clk=userclk;
 assign rst=userrst;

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

/*
vio_ch_general_para0 vio_ch_general_para0 (
  .clk(userclk),              // input wire clk
  .probe_in0( 
{	Multipath_para1.delay_param_ch[0] ,
	Multipath_para1.fade_freq_1_ch[0] ,
	Multipath_para1.fade_freq_2_ch[0] ,
	Multipath_para1.fade_freq_3_ch[0] ,
	Multipath_para1.fade_freq_4_ch[0] ,
	Multipath_para1.fade_freq_5_ch[0] ,
	Multipath_para1.fade_freq_6_ch[0] ,
	Multipath_para1.fade_freq_7_ch[0]  }

  )  // input wire [237 : 0] probe_in0
);
vio_ch_general_para1 vio_ch_general_para1 (
  .clk(userclk),              // input wire clk
  .probe_in0( 

	{	Multipath_para1.fade_freq_8_ch[0] 	,
		Multipath_para1.fade_freq_9_ch[0] 	,
		Multipath_para1.fade_freq_10_ch[0] 	,
		Multipath_para1.sel_fade_ch[0]	 	,
		amp_path_ch1_2[0]	 		,
		Multipath_para1.los_k_param_ch[0]	,
		Multipath_para1.sel_fade_etc_ch[0] 	,
		Multipath_para1.sel_fade_guss_ch[0] 	,
		C_para1.fr_word_ch[0]		,
		amp_freq_ch1_2		}



  )  // input wire [176 : 0] probe_in0
);

*/


vio_spe_para vio_spe_para (
  .clk(userclk),              // input wire clk
  .probe_in0( 

	{C_para1.noise_fr_word  ,
	C_para1.noise_choose   ,
	C_para1.noise_en       ,
	C_para1.choose_bw      ,
	C_para1.amp_freq_noise[0] ,
	C_para1.noise_en_ch[0]    ,
	C_para1.noise_en_ch[1]    ,
	C_para1.noise_en_ch[2]    ,
	C_para1.noise_en_ch[3]    ,
	C_para1.noise_en_ch[4]    ,
	C_para1.noise_en_ch[5]    ,
	C_para1.noise_en_ch[6]    ,
	C_para1.noise_en_ch[7]     }



  )  // input wire [55 : 0] probe_in0
);

//在此进行dds和实际信号输出 选择
wire input_sel;
logic [7:0]output_sel_1;
always_comb begin  
 
		output_sel_1=(vio_ADDA_SEL==0)? 8'hff :'d0;//全1-全dds
	 

end




wire [7:0]output_sel;
wire [3 : 0] i_userdata_sel1;

wire [31 : 0] fr;
vio_io_datasel vio_io_datasel (
  .clk(userclk),                // input wire clk
  .probe_out0(input_sel),  // output wire [0 : 0] probe_out0
  .probe_out1(output_sel),  // output wire [0 : 0] probe_out1
  .probe_out2(i_userdata_sel1) , // output wire [3 : 0] probe_out2
  .probe_out3( )  ,
  .probe_out4(fr),
    .probe_out5	( ),    // output wire [3 : 0] probe_out5
  	.probe_out6	( ),    // output wire [3 : 0] probe_out6
  	.probe_out7	( ),    // output wire [3 : 0] probe_out7
  	.probe_out8	( ),    // output wire [3 : 0] probe_out8
  	.probe_out9	( ),    // output wire [3 : 0] probe_out9
  	.probe_out10( ),  // output wire [3 : 0] probe_out10
  	.probe_out11( )  // output wire [3 : 0] probe_out11
 
);

wire [15 : 0] DDS_I0;
wire [15 : 0] DDS_I1;
wire [15 : 0] DDS_Q0;
wire [15 : 0] DDS_Q1;
dds_2chl_0 dds_2chl_0 (
  .fr(dds_fr),      // input wire [31 : 0] fr
  .rst(userrst),    // input wire [0 : 0] rst
  .clk(userclk),    // input wire clk
  .cos0(DDS_I0),  // output wire [15 : 0] cos0
  .cos1(DDS_I1),  // output wire [15 : 0] cos1
  .sin0(DDS_Q0),  // output wire [15 : 0] sin0
  .sin1(DDS_Q1)   // output wire [15 : 0] sin1
);
logic [63:0]odata_0_process[7:0] ;
logic [63:0]idata_process[7:0];
logic[63:0]data_1C,data_2C,data_3C,data_4C;
logic[63:0]data_5C,data_6C,data_7C,data_8C;
logic [63:0]data_vu1,data_vu2;
always @(posedge userclk) begin
	if(userrst)begin
		data_36path_out1[63:0]<=0;
        data_2path_out_2[63:0]<=0;
		data_2path_out_3[63:0]<=0;
				
		data_2path_out_4[63:0]<=0;
						
		data_2path_out_5[63:0]<=0;
						
		data_2path_out_6[63:0]<=0;
						
		data_2path_out_7[63:0]<=0;
						
		data_2path_out_8[63:0]<=0;
    end
	else begin
		data_36path_out1[63:0]<=output_sel_1[0] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
		 						:odata_0_process[0] ;
        data_2path_out_2[63:0]<=output_sel_1[1] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[1];
		data_2path_out_3[63:0]<=output_sel_1[2] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[2];
		data_2path_out_4[63:0]<=output_sel_1[3] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[3];
		data_2path_out_5[63:0]<=output_sel_1[4] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[4];
		data_2path_out_6[63:0]<=output_sel_1[5] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[5];
		data_2path_out_7[63:0]<=output_sel_1[6] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[6];
		data_2path_out_8[63:0]<=output_sel_1[7] ? {DDS_Q1,DDS_I1,DDS_Q0,DDS_I0}
								:odata_0_process[7];
								
	end
		
end
genvar od1;
generate 
	for(od1=0;od1<8;od1=od1+1)begin : ODATA_SEL
		always @(posedge userclk) begin
				case(o_userdata_sel1[od1])//选择DA输出对应的内部通道
					'd1:	odata_0_process[od1]<=C_odata[0];
					'd2:	odata_0_process[od1]<=C_odata[1];
					'd3:	odata_0_process[od1]<=C_odata[2];
					'd4:	odata_0_process[od1]<=C_odata[3];
					'd5:	odata_0_process[od1]<=C_odata[4];
					'd6:	odata_0_process[od1]<=C_odata[5];
					'd7:	odata_0_process[od1]<=C_odata[6];
					'd8:	odata_0_process[od1]<=C_odata[7];
					'd9:	odata_0_process[od1]<=data_vu1;
					'd10:	odata_0_process[od1]<=data_vu2;
					default:odata_0_process[od1]<=0;
				endcase
		end
	end
endgenerate


//******************************************************************
//信道处理部分
//------------------------------------------------------------------
wire	[127:0]						data_36path_out1_i		;
wire	[127:0]						data_36path_out1_q		;
//assign data_36path_out1 = {data_36path_out1_i,data_36path_out1_q};

//------------------------------------------------------------------
//---------------------------------------------------------------------------------------------
/////////////////////////////////////////////////////////////////
//通道2


integer id1;
always_ff@(posedge clk) begin  //第一个值配2 把AD2给通道1
	//for(id1=0;id1<8;id1=id1+1)
		//case(i_userdata_sel2[id1])

			idata_process[0]<=data_36path_in1;//需要增加选择输入8
			idata_process[1]<=data_2path_in_2;
			idata_process[2]<=data_2path_in_3;
			idata_process[3]<=data_2path_in_4;
			idata_process[4]<=data_2path_in_5;
			idata_process[5]<=data_2path_in_6;
			idata_process[6]<=data_2path_in_7;
			idata_process[7]<=data_2path_in_8;
			//default:idata_process[id1]<=0;
		//endcase
end

logic[7:0] i_path_ct_en;//配置参数  选多径
logic [7:0]i_path_enum[7:0]; //配置参数
logic  i_mult_valid_user;

logic[7:0] 	i_path_ct_en_re			; 
logic [7:0]	i_path_enum_re		[7:0];  
logic  		i_mult_valid_user_re	;
logic[7:0] 	vio_i_path_ct_en			; 
logic [7:0]	vio_i_path_enum		[7:0];  
logic  		vio_i_mult_valid_user	;
logic vio_mul_ctrl;
always_ff@(posedge clk) begin  //注意初始状态
	i_path_ct_en 		<=vio_mul_ctrl? vio_i_path_ct_en	  	 :multipath_select_0.i_path_ct_en_re 		;
	i_mult_valid_user	<=vio_mul_ctrl? vio_i_mult_valid_user	 :multipath_select_0.i_mult_valid_user_re	;
	i_path_enum[0]		<=vio_mul_ctrl? vio_i_path_enum[0]		 :multipath_select_0.i_path_enum_re[0]		;
	i_path_enum[1]		<=vio_mul_ctrl? vio_i_path_enum[1]		 :multipath_select_0.i_path_enum_re[1]		;
	i_path_enum[2]		<=vio_mul_ctrl? vio_i_path_enum[2]		 :multipath_select_0.i_path_enum_re[2]		;
	i_path_enum[3]		<=vio_mul_ctrl? vio_i_path_enum[3]		 :multipath_select_0.i_path_enum_re[3]		;
	i_path_enum[4]		<=vio_mul_ctrl? vio_i_path_enum[4]		 :multipath_select_0.i_path_enum_re[4]		;
	i_path_enum[5]		<=vio_mul_ctrl? vio_i_path_enum[5]		 :multipath_select_0.i_path_enum_re[5]		;
	i_path_enum[6]		<=vio_mul_ctrl? vio_i_path_enum[6]		 :multipath_select_0.i_path_enum_re[6]		;
	i_path_enum[7]		<=vio_mul_ctrl? vio_i_path_enum[7]		 :multipath_select_0.i_path_enum_re[7]		;
end

vio_ctrl_fading u_vio_ctrl_fading (
  .clk(clk),                // input wire clk
  .probe_in0(i_mult_valid_user),    // input wire [0 : 0] probe_in0
  .probe_out0(vio_i_path_ct_en),  // output wire [7 : 0] probe_out0
  .probe_out1(vio_i_path_enum[0]),  // output wire [7 : 0] probe_out1
  .probe_out2(vio_i_path_enum[1]),  // output wire [7 : 0] probe_out2
  .probe_out3(vio_i_path_enum[2]),  // output wire [7 : 0] probe_out3
  .probe_out4(vio_i_path_enum[3]),  // output wire [7 : 0] probe_out4
  .probe_out5(vio_i_path_enum[4]),  // output wire [7 : 0] probe_out5
  .probe_out6(vio_i_path_enum[5]),  // output wire [7 : 0] probe_out6
  .probe_out7(vio_i_path_enum[6]),  // output wire [7 : 0] probe_out7
  .probe_out8(vio_i_path_enum[7]),  // output wire [7 : 0] probe_out8
  .probe_out9(vio_i_mult_valid_user) , // output wire [0 : 0] probe_out9
  .probe_out10(vio_mul_ctrl)
);

















ALG_8C u_ALG_8C(
    .clk         (clk       ),
    .rst         (rst       ),
    .in_data_1C  (idata_process[0]),
    .in_data_2C  (idata_process[1]),
    .in_data_3C  (idata_process[2]),
    .in_data_4C  (idata_process[3]),
    .in_data_5C  (idata_process[4]),
    .in_data_6C  (idata_process[5]),
    .in_data_7C  (idata_process[6]),
    .in_data_8C  (idata_process[7]) ,
    .Multipath_para1(Multipath_para1),
    .C_para1(C_para1),
	.naka_p(naka_p),
    .C_odata(C_odata),
	.i_path_ct_en(i_path_ct_en),
	.i_path_enum(i_path_enum),
	.i_mult_valid_user(i_mult_valid_user),

	.code_delay  (code_delay  ),
    .code_simtime(code_simtime),
    .code_en     (code_en     ),
    .code_polar  (code_polar  )


);
endmodule