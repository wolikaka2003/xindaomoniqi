`timescale 1ns/1ps
//多径输出之后进行处理：幅度 多普勒 噪声
module dig_process 
#( 
    parameter PATH_NUM = 64
)(
    (*DONT_TOUCH="yes"*)input logic clk,
    (*DONT_TOUCH="yes"*)input logic rst,
    // input logic [PATH_NUM-1:0]ch_ready[8:1] ,
 
    //(*KEEP="true"*)OneADC.i1 r1[7:0],r2[7:0],//几路并行就开几个r 全8通道都要输入
OneIQNum.i1 use1,use2 ,
Multipath_para.i1 Multipath_para1,
OneIQNum.o1 out_1,out_2
 



);
/*
genvar k1;
generate 
    for(k1=0;k1<PATH_NUM;k1=k1+1)begin : PATH_GAVE//k1代表第几径
        always @(posedge clk) begin
            if(rst) begin
                use1.data_i[k1]<=0;
                use1.data_q[k1]<=0;
                use2.data_i[k1]<=0;
                use2.data_q[k1]<=0;
            end
            else  if(ch_ready[1][k1]) begin                   //1ad的1径
                use1.data_i[k1]<= r1[0].data_i ;//r1[0]代表输入的第一AD的第一路
                use1.data_q[k1]<= r1[0].data_q ;
                use2.data_i[k1]<= r2[0].data_i ;
                use2.data_q[k1]<= r2[0].data_q ;
            end
            else if(ch_ready[2][k1]) begin
                use1.data_i[k1]<= r1[1].data_i ;
                use1.data_q[k1]<= r1[1].data_q ;
                use2.data_i[k1]<= r2[1].data_i ;
                use2.data_q[k1]<= r2[1].data_q ;
                
            end
            else if(ch_ready[3][k1]) begin
                use1.data_i[k1]<= r1[2].data_i ;
                use1.data_q[k1]<= r1[2].data_q ;
                use2.data_i[k1]<= r2[2].data_i ;
                use2.data_q[k1]<= r2[2].data_q ;
            end
            else if(ch_ready[4][k1]) begin
                use1.data_i[k1]<= r1[3].data_i ;
                use1.data_q[k1]<= r1[3].data_q ;
                use2.data_i[k1]<= r2[3].data_i ;
                use2.data_q[k1]<= r2[3].data_q ;
            end
            else if(ch_ready[5][k1]) begin
                use1.data_i[k1]<= r1[4].data_i ;
                use1.data_q[k1]<= r1[4].data_q ;
                use2.data_i[k1]<= r2[4].data_i ;
                use2.data_q[k1]<= r2[4].data_q ;
            end
            else if(ch_ready[6][k1]) begin
                use1.data_i[k1]<= r1[5].data_i ;
                use1.data_q[k1]<= r1[5].data_q ;
                use2.data_i[k1]<= r2[5].data_i ;
                use2.data_q[k1]<= r2[5].data_q ;
            end
            else if(ch_ready[7][k1]) begin
                use1.data_i[k1]<= r1[6].data_i ;
                use1.data_q[k1]<= r1[6].data_q ;
                use2.data_i[k1]<= r2[6].data_i ;
                use2.data_q[k1]<= r2[6].data_q ;
            end
            else if(ch_ready[8][k1]) begin
                use1.data_i[k1]<= r1[7].data_i ;
                use1.data_q[k1]<= r1[7].data_q ;
                use2.data_i[k1]<= r2[7].data_i ;
                use2.data_q[k1]<= r2[7].data_q ;
            end
            else begin 
                use1.data_i[k1]<=0;
                use1.data_q[k1]<=0;
                use2.data_i[k1]<=0;
                use2.data_q[k1]<=0;
            end
        end
    end
endgenerate

*/

 logic [13:0]delay_param[PATH_NUM-1:0];
 logic [15:0]los_k_param[PATH_NUM-1:0];
 logic [31:0]fade_freq_1[PATH_NUM-1:0];
 logic [31:0]fade_freq_2[PATH_NUM-1:0];
 logic [31:0]fade_freq_3[PATH_NUM-1:0];
 logic [31:0]fade_freq_4[PATH_NUM-1:0];
 logic [31:0]fade_freq_5[PATH_NUM-1:0];
 logic [31:0]fade_freq_6[PATH_NUM-1:0];
 logic [31:0]fade_freq_7[PATH_NUM-1:0];
 logic [31:0]fade_freq_8[PATH_NUM-1:0];
 logic [31:0]fade_freq_9[PATH_NUM-1:0];
 logic [31:0]fade_freq_10[PATH_NUM-1:0];
 logic [0:0]sel_fade_etc[PATH_NUM-1:0];
 logic [0:0]sel_fade_guss[PATH_NUM-1:0];
 logic [2:0]sel_fade[PATH_NUM-1:0];
 logic [11:0]amp_path[PATH_NUM-1:0];


    logic [15:0]data_i1[PATH_NUM-1:0];
    logic [15:0]data_q1[PATH_NUM-1:0];
    logic [15:0]data_i2[PATH_NUM-1:0];
    logic [15:0]data_q2[PATH_NUM-1:0];


//多径衰落,36条径
genvar num_diam;
	generate
		for(num_diam = 0; num_diam < PATH_NUM; num_diam = num_diam + 1'b1)
			begin : Hour_delay
                always_ff @( posedge clk ) begin  
                    data_i1[num_diam]<=use1.data_i[num_diam];
                    data_i2[num_diam]<=use2.data_i[num_diam];

                    data_q1[num_diam]<=use1.data_q[num_diam];
                    data_q2[num_diam]<=use2.data_q[num_diam];
                end










			     hour_delay_channel hour_delay_channel_isnt(//小时延+功率调整
                    .userclk                (clk        ),
                    .userrst                (rst        ),
                    //信号输入端口
                    // .din_i1                 (use1.data_i[num_diam]         ),
                    // .din_q1                 (use1.data_q[num_diam]         ),
                    // .din_i2                 (use2.data_i[num_diam]         ),
                    // .din_q2                 (use2.data_q[num_diam]         ),
                    .din_i1                 (data_i1[num_diam]         ),
                    .din_q1                 (data_q1[num_diam]         ),
                    .din_i2                 (data_i2[num_diam]         ),
                    .din_q2                 (data_q2[num_diam]         ),
                    //参数输入口
                    .delay_param            (Multipath_para1.delay_param_ch[num_diam] ),//小时延的延迟参数
                    // .los_k_param            (Multipath_para1.los_k_param_ch[num_diam] ),//K参数
                    // .fade_freq_1            (Multipath_para1.fade_freq_1_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_2            (Multipath_para1.fade_freq_2_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_3            (Multipath_para1.fade_freq_3_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_4            (Multipath_para1.fade_freq_4_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_5            (Multipath_para1.fade_freq_5_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_6            (Multipath_para1.fade_freq_6_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_7            (Multipath_para1.fade_freq_7_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_8            (Multipath_para1.fade_freq_8_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_9            (Multipath_para1.fade_freq_9_ch[num_diam] ),//信道谱的频率参数
                    // .fade_freq_10           (Multipath_para1.fade_freq_10_ch[num_diam]),
                    // 
                    // .sel_fade_etc           (Multipath_para1.sel_fade_etc_ch[num_diam] ),//选择配置莱斯还是瑞丽
                    // .sel_fade_guss          (Multipath_para1.sel_fade_guss_ch[num_diam]),//选择高斯还是瑞丽和莱斯
                    // 
                    // .sel_fade               (Multipath_para1.sel_fade_ch[num_diam]    ),//选择是否衰落
                    .amp_path               (Multipath_para1.amp_path_ch[num_diam]    ),//过完高斯和Jake后的信号幅度值调整参数
                    //信号输出口
                    .dout_i1                (out_1.data_i[num_diam]  ),
                    .dout_q1                (out_1.data_q[num_diam]  ),
                    .dout_i2                (out_2.data_i[num_diam]  ),
                    .dout_q2                (out_2.data_q[num_diam]  )
                  );
			end
endgenerate


    
endmodule