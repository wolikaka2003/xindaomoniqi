`timescale 1ns/100ps
//此处进行鞠存器表映射

module RegSwitch_2 
#( 
    parameter PATH_NUM = 36 ,
    parameter ALG_NUM = 8
)(
    input wire clk,
    input rst1,
    input local_rst,
    input       local_clk     ,
    input       local_wrcs    ,
    input       local_wren    ,
    input [19:0]local_wradd   ,
    input [31:0]local_wrdat   ,





    C_para.o1 sp_para,
    Multipath_para.o1 wave1   
    //output logic rst1 


);



if_user_reg reg1();
if_user_reg reg2();
if_user_reg reg3();
(*MARK_DEBUG="true"*)logic  [31:0] r1_wirte_reg1;
reg_cdc_top u_reg_cdc_top(
   .rst1        (rst1         )   ,
   .clk         (clk          )   ,//ad时钟
   .local_rst   (local_rst         )   ,//local 复位
   .local_clk   (local_clk    )   ,
   .local_wrcs  (local_wrcs   )   ,
   .local_wren  (local_wren   )   ,
   .local_wradd (local_wradd  )   ,
    .local_wrdat(local_wrdat  )   ,

   .reg1( reg1  )          ,
   .reg2( reg2  )          ,
   .reg3( reg3  )          



);
 //=======================================================================//
always_comb begin  
    sp_para.noise_fr_word   =reg1.write_reg1[624];//624  0
    sp_para.noise_choose    =reg1.write_reg1[625][0];//625
    sp_para.noise_en        =reg1.write_reg1[626][0];//626
    sp_para.choose_bw       =reg1.write_reg1[627][1:0];//627
    sp_para.amp_freq_noise  =reg1.write_reg1[628][11:0];//628
    sp_para.noise_en_ch[0]    =reg1.write_reg1[587][0];//587
    sp_para.noise_en_ch[1]    =reg1.write_reg1[842][0];//842
    sp_para.noise_en_ch[2]    =reg2.write_reg1[194][0];//194    reg2
    sp_para.noise_en_ch[3]    =reg2.write_reg1[450][0];//450    reg2
    sp_para.noise_en_ch[4]    =reg2.write_reg1[706][0];//706    reg2
    sp_para.noise_en_ch[5]    =reg2.write_reg1[962][0];//962    reg2
    sp_para.noise_en_ch[6]    =reg3.write_reg1[194][0];//194    reg3
    sp_para.noise_en_ch[7]    =reg3.write_reg1[450][0];//450    reg3






    r1_wirte_reg1=reg1.write_reg1[0];
end
 integer             ch1_para   = 0;
always_comb begin  
    for(ch1_para = 0;ch1_para < PATH_NUM;ch1_para = ch1_para + 1)begin
			
        // wave1.delay_param_ch[ch1_para]	=    reg1.write_reg1[21 + ch1_para*16][13:0];
        // wave1.fade_freq_1_ch[ch1_para]	=    reg1.write_reg1[11 + ch1_para*16][31:0];
        // wave1.fade_freq_2_ch[ch1_para]	=    reg1.write_reg1[12 + ch1_para*16][31:0];
        // wave1.fade_freq_3_ch[ch1_para]	=    reg1.write_reg1[13 + ch1_para*16][31:0];
        // wave1.fade_freq_4_ch[ch1_para]	=    reg1.write_reg1[14 + ch1_para*16][31:0];
        // wave1.fade_freq_5_ch[ch1_para]	=    reg1.write_reg1[15 + ch1_para*16][31:0];
        // wave1.fade_freq_6_ch[ch1_para]	=    reg1.write_reg1[16 + ch1_para*16][31:0];
        // wave1.fade_freq_7_ch[ch1_para]	=    reg1.write_reg1[17 + ch1_para*16][31:0];
        // wave1.fade_freq_8_ch[ch1_para]	=    reg1.write_reg1[18 + ch1_para*16][31:0];
        // wave1.fade_freq_9_ch[ch1_para]	=    reg1.write_reg1[19 + ch1_para*16][31:0];
        // wave1.fade_freq_10_ch[ch1_para]   =  reg1.write_reg1[20 + ch1_para*16][31:0];//控莱斯
        // wave1.sel_fade_ch[ch1_para]	    =    reg1.write_reg1[26 + ch1_para*16][2:0];//586
        // wave1.amp_path_ch[ch1_para]	    =    reg1.write_reg1[22 + ch1_para*16][11:0];
        // wave1.los_k_param_ch[ch1_para]	=    reg1.write_reg1[23 + ch1_para*16][15:0];
        // wave1.sel_fade_etc_ch[ch1_para]   =  reg1.write_reg1[24 + ch1_para*16][0];
        // wave1.sel_fade_guss_ch[ch1_para]  =  reg1.write_reg1[25 + ch1_para*16][0];

        wave1.delay_param_ch[ch1_para]	=    reg1.write_reg1[21  ][13:0];
        wave1.fade_freq_1_ch[ch1_para]	=    reg1.write_reg1[11  ][31:0];
        wave1.fade_freq_2_ch[ch1_para]	=    reg1.write_reg1[12  ][31:0];
        wave1.fade_freq_3_ch[ch1_para]	=    reg1.write_reg1[13  ][31:0];
        wave1.fade_freq_4_ch[ch1_para]	=    reg1.write_reg1[14  ][31:0];
        wave1.fade_freq_5_ch[ch1_para]	=    reg1.write_reg1[15  ][31:0];
        wave1.fade_freq_6_ch[ch1_para]	=    reg1.write_reg1[16  ][31:0];
        wave1.fade_freq_7_ch[ch1_para]	=    reg1.write_reg1[17  ][31:0];
        wave1.fade_freq_8_ch[ch1_para]	=    reg1.write_reg1[18  ][31:0];
        wave1.fade_freq_9_ch[ch1_para]	=    reg1.write_reg1[19  ][31:0];
        wave1.fade_freq_10_ch[ch1_para]   =  reg1.write_reg1[20  ][31:0];//控莱斯
        wave1.sel_fade_ch[ch1_para]	    =    reg1.write_reg1[26  ][2:0];//586
        wave1.amp_path_ch[ch1_para]	    =    reg1.write_reg1[22  ][11:0];
        wave1.los_k_param_ch[ch1_para]	=    reg1.write_reg1[23  ][15:0];
        wave1.sel_fade_etc_ch[ch1_para]   =  reg1.write_reg1[24  ][0];
        wave1.sel_fade_guss_ch[ch1_para]  =  reg1.write_reg1[25  ][0];

    end
    
    
end



always_comb begin  
    //for(sp_c=0;sp_c<8;sp_c=sp_c+1)begin
        sp_para.fr_word_ch[0] 		=	 reg1.write_reg1[8][31:0];//频偏部分的频率控制字= reg1.write_reg1[][];通道的
        sp_para.amp_freq_ch[0] 		=	 reg1.write_reg1[9][15:0]; //频偏部分的幅度控制字，通道的
    //end
        sp_para.fr_word_ch[1] 		=	 reg1.write_reg1[648][31:0];
        sp_para.amp_freq_ch[1] 		=	 reg1.write_reg1[649][15:0];

        sp_para.fr_word_ch[2] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[2] 		=	 reg1.write_reg1[9][15:0];

        sp_para.fr_word_ch[3] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[3] 		=	 reg1.write_reg1[9][15:0];

        sp_para.fr_word_ch[4] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[4] 		=	 reg1.write_reg1[9][15:0];

        sp_para.fr_word_ch[5] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[6] 		=	 reg1.write_reg1[9][15:0];

        sp_para.fr_word_ch[6] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[6] 		=	 reg1.write_reg1[9][15:0];

        sp_para.fr_word_ch[7] 		=	 reg1.write_reg1[8][31:0];
        sp_para.amp_freq_ch[7] 		=	 reg1.write_reg1[9][15:0];
end

    
endmodule