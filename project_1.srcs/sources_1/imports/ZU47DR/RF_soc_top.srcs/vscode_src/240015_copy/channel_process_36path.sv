`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/26 15:35:54
// Design Name: 
// Module Name: channel_process_36path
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


module channel_process_36path(
	input	wire		    userclk		,//用户时钟，300M
	input	wire		    userrst		,
	
	input	wire [15:0]	    din_i1			,//第一个I路输入
	input	wire [15:0]	    din_q1			,//第一个Q路输入
	input	wire [15:0]	    din_i2			,//第二个I路输入
	input	wire [15:0]	    din_q2			,//第二个Q路输入
	
	input	wire		   noise_en		               ,
	input  wire  [15:0]	   noise_data_i1   	           ,
	input  wire  [15:0]	   noise_data_q1               ,
	input  wire  [15:0]	   noise_data_i2   	           ,
	input  wire  [15:0]	   noise_data_q2               ,	
	
	 //参数输入口
    input   wire [31:0]     fade_freq_1   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_2   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_3   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_4   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_5   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_6   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_7   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_8   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_9   [35:0]  ,//信道谱的频率参数
    input   wire [31:0]     fade_freq_10  [35:0]  ,//信道谱的频率参数

    input   wire [2:0]      sel_fade      [35:0]   ,//选择是否衰落
    input   wire            sel_fade_etc  [35:0]   ,//选择配置莱斯还是瑞丽
    input   wire            sel_fade_guss [35:0]   ,//选择高斯还是瑞丽和莱斯
    input   wire [11:0]     amp_path      [35:0]   ,//过完高斯和Jake后的信号幅度值调整参数
	input   wire [15:0]     los_k_param   [35:0]   ,//k因子参数
    input   wire [13:0]     delay_param   [35:0]   ,//小时延的延迟参数
	
	
	input	wire [31:0]     fr_word				  ,//频偏部分的频率控制字
	input	wire [15:0]	    amp_freq			  ,//频偏部分的幅度控制字
	
	output	reg [127:0]		data_out_i			  ,
	output	reg [127:0]		data_out_q			  ,
	
	output	wire		    ila_port
);
logic	signed  [15:0]		hour_out_i1[35:0]	;
wire	[15:0]		hour_out_q1[35:0]	;
wire	[15:0]		hour_out_i2[35:0]	;
wire	[15:0]		hour_out_q2[35:0]	;
//第一路的合成
reg    [16:0]      path_first_i1      ;
reg    [16:0]      path_first_i2      ;
reg    [16:0]      path_first_i3      ;
reg    [16:0]      path_first_i4      ;
reg    [16:0]      path_first_i5      ;
reg    [16:0]      path_first_i6      ;
reg    [16:0]      path_first_i7      ;
reg    [16:0]      path_first_i8      ;
reg    [16:0]      path_first_i9      ;
reg    [16:0]      path_first_i10     ;
reg    [16:0]      path_first_i11     ;
reg    [16:0]      path_first_i12     ;
reg    [16:0]      path_first_i13     ;
reg    [16:0]      path_first_i14     ;
reg    [16:0]      path_first_i15     ;
reg    [16:0]      path_first_i16     ;
reg    [16:0]      path_first_i17     ;
reg    [16:0]      path_first_i18     ;

reg    [16:0]      path_first_q1      ;
reg    [16:0]      path_first_q2      ;
reg    [16:0]      path_first_q3      ;
reg    [16:0]      path_first_q4      ;
reg    [16:0]      path_first_q5      ;
reg    [16:0]      path_first_q6      ;
reg    [16:0]      path_first_q7      ;
reg    [16:0]      path_first_q8      ;
reg    [16:0]      path_first_q9      ;
reg    [16:0]      path_first_q10     ;
reg    [16:0]      path_first_q11     ;
reg    [16:0]      path_first_q12     ;
reg    [16:0]      path_first_q13     ;
reg    [16:0]      path_first_q14     ;
reg    [16:0]      path_first_q15     ;
reg    [16:0]      path_first_q16     ;
reg    [16:0]      path_first_q17     ;
reg    [16:0]      path_first_q18     ;


reg    [17:0]      path2_first_i1      ;
reg    [17:0]      path2_first_i2      ;
reg    [17:0]      path2_first_i3      ;
reg    [17:0]      path2_first_i4      ;
reg    [17:0]      path2_first_i5      ;
reg    [17:0]      path2_first_i6      ;
reg    [17:0]      path2_first_i7      ;
reg    [17:0]      path2_first_i8      ;
reg    [17:0]      path2_first_i9      ;

reg    [17:0]      path2_first_q1      ;
reg    [17:0]      path2_first_q2      ;
reg    [17:0]      path2_first_q3      ;
reg    [17:0]      path2_first_q4      ;
reg    [17:0]      path2_first_q5      ;
reg    [17:0]      path2_first_q6      ;
reg    [17:0]      path2_first_q7      ;
reg    [17:0]      path2_first_q8      ;
reg    [17:0]      path2_first_q9      ;

reg    [18:0]      path3_first_i1      ;
reg    [18:0]      path3_first_i2      ;
reg    [18:0]      path3_first_i3      ;
reg    [18:0]      path3_first_i4      ;
reg    [18:0]      path3_first_i5      ;

reg    [18:0]      path3_first_q1      ;
reg    [18:0]      path3_first_q2      ;
reg    [18:0]      path3_first_q3      ;
reg    [18:0]      path3_first_q4      ;
reg    [18:0]      path3_first_q5      ;

reg    [19:0]      path4_first_i1      ;
reg    [19:0]      path4_first_i2      ;
reg    [19:0]      path4_first_i3      ;
reg    [19:0]      path4_first_q1      ;
reg    [19:0]      path4_first_q2      ;
reg    [19:0]      path4_first_q3      ;

reg signed  [21:0]      path5_first_i      ;
reg signed  [21:0]      path5_first_q      ;

//第二路的合成

reg    [16:0]      path_second_i1      ;
reg    [16:0]      path_second_i2      ;
reg    [16:0]      path_second_i3      ;
reg    [16:0]      path_second_i4      ;
reg    [16:0]      path_second_i5      ;
reg    [16:0]      path_second_i6      ;
reg    [16:0]      path_second_i7      ;
reg    [16:0]      path_second_i8      ;
reg    [16:0]      path_second_i9      ;
reg    [16:0]      path_second_i10     ;
reg    [16:0]      path_second_i11     ;
reg    [16:0]      path_second_i12     ;
reg    [16:0]      path_second_i13     ;
reg    [16:0]      path_second_i14     ;
reg    [16:0]      path_second_i15     ;
reg    [16:0]      path_second_i16     ;
reg    [16:0]      path_second_i17     ;
reg    [16:0]      path_second_i18     ;

reg    [16:0]      path_second_q1      ;
reg    [16:0]      path_second_q2      ;
reg    [16:0]      path_second_q3      ;
reg    [16:0]      path_second_q4      ;
reg    [16:0]      path_second_q5      ;
reg    [16:0]      path_second_q6      ;
reg    [16:0]      path_second_q7      ;
reg    [16:0]      path_second_q8      ;
reg    [16:0]      path_second_q9      ;
reg    [16:0]      path_second_q10     ;
reg    [16:0]      path_second_q11     ;
reg    [16:0]      path_second_q12     ;
reg    [16:0]      path_second_q13     ;
reg    [16:0]      path_second_q14     ;
reg    [16:0]      path_second_q15     ;
reg    [16:0]      path_second_q16     ;
reg    [16:0]      path_second_q17     ;
reg    [16:0]      path_second_q18     ;


reg    [17:0]      path2_second_i1      ;
reg    [17:0]      path2_second_i2      ;
reg    [17:0]      path2_second_i3      ;
reg    [17:0]      path2_second_i4      ;
reg    [17:0]      path2_second_i5      ;
reg    [17:0]      path2_second_i6      ;
reg    [17:0]      path2_second_i7      ;
reg    [17:0]      path2_second_i8      ;
reg    [17:0]      path2_second_i9      ;

reg    [17:0]      path2_second_q1      ;
reg    [17:0]      path2_second_q2      ;
reg    [17:0]      path2_second_q3      ;
reg    [17:0]      path2_second_q4      ;
reg    [17:0]      path2_second_q5      ;
reg    [17:0]      path2_second_q6      ;
reg    [17:0]      path2_second_q7      ;
reg    [17:0]      path2_second_q8      ;
reg    [17:0]      path2_second_q9      ;

reg    [18:0]      path3_second_i1      ;
reg    [18:0]      path3_second_i2      ;
reg    [18:0]      path3_second_i3      ;
reg    [18:0]      path3_second_i4      ;
reg    [18:0]      path3_second_i5      ;


reg    [18:0]      path3_second_q1      ;
reg    [18:0]      path3_second_q2      ;
reg    [18:0]      path3_second_q3      ;
reg    [18:0]      path3_second_q4      ;
reg    [18:0]      path3_second_q5      ;

reg    [19:0]      path4_second_i1      ;
reg    [19:0]      path4_second_i2      ;
reg    [19:0]      path4_second_i3      ;
reg    [19:0]      path4_second_q1      ;
reg    [19:0]      path4_second_q2      ;
reg    [19:0]      path4_second_q3      ;

reg  signed  [21:0]      path5_second_i      ;
reg  signed  [21:0]      path5_second_q      ;

logic     [15:0]      inter1_dini         ;
logic     [15:0]      inter1_dinq         ;
logic     [15:0]      inter2_dini         ;
logic     [15:0]      inter2_dinq         ;
//reg     [15:0]      inter1_dini         ;
//reg     [15:0]      inter1_dinq         ;
//reg     [15:0]      inter2_dini         ;
//reg     [15:0]      inter2_dinq         ;



wire    [15:0]      amp_dout_i1         ;
wire    [15:0]      amp_dout_q1         ;
wire    [15:0]      amp_dout_i2         ;
wire    [15:0]      amp_dout_q2         ;

wire    [15:0]      freqoffest_i1       ;
wire    [15:0]      freqoffest_i2       ;
wire    [15:0]      freqoffest_q1       ;
wire    [15:0]      freqoffest_q2       ;

wire    [16:0]      add_data_i1          ;
wire    [16:0]      add_data_q1          ;
wire    [16:0]      add_data_i2          ;
wire    [16:0]      add_data_q2          ;


reg     [15:0]      all_data_i1          ;
reg     [15:0]      all_data_q1          ;
reg     [15:0]      all_data_i2          ;
reg     [15:0]      all_data_q2          ;

reg    [15:0]      all_data_i1_full      ;
reg    [15:0]      all_data_q1_full      ;
reg    [15:0]      all_data_i2_full      ;
reg    [15:0]      all_data_q2_full      ;
//***************************************

//***************************************
//多径衰落,36条径
genvar num_diam;
	generate
		for(num_diam = 0; num_diam < 1; num_diam = num_diam + 1'b1)
			begin : Hour_delay
			     hour_delay_channel hour_delay_channel_isnt(
                    .userclk                (userclk        ),
                    .userrst                (userrst        ),
                    //信号输入端口
                    .din_i1                 (din_i1         ),
                    .din_q1                 (din_q1         ),
                    .din_i2                 (din_i2         ),
                    .din_q2                 (din_q2         ),
                    //参数输入口
                    .delay_param            (delay_param[num_diam] ),//小时延的延迟参数
                    .los_k_param            (los_k_param[num_diam] ),//K参数
                    .fade_freq_1            (fade_freq_1[num_diam] ),//信道谱的频率参数
                    .fade_freq_2            (fade_freq_2[num_diam] ),//信道谱的频率参数
                    .fade_freq_3            (fade_freq_3[num_diam] ),//信道谱的频率参数
                    .fade_freq_4            (fade_freq_4[num_diam] ),//信道谱的频率参数
                    .fade_freq_5            (fade_freq_5[num_diam] ),//信道谱的频率参数
                    .fade_freq_6            (fade_freq_6[num_diam] ),//信道谱的频率参数
                    .fade_freq_7            (fade_freq_7[num_diam] ),//信道谱的频率参数
                    .fade_freq_8            (fade_freq_8[num_diam] ),//信道谱的频率参数
                    .fade_freq_9            (fade_freq_9[num_diam] ),//信道谱的频率参数
                    .fade_freq_10           (fade_freq_10[num_diam]),
                    
                    .sel_fade_etc           (sel_fade_etc[num_diam] ),//选择配置莱斯还是瑞丽
                    .sel_fade_guss          (sel_fade_guss[num_diam]),//选择高斯还是瑞丽和莱斯

                    .sel_fade               (sel_fade[num_diam]    ),//选择是否衰落
                    .amp_path               (amp_path[num_diam]    ),//过完高斯和Jake后的信号幅度值调整参数
                    //信号输出口
                    .dout_i1                (hour_out_i1[num_diam]  ),
                    .dout_q1                (hour_out_q1[num_diam]  ),
                    .dout_i2                (hour_out_i2[num_diam]  ),
                    .dout_q2                (hour_out_q2[num_diam]  )
                  );
			end
endgenerate

// accumula2 u_accumula2(
//     .clk(userclk),
//     .rst(userrst),
//     .data_i0(hour_out_i1)



// );





//36条径合成
//-------------------------------------------------------------------
//第一路的合成
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        path_first_i1   <= 0;
        path_first_i2   <= 0;
        path_first_i3   <= 0;
        path_first_i4   <= 0;
        path_first_i5   <= 0;
        path_first_i6   <= 0;
        path_first_i7   <= 0;
        path_first_i8   <= 0;
        path_first_i9   <= 0;
        path_first_i10  <= 0;
        path_first_i11  <= 0;
        path_first_i12  <= 0;
        path_first_i13  <= 0;
        path_first_i14  <= 0;
        path_first_i15  <= 0;
        path_first_i16  <= 0;
        path_first_i17  <= 0;
        path_first_i18  <= 0;
        
        path_first_q1  <= 0;
        path_first_q2  <= 0;
        path_first_q3  <= 0;
        path_first_q4  <= 0;
        path_first_q5  <= 0;
        path_first_q6  <= 0;
        path_first_q7  <= 0;
        path_first_q8  <= 0;
        path_first_q9   <= 0;
        path_first_q10  <= 0;
        path_first_q11  <= 0;
        path_first_q12  <= 0;
        path_first_q13  <= 0;
        path_first_q14  <= 0;
        path_first_q15  <= 0;
        path_first_q16  <= 0;
        path_first_q17  <= 0;
        path_first_q18  <= 0;
    end
    else begin
        path_first_i1   <= {hour_out_i1[0 ][15],hour_out_i1[0 ]}   + {hour_out_i1[1 ][15],hour_out_i1[1 ]};
        path_first_i2   <= {hour_out_i1[2 ][15],hour_out_i1[2 ]}   + {hour_out_i1[3 ][15],hour_out_i1[3 ]};
        path_first_i3   <= {hour_out_i1[4 ][15],hour_out_i1[4 ]}   + {hour_out_i1[5 ][15],hour_out_i1[5 ]};
        path_first_i4   <= {hour_out_i1[6 ][15],hour_out_i1[6 ]}   + {hour_out_i1[7 ][15],hour_out_i1[7 ]};
        path_first_i5   <= {hour_out_i1[8 ][15],hour_out_i1[8 ]}   + {hour_out_i1[9 ][15],hour_out_i1[9 ]};
        path_first_i6   <= {hour_out_i1[10][15],hour_out_i1[10]}   + {hour_out_i1[11][15],hour_out_i1[11]};
        path_first_i7   <= {hour_out_i1[12][15],hour_out_i1[12]}   + {hour_out_i1[13][15],hour_out_i1[13]};
        path_first_i8   <= {hour_out_i1[14][15],hour_out_i1[14]}   + {hour_out_i1[15][15],hour_out_i1[15]};
        path_first_i9   <= {hour_out_i1[16][15],hour_out_i1[16]}   + {hour_out_i1[17][15],hour_out_i1[17]};
        path_first_i10  <= {hour_out_i1[18][15],hour_out_i1[18]}   + {hour_out_i1[19][15],hour_out_i1[19]};
        path_first_i11  <= {hour_out_i1[20][15],hour_out_i1[20]}   + {hour_out_i1[21][15],hour_out_i1[21]};
        path_first_i12  <= {hour_out_i1[22][15],hour_out_i1[22]}   + {hour_out_i1[23][15],hour_out_i1[23]};
        path_first_i13  <= {hour_out_i1[24][15],hour_out_i1[24]}   + {hour_out_i1[25][15],hour_out_i1[25]};
        path_first_i14  <= {hour_out_i1[26][15],hour_out_i1[26]}   + {hour_out_i1[27][15],hour_out_i1[27]};
        path_first_i15  <= {hour_out_i1[28][15],hour_out_i1[28]}   + {hour_out_i1[29][15],hour_out_i1[29]};
        path_first_i16  <= {hour_out_i1[30][15],hour_out_i1[30]}   + {hour_out_i1[31][15],hour_out_i1[31]};
        path_first_i17  <= {hour_out_i1[32][15],hour_out_i1[32]}   + {hour_out_i1[33][15],hour_out_i1[33]};
        path_first_i18  <= {hour_out_i1[34][15],hour_out_i1[34]}   + {hour_out_i1[35][15],hour_out_i1[35]};
        
        path_first_q1   <= {hour_out_q1[0 ][15],hour_out_q1[0 ]}   + {hour_out_q1[1 ][15],hour_out_q1[1 ]};
        path_first_q2   <= {hour_out_q1[2 ][15],hour_out_q1[2 ]}   + {hour_out_q1[3 ][15],hour_out_q1[3 ]};
        path_first_q3   <= {hour_out_q1[4 ][15],hour_out_q1[4 ]}   + {hour_out_q1[5 ][15],hour_out_q1[5 ]};
        path_first_q4   <= {hour_out_q1[6 ][15],hour_out_q1[6 ]}   + {hour_out_q1[7 ][15],hour_out_q1[7 ]};
        path_first_q5   <= {hour_out_q1[8 ][15],hour_out_q1[8 ]}   + {hour_out_q1[9 ][15],hour_out_q1[9 ]};
        path_first_q6   <= {hour_out_q1[10][15],hour_out_q1[10]}   + {hour_out_q1[11][15],hour_out_q1[11]};
        path_first_q7   <= {hour_out_q1[12][15],hour_out_q1[12]}   + {hour_out_q1[13][15],hour_out_q1[13]};
        path_first_q8   <= {hour_out_q1[14][15],hour_out_q1[14]}   + {hour_out_q1[15][15],hour_out_q1[15]};
        path_first_q9   <= {hour_out_q1[16][15],hour_out_q1[16]}   + {hour_out_q1[17][15],hour_out_q1[17]};
        path_first_q10  <= {hour_out_q1[18][15],hour_out_q1[18]}   + {hour_out_q1[19][15],hour_out_q1[19]};
        path_first_q11  <= {hour_out_q1[20][15],hour_out_q1[20]}   + {hour_out_q1[21][15],hour_out_q1[21]};
        path_first_q12  <= {hour_out_q1[22][15],hour_out_q1[22]}   + {hour_out_q1[23][15],hour_out_q1[23]};
        path_first_q13  <= {hour_out_q1[24][15],hour_out_q1[24]}   + {hour_out_q1[25][15],hour_out_q1[25]};
        path_first_q14  <= {hour_out_q1[26][15],hour_out_q1[26]}   + {hour_out_q1[27][15],hour_out_q1[27]};
        path_first_q15  <= {hour_out_q1[28][15],hour_out_q1[28]}   + {hour_out_q1[29][15],hour_out_q1[29]};
        path_first_q16  <= {hour_out_q1[30][15],hour_out_q1[30]}   + {hour_out_q1[31][15],hour_out_q1[31]};
        path_first_q17  <= {hour_out_q1[32][15],hour_out_q1[32]}   + {hour_out_q1[33][15],hour_out_q1[33]};
        path_first_q18  <= {hour_out_q1[34][15],hour_out_q1[34]}   + {hour_out_q1[35][15],hour_out_q1[35]};
    end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin 
		path2_first_i1 <= 0;
		path2_first_i2 <= 0;
		path2_first_i3 <= 0;
		path2_first_i4 <= 0;
		path2_first_i5 <= 0;
		path2_first_i6 <= 0;
		path2_first_i7 <= 0;
		path2_first_i8 <= 0;
		path2_first_i9 <= 0;
		
		path2_first_q1 <= 0;
		path2_first_q2 <= 0;
		path2_first_q3 <= 0;
		path2_first_q4 <= 0;
		path2_first_q5 <= 0;
		path2_first_q6 <= 0;
		path2_first_q7 <= 0;
		path2_first_q8 <= 0;
		path2_first_q9 <= 0;
	end
	else begin
		path2_first_i1 <= {path_first_i1[16] ,path_first_i1}  + {path_first_i2 [16],path_first_i2 };
		path2_first_i2 <= {path_first_i3[16] ,path_first_i3}  + {path_first_i4 [16],path_first_i4 };
		path2_first_i3 <= {path_first_i5[16] ,path_first_i5}  + {path_first_i6 [16],path_first_i6 };
		path2_first_i4 <= {path_first_i7[16] ,path_first_i7}  + {path_first_i8 [16],path_first_i8 };
		path2_first_i5 <= {path_first_i9[16] ,path_first_i9}  + {path_first_i10[16],path_first_i10};
		path2_first_i6 <= {path_first_i11[16],path_first_i11} + {path_first_i12[16],path_first_i12};
		path2_first_i7 <= {path_first_i13[16],path_first_i13} + {path_first_i14[16],path_first_i14};
		path2_first_i8 <= {path_first_i15[16],path_first_i15} + {path_first_i16[16],path_first_i16};
		path2_first_i9 <= {path_first_i17[16],path_first_i17} + {path_first_i18[16],path_first_i18};
		
		path2_first_q1 <= {path_first_q1[16] ,path_first_q1}  + {path_first_q2 [16],path_first_q2 };
		path2_first_q2 <= {path_first_q3[16] ,path_first_q3}  + {path_first_q4 [16],path_first_q4 };
		path2_first_q3 <= {path_first_q5[16] ,path_first_q5}  + {path_first_q6 [16],path_first_q6 };
		path2_first_q4 <= {path_first_q7[16] ,path_first_q7}  + {path_first_q8 [16],path_first_q8 };
		path2_first_q5 <= {path_first_q9[16] ,path_first_q9}  + {path_first_q10[16],path_first_q10};
		path2_first_q6 <= {path_first_q11[16],path_first_q11} + {path_first_q12[16],path_first_q12};
		path2_first_q7 <= {path_first_q13[16],path_first_q13} + {path_first_q14[16],path_first_q14};
		path2_first_q8 <= {path_first_q15[16],path_first_q15} + {path_first_q16[16],path_first_q16};
		path2_first_q9 <= {path_first_q17[16],path_first_q17} + {path_first_q18[16],path_first_q18};
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path3_first_i1  <= 0;
		path3_first_i2  <= 0;
		path3_first_i3  <= 0;
		path3_first_i4  <= 0;

		path3_first_q1  <= 0;
		path3_first_q2  <= 0;
		path3_first_q3  <= 0;
		path3_first_q4  <= 0;
	end
	else begin
		path3_first_i1  <= {path2_first_i1[17],path2_first_i1} + {path2_first_i2[17],path2_first_i2};
		path3_first_i2  <= {path2_first_i3[17],path2_first_i3} + {path2_first_i4[17],path2_first_i4};
		path3_first_i3  <= {path2_first_i5[17],path2_first_i5} + {path2_first_i6[17],path2_first_i6};
		path3_first_i4  <= {path2_first_i7[17],path2_first_i7} + {path2_first_i8[17],path2_first_i8};

		path3_first_q1  <= {path2_first_q1[17],path2_first_q1} + {path2_first_q2[17],path2_first_q2};
		path3_first_q2  <= {path2_first_q3[17],path2_first_q3} + {path2_first_q4[17],path2_first_q4};
		path3_first_q3  <= {path2_first_q5[17],path2_first_q5} + {path2_first_q6[17],path2_first_q6};
		path3_first_q4  <= {path2_first_q7[17],path2_first_q7} + {path2_first_q8[17],path2_first_q8};
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path4_first_i1  <= 0    ;
		path4_first_i2  <= 0    ;
		path4_first_q1  <= 0    ;
		path4_first_q2  <= 0    ;
	end
	else begin
		path4_first_i1  <= {path3_first_i1[18],path3_first_i1} + {path3_first_i2[18],path3_first_i2}    ;
		path4_first_i2  <= {path3_first_i3[18],path3_first_i3} + {path3_first_i4[18],path3_first_i4}    ;
		path4_first_q1  <= {path3_first_q1[18],path3_first_q1} + {path3_first_q2[18],path3_first_q2}    ;
		path4_first_q2  <= {path3_first_q3[18],path3_first_q3} + {path3_first_q4[18],path3_first_q4}    ;
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path5_first_i  <= 0    ;
		path5_first_q  <= 0    ;
	end
	else begin
		path5_first_i  <= {path4_first_i1[19],path4_first_i1} + {path4_first_i2[19],path4_first_i2} + {{3{path2_first_i9[17]}},path2_first_i9}    ;
		path5_first_q  <= {path4_first_q1[19],path4_first_q1} + {path4_first_q2[19],path4_first_q2} + {{3{path2_first_q9[17]}},path2_first_q9}    ;    
	end
end
//-------------------------------------------------------------------
//第二路的合成
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        path_second_i1   <= 0;
        path_second_i2   <= 0;
        path_second_i3   <= 0;
        path_second_i4   <= 0;
        path_second_i5   <= 0;
        path_second_i6   <= 0;
        path_second_i7   <= 0;
        path_second_i8   <= 0;
        path_second_i9   <= 0;
        path_second_i10  <= 0;
        path_second_i11  <= 0;
        path_second_i12  <= 0;
        path_second_i13  <= 0;
        path_second_i14  <= 0;
        path_second_i15  <= 0;
        path_second_i16  <= 0;
        path_second_i17  <= 0;
        path_second_i18  <= 0;
        
        path_second_q1  <= 0;
        path_second_q2  <= 0;
        path_second_q3  <= 0;
        path_second_q4  <= 0;
        path_second_q5  <= 0;
        path_second_q6  <= 0;
        path_second_q7  <= 0;
        path_second_q8  <= 0;
        path_second_q9   <= 0;
        path_second_q10  <= 0;
        path_second_q11  <= 0;
        path_second_q12  <= 0;
        path_second_q13  <= 0;
        path_second_q14  <= 0;
        path_second_q15  <= 0;
        path_second_q16  <= 0;
        path_second_q17  <= 0;
        path_second_q18  <= 0;
    end
    else begin
        path_second_i1   <= {hour_out_i2[0 ][15],hour_out_i2[0 ]}   + {hour_out_i2[1 ][15],hour_out_i2[1 ]};
        path_second_i2   <= {hour_out_i2[2 ][15],hour_out_i2[2 ]}   + {hour_out_i2[3 ][15],hour_out_i2[3 ]};
        path_second_i3   <= {hour_out_i2[4 ][15],hour_out_i2[4 ]}   + {hour_out_i2[5 ][15],hour_out_i2[5 ]};
        path_second_i4   <= {hour_out_i2[6 ][15],hour_out_i2[6 ]}   + {hour_out_i2[7 ][15],hour_out_i2[7 ]};
        path_second_i5   <= {hour_out_i2[8 ][15],hour_out_i2[8 ]}   + {hour_out_i2[9 ][15],hour_out_i2[9 ]};
        path_second_i6   <= {hour_out_i2[10][15],hour_out_i2[10]}   + {hour_out_i2[11][15],hour_out_i2[11]};
        path_second_i7   <= {hour_out_i2[12][15],hour_out_i2[12]}   + {hour_out_i2[13][15],hour_out_i2[13]};
        path_second_i8   <= {hour_out_i2[14][15],hour_out_i2[14]}   + {hour_out_i2[15][15],hour_out_i2[15]};
        path_second_i9   <= {hour_out_i2[16][15],hour_out_i2[16]}   + {hour_out_i2[17][15],hour_out_i2[17]};
        path_second_i10  <= {hour_out_i2[18][15],hour_out_i2[18]}   + {hour_out_i2[19][15],hour_out_i2[19]};
        path_second_i11  <= {hour_out_i2[20][15],hour_out_i2[20]}   + {hour_out_i2[21][15],hour_out_i2[21]};
        path_second_i12  <= {hour_out_i2[22][15],hour_out_i2[22]}   + {hour_out_i2[23][15],hour_out_i2[23]};
        path_second_i13  <= {hour_out_i2[24][15],hour_out_i2[24]}   + {hour_out_i2[25][15],hour_out_i2[25]};
        path_second_i14  <= {hour_out_i2[26][15],hour_out_i2[26]}   + {hour_out_i2[27][15],hour_out_i2[27]};
        path_second_i15  <= {hour_out_i2[28][15],hour_out_i2[28]}   + {hour_out_i2[29][15],hour_out_i2[29]};
        path_second_i16  <= {hour_out_i2[30][15],hour_out_i2[30]}   + {hour_out_i2[31][15],hour_out_i2[31]};
        path_second_i17  <= {hour_out_i2[32][15],hour_out_i2[32]}   + {hour_out_i2[33][15],hour_out_i2[33]};
        path_second_i18  <= {hour_out_i2[34][15],hour_out_i2[34]}   + {hour_out_i2[35][15],hour_out_i2[35]};
        
        path_second_q1   <= {hour_out_q2[0 ][15],hour_out_q2[0 ]}   + {hour_out_q2[1 ][15],hour_out_q2[1 ]};
        path_second_q2   <= {hour_out_q2[2 ][15],hour_out_q2[2 ]}   + {hour_out_q2[3 ][15],hour_out_q2[3 ]};
        path_second_q3   <= {hour_out_q2[4 ][15],hour_out_q2[4 ]}   + {hour_out_q2[5 ][15],hour_out_q2[5 ]};
        path_second_q4   <= {hour_out_q2[6 ][15],hour_out_q2[6 ]}   + {hour_out_q2[7 ][15],hour_out_q2[7 ]};
        path_second_q5   <= {hour_out_q2[8 ][15],hour_out_q2[8 ]}   + {hour_out_q2[9 ][15],hour_out_q2[9 ]};
        path_second_q6   <= {hour_out_q2[10][15],hour_out_q2[10]}   + {hour_out_q2[11][15],hour_out_q2[11]};
        path_second_q7   <= {hour_out_q2[12][15],hour_out_q2[12]}   + {hour_out_q2[13][15],hour_out_q2[13]};
        path_second_q8   <= {hour_out_q2[14][15],hour_out_q2[14]}   + {hour_out_q2[15][15],hour_out_q2[15]};
        path_second_q9   <= {hour_out_q2[16][15],hour_out_q2[16]}   + {hour_out_q2[17][15],hour_out_q2[17]};
        path_second_q10  <= {hour_out_q2[18][15],hour_out_q2[18]}   + {hour_out_q2[19][15],hour_out_q2[19]};
        path_second_q11  <= {hour_out_q2[20][15],hour_out_q2[20]}   + {hour_out_q2[21][15],hour_out_q2[21]};
        path_second_q12  <= {hour_out_q2[22][15],hour_out_q2[22]}   + {hour_out_q2[23][15],hour_out_q2[23]};
        path_second_q13  <= {hour_out_q2[24][15],hour_out_q2[24]}   + {hour_out_q2[25][15],hour_out_q2[25]};
        path_second_q14  <= {hour_out_q2[26][15],hour_out_q2[26]}   + {hour_out_q2[27][15],hour_out_q2[27]};
        path_second_q15  <= {hour_out_q2[28][15],hour_out_q2[28]}   + {hour_out_q2[29][15],hour_out_q2[29]};
        path_second_q16  <= {hour_out_q2[30][15],hour_out_q2[30]}   + {hour_out_q2[31][15],hour_out_q2[31]};
        path_second_q17  <= {hour_out_q2[32][15],hour_out_q2[32]}   + {hour_out_q2[33][15],hour_out_q2[33]};
        path_second_q18  <= {hour_out_q2[34][15],hour_out_q2[34]}   + {hour_out_q2[35][15],hour_out_q2[35]};
    end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin 
		path2_second_i1 <= 0;
		path2_second_i2 <= 0;
		path2_second_i3 <= 0;
		path2_second_i4 <= 0;
		path2_second_i5 <= 0;
		path2_second_i6 <= 0;
		path2_second_i7 <= 0;
		path2_second_i8 <= 0;
		path2_second_i9 <= 0;
		
		path2_second_q1 <= 0;
		path2_second_q2 <= 0;
		path2_second_q3 <= 0;
		path2_second_q4 <= 0;
		path2_second_q5 <= 0;
		path2_second_q6 <= 0;
		path2_second_q7 <= 0;
		path2_second_q8 <= 0;
		path2_second_q9 <= 0;
	end
	else begin
		path2_second_i1 <= {path_second_i1[16] ,path_second_i1}  + {path_second_i2 [16],path_second_i2 };
		path2_second_i2 <= {path_second_i3[16] ,path_second_i3}  + {path_second_i4 [16],path_second_i4 };
		path2_second_i3 <= {path_second_i5[16] ,path_second_i5}  + {path_second_i6 [16],path_second_i6 };
		path2_second_i4 <= {path_second_i7[16] ,path_second_i7}  + {path_second_i8 [16],path_second_i8 };
		path2_second_i5 <= {path_second_i9[16] ,path_second_i9}  + {path_second_i10[16],path_second_i10};
		path2_second_i6 <= {path_second_i11[16],path_second_i11} + {path_second_i12[16],path_second_i12};
		path2_second_i7 <= {path_second_i13[16],path_second_i13} + {path_second_i14[16],path_second_i14};
		path2_second_i8 <= {path_second_i15[16],path_second_i15} + {path_second_i16[16],path_second_i16};
		path2_second_i9 <= {path_second_i17[16],path_second_i17} + {path_second_i18[16],path_second_i18};
		
		path2_second_q1 <= {path_second_q1[16] ,path_second_q1}  + {path_second_q2 [16],path_second_q2 };
		path2_second_q2 <= {path_second_q3[16] ,path_second_q3}  + {path_second_q4 [16],path_second_q4 };
		path2_second_q3 <= {path_second_q5[16] ,path_second_q5}  + {path_second_q6 [16],path_second_q6 };
		path2_second_q4 <= {path_second_q7[16] ,path_second_q7}  + {path_second_q8 [16],path_second_q8 };
		path2_second_q5 <= {path_second_q9[16] ,path_second_q9}  + {path_second_q10[16],path_second_q10};
		path2_second_q6 <= {path_second_q11[16],path_second_q11} + {path_second_q12[16],path_second_q12};
		path2_second_q7 <= {path_second_q13[16],path_second_q13} + {path_second_q14[16],path_second_q14};
		path2_second_q8 <= {path_second_q15[16],path_second_q15} + {path_second_q16[16],path_second_q16};
		path2_second_q9 <= {path_second_q17[16],path_second_q17} + {path_second_q18[16],path_second_q18};
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path3_second_i1  <= 0;
		path3_second_i2  <= 0;
		path3_second_i3  <= 0;
		path3_second_i4  <= 0;

		path3_second_q1  <= 0;
		path3_second_q2  <= 0;
		path3_second_q3  <= 0;
		path3_second_q4  <= 0;
	end
	else begin
		path3_second_i1  <= {path2_second_i1[17],path2_second_i1} + {path2_second_i2[17],path2_second_i2};
		path3_second_i2  <= {path2_second_i3[17],path2_second_i3} + {path2_second_i4[17],path2_second_i4};
		path3_second_i3  <= {path2_second_i5[17],path2_second_i5} + {path2_second_i6[17],path2_second_i6};
		path3_second_i4  <= {path2_second_i7[17],path2_second_i7} + {path2_second_i8[17],path2_second_i8};

		path3_second_q1  <= {path2_second_q1[17],path2_second_q1} + {path2_second_q2[17],path2_second_q2};
		path3_second_q2  <= {path2_second_q3[17],path2_second_q3} + {path2_second_q4[17],path2_second_q4};
		path3_second_q3  <= {path2_second_q5[17],path2_second_q5} + {path2_second_q6[17],path2_second_q6};
		path3_second_q4  <= {path2_second_q7[17],path2_second_q7} + {path2_second_q8[17],path2_second_q8};
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path4_second_i1  <= 0    ;
		path4_second_i2  <= 0    ;
		path4_second_q1  <= 0    ;
		path4_second_q2  <= 0    ;
	end
	else begin
		path4_second_i1  <= {path3_second_i1[18],path3_second_i1} + {path3_second_i2[18],path3_second_i2}    ;
		path4_second_i2  <= {path3_second_i3[18],path3_second_i3} + {path3_second_i4[18],path3_second_i4}    ;
		path4_second_q1  <= {path3_second_q1[18],path3_second_q1} + {path3_second_q2[18],path3_second_q2}    ;
		path4_second_q2  <= {path3_second_q3[18],path3_second_q3} + {path3_second_q4[18],path3_second_q4}    ;
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin		
		path5_second_i  <= 0    ;
		path5_second_q  <= 0    ;
	end
	else begin
		path5_second_i  <= {path4_second_i1[19],path4_second_i1} + {path4_second_i2[19],path4_second_i2} + {{3{path2_second_i9[17]}},path2_second_i9}   ;
		path5_second_q  <= {path4_second_q1[19],path4_second_q1} + {path4_second_q2[19],path4_second_q2} + {{3{path2_second_q9[17]}},path2_second_q9}   ;    
	end
end
//always @ (posedge userclk) begin//配置的径多的时候和配置径少的时候符号位不同，径少的时候符号位多，径多的时候符号位少，所以此截位能量可能会溢出。
//    inter1_dini <= path5_first_i[18:3];
//    inter1_dinq <= path5_first_q[18:3];
//    inter2_dini <= path5_second_i[18:3];
//    inter2_dinq <= path5_second_q[18:3];
//end
//ila_fuhao ila_fuhao (
//	.clk(userclk), // input wire clk


//	.probe0(path5_first_i), // input wire [21:0]  probe0  
//	.probe1(path5_first_q), // input wire [21:0]  probe1 
//	.probe2(path5_second_i), // input wire [21:0]  probe2 
//	.probe3(path5_second_q) // input wire [21:0]  probe3
//);


always_comb begin  
    inter1_dini=path5_first_i[15:0];
    inter2_dini=path5_second_i[15:0]; 
    inter1_dinq=path5_first_q[15:0] ;
    inter2_dinq=path5_second_q[15:0];
end

ila_multi_road ila_multi_road (
	.clk(userclk), // input wire clk


	.probe0( 
        {
            path5_first_i,
            path5_first_q,
            path5_second_i,
            path5_second_q
        }
    ) // input wire [87:0] probe0
);


/*
power_adjust power_adjust_inst(
	.userclk			(userclk),
	.userrst			(userrst),
	 .data_in_i1			({{5{hour_out_i1[0 ][15]}},hour_out_i1[0 ]} ),//path5_first_i[20:0] 
	 .data_in_q1			({{5{hour_out_q1[0 ][15]}},hour_out_q1[0 ]} ),//path5_first_q[20:0] 
	 .data_in_i2			({{5{hour_out_i2[0 ][15]}},hour_out_i2[0 ]} ),//path5_second_i[20:0]
	 .data_in_q2			({{5{hour_out_q2[0 ][15]}},hour_out_q2[0 ]} ),//path5_second_q[20:0]
    //.data_in_i1			( path5_first_i[20:0]  ),//
	//.data_in_q1			( path5_first_q[20:0]  ),//
	//.data_in_i2			( path5_second_i[20:0] ),//
	//.data_in_q2			( path5_second_q[20:0] ),//
	
	.data_out_i1		(inter1_dini),
	.data_out_i2		(inter2_dini),
	.data_out_q1		(inter1_dinq),
	.data_out_q2		(inter2_dinq)
);
*/
//******************************************************************
amp_2ch_v01 amp_2ch_v01_inst_ch1 (
  .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (inter1_dini        ),// input wire [15 : 0] din_i0
  .din_q0       (inter1_dinq        ),// input wire [15 : 0] din_q0
  .clk          (userclk            ),// input wire clk
  .dout_i0      (amp_dout_i1        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q1        ) // output wire [15 : 0] dout_q0
);
amp_2ch_v01 amp_2ch_v01_inst_ch2 (
  .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (inter2_dini        ),// input wire [15 : 0] din_i0
  .din_q0       (inter2_dinq       ),// input wire [15 : 0] din_q0
  .clk          (userclk            ),// input wire clk
  .dout_i0      (amp_dout_i2        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q2        ) // output wire [15 : 0] dout_q0
);
//******************************************************************
Freqoffest_2ch_v01 Freqoffest_2ch_v01_inst (
  .difm_sel         (1'b1           ),// input wire [0 : 0] difm_sel
  .din_i0           (amp_dout_i1    ),// input wire [15 : 0] din_i0
  .din_i1           (amp_dout_i2    ),// input wire [15 : 0] din_i1
  .din_q0           (amp_dout_q1    ),// input wire [15 : 0] din_q0
  .din_q1           (amp_dout_q2    ),// input wire [15 : 0] din_q1
  .fr               (fr_word        ),// input wire [31 : 0] fr
  .vin              (1'b1           ),// input wire [0 : 0] vin
  .clk              (userclk        ),// input wire clk
  .iout0            (freqoffest_i1  ),// output wire [15 : 0] iout0
  .iout1            (freqoffest_i2  ),// output wire [15 : 0] iout1
  .qout0            (freqoffest_q1  ),// output wire [15 : 0] qout0
  .qout1            (freqoffest_q2  ),// output wire [15 : 0] qout1
  .vout             (               ),// output wire [0 : 0] vout
  .dds_i0           (               ),// output wire [15 : 0] dds_i0
  .dds_i1           (               ),// output wire [15 : 0] dds_i1
  .dds_q0           (               ),// output wire [15 : 0] dds_q0
  .dds_q1           (               ) // output wire [15 : 0] dds_q1
);
//******************************************************************
add_noise add_noise_inst_i1 (
  .A            (freqoffest_i1           ),// input wire [15 : 0] A
  .B            (noise_data_i1           ),// input wire [15 : 0] B
  .CLK          (userclk                 ),// input wire CLK
  .S            (add_data_i1             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_q1 (
  .A            (freqoffest_q1           ),// input wire [15 : 0] A
  .B            (noise_data_q1           ),// input wire [15 : 0] B
  .CLK          (userclk                 ),// input wire CLK
  .S            (add_data_q1             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_i2 (
  .A            (freqoffest_i2           ),// input wire [15 : 0] A
  .B            (noise_data_i2           ),// input wire [15 : 0] B
  .CLK          (userclk                 ),// input wire CLK
  .S            (add_data_i2             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_q2 (
  .A            (freqoffest_q2           ),// input wire [15 : 0] A
  .B            (noise_data_q2           ),// input wire [15 : 0] B
  .CLK          (userclk                 ),// input wire CLK
  .S            (add_data_q2             ) // output wire [16 : 0] S
);
//******************************************************************
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        all_data_i1   <= 0       ;
        all_data_q1   <= 0       ;
        all_data_i2   <= 0       ;
        all_data_q2   <= 0       ;
    end
    else if(noise_en == 1'b1) begin
        all_data_i1   <= add_data_i1[16:1]       ;
        all_data_q1   <= add_data_q1[16:1]       ;
        all_data_i2   <= add_data_i2[16:1]       ;
        all_data_q2   <= add_data_q2[16:1]       ;
    end
    else begin
        all_data_i1   <= freqoffest_i1;
        all_data_q1   <= freqoffest_q1;
        all_data_i2   <= freqoffest_i2;
        all_data_q2   <= freqoffest_q2;
    end
end
//******************************************************************
always @ (posedge userclk) begin
    all_data_i1_full <= {all_data_i1[13:0],2'b0};//这个根据功率定
    all_data_q1_full <= {all_data_q1[13:0],2'b0};//这个根据功率定
    all_data_i2_full <= {all_data_i2[13:0],2'b0};//这个根据功率定
    all_data_q2_full <= {all_data_q2[13:0],2'b0};//这个根据功率定
end
//******************************************************************
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin
		data_out_i 	<= 0;
		data_out_q 	<= 0;
	end
	else begin
		data_out_i		<= {all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full,all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full};
		data_out_q		<= {all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full,all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full};
	end
end















endmodule