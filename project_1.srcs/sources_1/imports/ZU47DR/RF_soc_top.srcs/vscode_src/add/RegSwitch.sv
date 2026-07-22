`timescale 1ns/100ps
//此处进行鞠存器表映射

module RegSwitch (
    input wire clk,
    input rst,
    input local_clk,
    input local_wrcs  ,
    input local_wren  ,
    input [19:0]local_wradd   ,
    input [31:0]local_wrdat   ,





    if_logic_port.o1 sp_para,
    general_ch.o1 wave1,wave2,wave3,wave4,wave5,wave6,wave7,wave8

);
logic rst1;
   BUFG BUFG_inst (
      .O(rst1), // 1-bit output: Clock output
      .I(rst)  // 1-bit input: Clock input
   );

if_user_reg reg1();
if_user_reg reg2();
if_user_reg reg3();
(*MARK_DEBUG="true"*)logic  [31:0] r1_wirte_reg1;
reg_cdc_top u_reg_cdc_top(
    rst1      ,
    clk     ,//ad时钟
    rst1     ,//local 复位
    local_clk     ,
    local_wrcs  ,
    local_wren  ,
    local_wradd   ,
    local_wrdat   ,

    reg1,
    reg2,
    reg3



);
 //=======================================================================//
always_comb begin  
    sp_para.noise_fr_word   =reg1.write_reg1[624];//624  0
    sp_para.noise_choose    =reg1.write_reg1[625][0];//625
    sp_para.noise_en        =reg1.write_reg1[626][0];//626
    sp_para.choose_bw       =reg1.write_reg1[627][1:0];//627
    sp_para.amp_freq_noise  =reg1.write_reg1[628][11:0];//628
    sp_para.noise_en_ch1    =reg1.write_reg1[587][0];//587
    sp_para.noise_en_ch2    =reg1.write_reg1[842][0];//842
    sp_para.noise_en_ch3    =reg2.write_reg1[194][0];//194    reg2
    sp_para.noise_en_ch4    =reg2.write_reg1[450][0];//450    reg2
    sp_para.noise_en_ch5    =reg2.write_reg1[706][0];//706    reg2
    sp_para.noise_en_ch6    =reg2.write_reg1[962][0];//962    reg2
    sp_para.noise_en_ch7    =reg3.write_reg1[194][0];//194    reg3
    sp_para.noise_en_ch8    =reg3.write_reg1[450][0];//450    reg3






    r1_wirte_reg1=reg1.write_reg1[0];
end
 integer             ch1_para   = 0;
always_comb begin  
    for(ch1_para = 0;ch1_para < 36;ch1_para = ch1_para + 1)begin
			
        wave1.delay_param_ch[ch1_para]	=    reg1.write_reg1[21 + ch1_para*16][13:0];
        wave1.fade_freq_1_ch[ch1_para]	=    reg1.write_reg1[11 + ch1_para*16][31:0];
        wave1.fade_freq_2_ch[ch1_para]	=    reg1.write_reg1[12 + ch1_para*16][31:0];
        wave1.fade_freq_3_ch[ch1_para]	=    reg1.write_reg1[13 + ch1_para*16][31:0];
        wave1.fade_freq_4_ch[ch1_para]	=    reg1.write_reg1[14 + ch1_para*16][31:0];
        wave1.fade_freq_5_ch[ch1_para]	=    reg1.write_reg1[15 + ch1_para*16][31:0];
        wave1.fade_freq_6_ch[ch1_para]	=    reg1.write_reg1[16 + ch1_para*16][31:0];
        wave1.fade_freq_7_ch[ch1_para]	=    reg1.write_reg1[17 + ch1_para*16][31:0];
        wave1.fade_freq_8_ch[ch1_para]	=    reg1.write_reg1[18 + ch1_para*16][31:0];
        wave1.fade_freq_9_ch[ch1_para]	=    reg1.write_reg1[19 + ch1_para*16][31:0];
        wave1.fade_freq_10_ch[ch1_para]   =  reg1.write_reg1[20 + ch1_para*16][31:0];//控莱斯
        wave1.sel_fade_ch[ch1_para]	    =    reg1.write_reg1[26 + ch1_para*16][2:0];//586
        wave1.amp_path_ch[ch1_para]	    =    reg1.write_reg1[22 + ch1_para*16][11:0];
        wave1.los_k_param_ch[ch1_para]	=    reg1.write_reg1[23 + ch1_para*16][15:0];
        wave1.sel_fade_etc_ch[ch1_para]   =  reg1.write_reg1[24 + ch1_para*16][0];
        wave1.sel_fade_guss_ch[ch1_para]  =  reg1.write_reg1[25 + ch1_para*16][0];

    end
    wave1.fr_word_ch 		=	 reg1.write_reg1[8][31:0];//频偏部分的频率控制字= reg1.write_reg1[][];通道的
    wave1.amp_freq_ch 		=	 reg1.write_reg1[9][15:0]; //频偏部分的幅度控制字，通道的
end
/*
integer ch2_para=0;
always_comb begin  
    for(ch2_para = 0;ch2_para < 12;ch2_para = ch2_para + 1)begin
		wave2.delay_param_ch[ch2_para]     = reg1.write_reg1[660 + ch2_para*16][13:0];
		wave2.fade_freq_1_ch[ch2_para]     = reg1.write_reg1[650 + ch2_para*16][31:0];
		wave2.fade_freq_2_ch[ch2_para]     = reg1.write_reg1[651 + ch2_para*16][31:0];
		wave2.fade_freq_3_ch[ch2_para]     = reg1.write_reg1[652 + ch2_para*16][31:0];
		wave2.fade_freq_4_ch[ch2_para]     = reg1.write_reg1[653 + ch2_para*16][31:0];
		wave2.fade_freq_5_ch[ch2_para]     = reg1.write_reg1[654 + ch2_para*16][31:0];
		wave2.fade_freq_6_ch[ch2_para]     = reg1.write_reg1[655 + ch2_para*16][31:0];
		wave2.fade_freq_7_ch[ch2_para]     = reg1.write_reg1[656 + ch2_para*16][31:0];
		wave2.fade_freq_8_ch[ch2_para]     = reg1.write_reg1[657 + ch2_para*16][31:0];
		wave2.fade_freq_9_ch[ch2_para]     = reg1.write_reg1[658 + ch2_para*16][31:0];
		wave2.fade_freq_10_ch[ch2_para]    = reg1.write_reg1[659 + ch2_para*16][31:0];
		wave2.sel_fade_ch[ch2_para]     	  = reg1.write_reg1[665 + ch2_para*16][2:0];//841
		wave2.amp_path_ch[ch2_para]     	  = reg1.write_reg1[661 + ch2_para*16][11:0];
		wave2.los_k_param_ch[ch2_para]     = reg1.write_reg1[662 + ch2_para*16][15:0];
		wave2.sel_fade_etc_ch[ch2_para]    = reg1.write_reg1[663 + ch2_para*16][0];
		wave2.sel_fade_guss_ch[ch2_para]   = reg1.write_reg1[664 + ch2_para*16][0];
	end
    wave2.fr_word_ch 		=	  reg1.write_reg1[648][31:0];
    wave2.amp_freq_ch 		=	  reg1.write_reg1[649][15:0];
end
integer ch3_para=0;
always_comb begin  
   for(ch3_para = 0;ch3_para < 12;ch3_para = ch3_para + 1)begin
		wave3.fade_freq_1_ch[ch3_para]     = reg2.write_reg1[2 + ch3_para*16][31:0];
		wave3.fade_freq_2_ch[ch3_para]     = reg2.write_reg1[3 + ch3_para*16][31:0];
		wave3.fade_freq_3_ch[ch3_para]     = reg2.write_reg1[4 + ch3_para*16][31:0];
		wave3.fade_freq_4_ch[ch3_para]     = reg2.write_reg1[5 + ch3_para*16][31:0];
		wave3.fade_freq_5_ch[ch3_para]     = reg2.write_reg1[6 + ch3_para*16][31:0];
		wave3.fade_freq_6_ch[ch3_para]     = reg2.write_reg1[7 + ch3_para*16][31:0];
		wave3.fade_freq_7_ch[ch3_para]     = reg2.write_reg1[8 + ch3_para*16][31:0];
		wave3.fade_freq_8_ch[ch3_para]     = reg2.write_reg1[9 + ch3_para*16][31:0];
		wave3.fade_freq_9_ch[ch3_para]     = reg2.write_reg1[10 + ch3_para*16][31:0];
		wave3.fade_freq_10_ch[ch3_para]    = reg2.write_reg1[11 + ch3_para*16][31:0];
		wave3.delay_param_ch[ch3_para]     = reg2.write_reg1[12 + ch3_para*16][13:0];
		wave3.amp_path_ch[ch3_para]        = reg2.write_reg1[13 + ch3_para*16][11:0];
		wave3.los_k_param_ch[ch3_para]     = reg2.write_reg1[14 + ch3_para*16][15:0];
		wave3.sel_fade_etc_ch[ch3_para]    = reg2.write_reg1[15 + ch3_para*16][0];
		wave3.sel_fade_guss_ch[ch3_para]   = reg2.write_reg1[16 + ch3_para*16][0];
		wave3.sel_fade_ch[ch3_para]        = reg2.write_reg1[17 + ch3_para*16][2:0];
	end
    wave3.fr_word_ch 		=	 reg2.write_reg1[0][31:0];
    wave3.amp_freq_ch 		=	 reg2.write_reg1[1][15:0];
end
integer ch4_para=0;
always_comb begin  
    for(ch4_para = 0;ch4_para < 12;ch4_para = ch4_para + 1)begin
		wave4.fade_freq_1_ch[ch4_para]     <= reg2.write_reg1[258 + ch4_para*16][31:0];
		wave4.fade_freq_2_ch[ch4_para]     <= reg2.write_reg1[259 + ch4_para*16][31:0];
		wave4.fade_freq_3_ch[ch4_para]     <= reg2.write_reg1[260 + ch4_para*16][31:0];
		wave4.fade_freq_4_ch[ch4_para]     <= reg2.write_reg1[261 + ch4_para*16][31:0];
		wave4.fade_freq_5_ch[ch4_para]     <= reg2.write_reg1[262 + ch4_para*16][31:0];
		wave4.fade_freq_6_ch[ch4_para]     <= reg2.write_reg1[263 + ch4_para*16][31:0];
		wave4.fade_freq_7_ch[ch4_para]     <= reg2.write_reg1[264 + ch4_para*16][31:0];
		wave4.fade_freq_8_ch[ch4_para]     <= reg2.write_reg1[265 + ch4_para*16][31:0];
		wave4.fade_freq_9_ch[ch4_para]     <= reg2.write_reg1[266 + ch4_para*16][31:0];
		wave4.fade_freq_10_ch[ch4_para]    <= reg2.write_reg1[267 + ch4_para*16][31:0];
		wave4.delay_param_ch[ch4_para]     <= reg2.write_reg1[268 + ch4_para*16][13:0];
		wave4.amp_path_ch[ch4_para]     	  <= reg2.write_reg1[269 + ch4_para*16][11:0];
		wave4.los_k_param_ch[ch4_para]     <= reg2.write_reg1[270 + ch4_para*16][15:0];
		wave4.sel_fade_etc_ch[ch4_para]    <= reg2.write_reg1[271 + ch4_para*16][0];
		wave4.sel_fade_guss_ch[ch4_para]   <= reg2.write_reg1[272 + ch4_para*16][0];
		wave4.sel_fade_ch[ch4_para]     	  <= reg2.write_reg1[273 + ch4_para*16][2:0];//449
	end
            wave4.fr_word_ch 		=reg2.write_reg1[256][31:0];
            wave4.amp_freq_ch 		=reg2.write_reg1[257][15:0];
end
integer ch5_para=0;
always_comb begin  
    
end
integer ch6_para=0;
always_comb begin  
    
end
integer ch7_para=0;
always_comb begin  
    
end
integer ch8_para=0;
always_comb begin  
    
end
*/
    
endmodule