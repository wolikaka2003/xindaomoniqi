`timescale 1ns/100ps
//此处进行鞠存器表映射 最新适配版  系统的先放一下  差多径数量分配、大时延

module RegSwitch_3 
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

    output logic [31:0] local_rddat ,
    output logic        local_rdvad ,
    input               local_rdcs  ,
    input               local_rden  ,
    input [31:0]        local_rdadd ,





    C_para.o1 sp_para,
    Multipath_para.o1 wave1   ,

    naka_param.o1 naka_p[7:0],
    //output logic rst1 

    output logic [3:0]top_data_sel,
    output logic [31:0]dds_fr,
    output logic [4:0]case8sel2,
    output logic  [7:0]v9pC_link0,
    output logic [19 : 0]code_delay   ,
    output logic [31 : 0]code_simtime ,
    output logic [0 : 0] code_en      ,
    output logic [0 : 0] code_polar    ,
    output logic [3:0]i_userdata_sel2[7:0],
    output logic [3 : 0] o_userdata_sel1[7:0]  ,




    multipath_select.o1 multipath_select_0 ,
    RF_board_reg.o1 rf_reg1[BOARD_NUM-1:0] ,

    output reg [31:0]rx_nco2_fr,

    output logic [11:0]amp_path1,
    output logic [11:0]amp_path2,
    output logic [11:0]amp_path3,
      output logic [11:0]amp_path4


);
reg [31:0]reg_100;
always @(posedge clk) reg_100<=reg1.write_reg1[100];
    
always @(posedge clk) begin
    if(rst1)
        rx_nco2_fr<='h40000000;
    else if(reg_100!=reg1.write_reg1[100])
        rx_nco2_fr<=reg1.write_reg1[100];
end
always_comb begin  
    top_data_sel=reg1.write_reg1[80];
    dds_fr=reg1.write_reg1[81];
    case8sel2=reg1.write_reg1[82];//精确时延
    v9pC_link0=reg1.write_reg1[83];//大时延通道选择

    code_delay  =reg1.write_reg1[84];
    code_simtime=reg1.write_reg1[85];
    code_en     =reg1.write_reg1[86];
    code_polar  =reg1.write_reg1[87];

    i_userdata_sel2[0]=reg1.write_reg1[64];
    i_userdata_sel2[1]=reg1.write_reg1[65];
    i_userdata_sel2[2]=reg1.write_reg1[66];
    i_userdata_sel2[3]=reg1.write_reg1[67];
    i_userdata_sel2[4]=reg1.write_reg1[68];
    i_userdata_sel2[5]=reg1.write_reg1[69];
    i_userdata_sel2[6]=reg1.write_reg1[70];
    i_userdata_sel2[7]=reg1.write_reg1[71];

    o_userdata_sel1[0]=reg1.write_reg1[72];
    o_userdata_sel1[1]=reg1.write_reg1[73];
    o_userdata_sel1[2]=reg1.write_reg1[74];
    o_userdata_sel1[3]=reg1.write_reg1[75];
    o_userdata_sel1[4]=reg1.write_reg1[76];
    o_userdata_sel1[5]=reg1.write_reg1[77];
    o_userdata_sel1[6]=reg1.write_reg1[78];
    o_userdata_sel1[7]=reg1.write_reg1[79];








    multipath_select_0.i_mult_valid_user_re =reg1.write_reg1[154][0];
    multipath_select_0.i_path_ct_en_re		=reg1.write_reg1[155][7:0];
    multipath_select_0.i_path_enum_re[0]		= reg1.write_reg1[156][7:0];
    multipath_select_0.i_path_enum_re[1]		=reg1.write_reg1[157][7:0];
    multipath_select_0.i_path_enum_re[2]		=reg1.write_reg1[158][7:0];
    multipath_select_0.i_path_enum_re[3]		=reg1.write_reg1[159][7:0];
    multipath_select_0.i_path_enum_re[4]		=reg1.write_reg1[160][7:0];
    multipath_select_0.i_path_enum_re[5]		=reg1.write_reg1[161][7:0];
    multipath_select_0.i_path_enum_re[6]		=reg1.write_reg1[162][7:0];
    multipath_select_0.i_path_enum_re[7]		=reg1.write_reg1[163][7:0]; 
     






end


if_user_reg reg1();
if_user_reg reg2();
if_user_reg reg3();
if_user_reg reg4();
 logic  [31:0] r1_wirte_reg1;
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
   .reg3( reg3  )          ,
   .reg4(reg4)



);
 //=======================================================================//
always_comb begin  
     sp_para.noise_en        =reg1.write_reg1[164][0];//626
     // sp_para.noise_choose    =reg1.write_reg1[165][0];//625--------------------------------------------
    
       sp_para.jam_sel=reg1.write_reg1[165][4:0];
   
    
    
    sp_para.noise_en_ch[0]    =reg1.write_reg1[166][0];//587
    sp_para.noise_en_ch[1]    =reg1.write_reg1[167][0];//842
    sp_para.noise_en_ch[2]    =reg1.write_reg1[168][0];//194    reg2
    sp_para.noise_en_ch[3]    =reg1.write_reg1[169][0];//450    reg2
    sp_para.noise_en_ch[4]    =reg1.write_reg1[170][0];//706    reg2
    sp_para.noise_en_ch[5]    =reg1.write_reg1[171][0];//962    reg2
    sp_para.noise_en_ch[6]    =reg1.write_reg1[172][0];//194    reg3
    sp_para.noise_en_ch[7]    =reg1.write_reg1[173][0];//450    reg3


    sp_para.amp_freq_noise[0]  =reg1.write_reg1[174][11:0];//628

    sp_para.noise_fr_word   =reg1.write_reg1[175];//624  0
    sp_para.choose_bw       =reg1.write_reg1[176][1:0];//627

    sp_para.amp_freq_noise[1]  =reg1.write_reg1[ 177][11:0];
    sp_para.amp_freq_noise[2]  =reg1.write_reg1[178 ][11:0];
    sp_para.amp_freq_noise[3]  =reg1.write_reg1[ 179][11:0];
    sp_para.amp_freq_noise[4]  =reg1.write_reg1[ 180][11:0];
    sp_para.amp_freq_noise[5]  =reg1.write_reg1[ 181][11:0];
    sp_para.amp_freq_noise[6]  =reg1.write_reg1[ 182][11:0];
    sp_para.amp_freq_noise[7]  =reg1.write_reg1[ 183][11:0];

    sp_para.pect_sel=reg1.write_reg1[165]==5;


    amp_path1    =reg1.write_reg1[ 184][11:0];
    amp_path2    =reg1.write_reg1[ 185][11:0];
    amp_path3    =reg1.write_reg1[ 186][11:0];
    amp_path4    =reg1.write_reg1[ 187][11:0];
    r1_wirte_reg1=reg1.write_reg1[0];
end
/*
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

        // wave1.delay_param_ch[ch1_para]	=    reg1.write_reg1[21  ][13:0];
        // wave1.fade_freq_1_ch[ch1_para]	=    reg1.write_reg1[11  ][31:0];
        // wave1.fade_freq_2_ch[ch1_para]	=    reg1.write_reg1[12  ][31:0];
        // wave1.fade_freq_3_ch[ch1_para]	=    reg1.write_reg1[13  ][31:0];
        // wave1.fade_freq_4_ch[ch1_para]	=    reg1.write_reg1[14  ][31:0];
        // wave1.fade_freq_5_ch[ch1_para]	=    reg1.write_reg1[15  ][31:0];
        // wave1.fade_freq_6_ch[ch1_para]	=    reg1.write_reg1[16  ][31:0];
        // wave1.fade_freq_7_ch[ch1_para]	=    reg1.write_reg1[17  ][31:0];
        // wave1.fade_freq_8_ch[ch1_para]	=    reg1.write_reg1[18  ][31:0];
        // wave1.fade_freq_9_ch[ch1_para]	=    reg1.write_reg1[19  ][31:0];
        // wave1.fade_freq_10_ch[ch1_para]   =  reg1.write_reg1[20  ][31:0];//控莱斯
        // wave1.sel_fade_ch[ch1_para]	    =    reg1.write_reg1[26  ][2:0];//586
        // wave1.amp_path_ch[ch1_para]	    =    reg1.write_reg1[22  ][11:0];
        // wave1.los_k_param_ch[ch1_para]	=    reg1.write_reg1[23  ][15:0];
        // wave1.sel_fade_etc_ch[ch1_para]   =  reg1.write_reg1[24  ][0];
        // wave1.sel_fade_guss_ch[ch1_para]  =  reg1.write_reg1[25  ][0];

    end
    
    
end
*/


always_comb begin  
    //for(sp_c=0;sp_c<8;sp_c=sp_c+1)begin
        sp_para.fr_word_ch[0] 		=	 reg1.write_reg1[113][31:0];//频偏部分的频率控制字= reg1.write_reg1[][];通道的
        sp_para.amp_freq_ch[0] 		=	 reg1.write_reg1[114][15:0]; //频偏部分的幅度控制字，通道的
    //end
        sp_para.fr_word_ch[1] 		=	 reg1.write_reg1[115][31:0];//110
        sp_para.amp_freq_ch[1] 		=	 reg1.write_reg1[116][15:0];//11C

        sp_para.fr_word_ch[2] 		=	 reg1.write_reg1[117][31:0];//120
        sp_para.amp_freq_ch[2] 		=	 reg1.write_reg1[118][15:0];//12C

        sp_para.fr_word_ch[3] 		=	 reg1.write_reg1[119][31:0];
        sp_para.amp_freq_ch[3] 		=	 reg1.write_reg1[120][15:0];

        sp_para.fr_word_ch[4] 		=	 reg1.write_reg1[121][31:0];
        sp_para.amp_freq_ch[4] 		=	 reg1.write_reg1[122][15:0];

        sp_para.fr_word_ch[5] 		=	 reg1.write_reg1[123][31:0];
        sp_para.amp_freq_ch[5] 		=	 reg1.write_reg1[124][15:0];

        sp_para.fr_word_ch[6] 		=	 reg1.write_reg1[125][31:0];
        sp_para.amp_freq_ch[6] 		=	 reg1.write_reg1[126][15:0];

        sp_para.fr_word_ch[7] 		=	 reg1.write_reg1[127][31:0];//170
        sp_para.amp_freq_ch[7] 		=	 reg1.write_reg1[128][15:0];//17C
end



//*========================== 多径 =================================*//
// 2048-属于reg3
 integer             ch1_para   = 0;
 parameter PATH_NUM1 = 64;
always_comb begin  
    for(ch1_para = 0;ch1_para < PATH_NUM1;ch1_para = ch1_para + 1)begin
			

        wave1.delay_param_ch	  [ch1_para]	=    reg3.write_reg1[0   +ch1_para*8] ;//2048
        wave1.amp_path_ch	      [ch1_para]	=    reg3.write_reg1[1   +ch1_para*8] ;


        
    end
    wave1.multi_path_aen=reg1.write_reg1[153];//0~7对应1～8通道是否启用多径
    
    
end


//控每通道莱斯
genvar e3;
generate
     for(e3=0;e3<8;e3=e3+1)begin : naka_all
 //integer              e3   ;
always_comb begin  
    //for( e3 = 0; e3 < 8; e3 =  e3 + 1)begin
		naka_p[ e3].naka_data_sel        =reg4.write_reg1[0    + e3*32][3:0];//3072
        naka_p[ e3].fade_choose          =reg4.write_reg1[ 1   + e3*32][0];
        naka_p[ e3].fr1              =reg4.write_reg1[ 2 + e3*32];
        naka_p[ e3].fr2              =reg4.write_reg1[ 3 + e3*32];
        naka_p[ e3].fr3              =reg4.write_reg1[ 4 + e3*32];
        naka_p[ e3].fr4              =reg4.write_reg1[ 5 + e3*32];
        naka_p[ e3].fr5              =reg4.write_reg1[ 6 + e3*32];
        naka_p[ e3].fr6              =reg4.write_reg1[ 7 + e3*32];
        naka_p[ e3].fr7              =reg4.write_reg1[ 8 + e3*32];
        naka_p[ e3].fr8              =reg4.write_reg1[ 9 + e3*32];
        naka_p[ e3].fr9             =reg4.write_reg1[ 10+ e3*32];  
        naka_p[ e3].fr10            =reg4.write_reg1[ 11+ e3*32];  
        naka_p[ e3].amp1            =reg4.write_reg1[ 12+ e3*32][15:0];  
        naka_p[ e3].amp2            =reg4.write_reg1[ 13+ e3*32][15:0];  
        naka_p[ e3].amp3            =reg4.write_reg1[ 14+ e3*32][15:0]; 
        naka_p[ e3].amp4            =reg4.write_reg1[15 + e3*32][15:0];  
        naka_p[ e3].amp5            =reg4.write_reg1[16 + e3*32][15:0];  
        naka_p[ e3].amp6            =reg4.write_reg1[17 + e3*32][15:0];  
        naka_p[ e3].amp7            =reg4.write_reg1[18 + e3*32][15:0];  
        naka_p[ e3].amp8            =reg4.write_reg1[19 + e3*32][15:0];  
        naka_p[ e3].amp9            =reg4.write_reg1[20 + e3*32][15:0];  
        naka_p[ e3].amp10           =reg4.write_reg1[21 + e3*32][15:0];  
        naka_p[ e3].amp11           =reg4.write_reg1[22 + e3*32][15:0];  
        naka_p[ e3].amp12           =reg4.write_reg1[23 + e3*32][15:0];  
        naka_p[ e3].amp13           =reg4.write_reg1[24 + e3*32][15:0];  
        naka_p[ e3].amp14           =reg4.write_reg1[25 + e3*32][15:0];  
        naka_p[ e3].amp15           =reg4.write_reg1[26 + e3*32][15:0];  
        naka_p[ e3].amp16           =reg4.write_reg1[27 + e3*32][15:0];  
        naka_p[ e3].amp17             =reg4.write_reg1[28 + e3*32][15:0];    
        naka_p[ e3].amp18        =reg4.write_reg1[29 + e3*32][15:0];  
        naka_p[ e3].los_k	     =reg4.write_reg1[30 + e3*32][15:0];  



    end
    
    
end
      
endgenerate



//RF REG
logic [31:0]wr_addr_rf,wr_addr_rf1;
logic           wr_en_rf    ,wr_en_rf1;
logic [31:0]    wr_data_rf  ,wr_data_rf1;
always @(posedge local_clk) begin
    wr_data_rf<=local_wrdat;
end
always @(posedge local_clk) begin
    if(local_rst)
        wr_addr_rf<=0;
    else if(local_wradd>=4096 & local_wren )begin
        wr_addr_rf<=local_wradd-4096;
        wr_en_rf<=1;
    end
    else
        wr_en_rf<=0;
end
integer i;
logic  [31:0]rfreg[1023:0] ;
logic [31:0]rfreg_read[512+20:0] ;
localparam  REG_NUM=1024 ;

logic vio_wr_en_rf;
logic [31 : 0] vio_wr_addr_rf;
logic [31 : 0] vio_wr_data_rf;
logic vio_switch_rfreg;
vio_test_RFspi vio_test_RFspi (
  .clk(local_clk),                // input wire clk
  .probe_out0(vio_wr_addr_rf),  // output wire [31 : 0] probe_out0
  .probe_out1(vio_wr_data_rf),  // output wire [31 : 0] probe_out1
  .probe_out2(vio_wr_en_rf),  // output wire [0 : 0] probe_out2
  .probe_out3(vio_switch_rfreg)  // output wire [0 : 0] probe_out3
);

always_comb begin  
    wr_addr_rf1=vio_switch_rfreg? vio_wr_addr_rf: wr_addr_rf;
    wr_en_rf1  =vio_switch_rfreg? vio_wr_en_rf    :wr_en_rf   ;
    wr_data_rf1=vio_switch_rfreg? vio_wr_data_rf  :wr_data_rf;
end
always_ff @( posedge local_clk ) begin  
    if(local_rst)
        for(i=0;i<REG_NUM;i=i+1)
            rfreg[i]<=0;
    else if(wr_en_rf1 )
        rfreg[wr_addr_rf1]<=wr_data_rf1;

end 
logic [31:0]addr_rd_sh;
assign addr_rd_sh=local_rdadd-4096;
    always@(posedge local_clk)begin
        if(local_rst)begin
            local_rddat              <= 0;
            local_rdvad              <= 1'b0;
        end
        else begin
            if(local_rdcs & local_rden)begin
				if(local_rdadd>=4096)begin
                local_rddat          <= rfreg_read[addr_rd_sh[31 : 0]];
                local_rdvad          <= 1'b1;
				end
				else begin 
					local_rddat<=0;//4096以下全是0
				    local_rdvad          <=1'b1;
				end
				
            end
            else begin
                local_rddat          <= local_rddat;
                local_rdvad          <= 1'b0;
            end
        end
    end

//适配寄存器表修改：每个板+‘d24偏移
localparam BOARD_NUM = 4;
localparam SINGLE_BIAS =24 ;
logic [7:0]c1_wk_st[BOARD_NUM-1:0]      ,c2_wk_st[BOARD_NUM-1:0];
logic [3:0]c1_trx_st[BOARD_NUM-1:0]     ,c2_trx_st[BOARD_NUM-1:0];
logic [7:0]c1_tx_atten[BOARD_NUM-1:0]   ,c2_tx_atten[BOARD_NUM-1:0];
logic [7:0]c1_rx_atten[BOARD_NUM-1:0]   ,c2_rx_atten[BOARD_NUM-1:0];
logic [7:0]c1_agc[BOARD_NUM-1:0]        ,c2_agc[BOARD_NUM-1:0];

genvar bd_n;
generate
    for(bd_n=0;bd_n<BOARD_NUM;bd_n=bd_n+1)begin : BD_C
        always_comb begin : SPIreg_value1 
            c1_wk_st[bd_n]    =rfreg[3 + SINGLE_BIAS*bd_n ];
            c2_wk_st[bd_n]    =rfreg[4 + SINGLE_BIAS*bd_n ];
            c1_trx_st[bd_n]   =rfreg[5 + SINGLE_BIAS*bd_n ];
            c2_trx_st[bd_n]   =rfreg[6 + SINGLE_BIAS*bd_n ];
            c1_tx_atten[bd_n] =rfreg[7 + SINGLE_BIAS*bd_n ];
            c2_tx_atten[bd_n] =rfreg[8 + SINGLE_BIAS*bd_n ];
            c1_rx_atten[bd_n] =rfreg[9 + SINGLE_BIAS*bd_n ];
            c2_rx_atten[bd_n] =rfreg[10+ SINGLE_BIAS*bd_n ];
            c1_agc[bd_n]      =rfreg[11+ SINGLE_BIAS*bd_n ];
            c2_agc[bd_n]      =rfreg[12+ SINGLE_BIAS*bd_n ];
        end
        always_comb begin : SPIreg_value2   
            rf_reg1[bd_n].wr_ena     =rfreg[0+ SINGLE_BIAS*bd_n ];
            rf_reg1[bd_n].fr_1       =rfreg[1+ SINGLE_BIAS*bd_n ][23:0];
            rf_reg1[bd_n].fr_2       =rfreg[2+ SINGLE_BIAS*bd_n ][23:0];
            rf_reg1[bd_n].wk_ste     = {c2_wk_st[bd_n],c1_wk_st[bd_n]} ;
            rf_reg1[bd_n].trx_ste    = {c2_trx_st[bd_n],c1_trx_st[bd_n]};
            rf_reg1[bd_n].tx_atten   = {c2_tx_atten[bd_n],c1_tx_atten[bd_n]};
            rf_reg1[bd_n].rx_atten   ={c2_rx_atten[bd_n],c1_rx_atten[bd_n]};
            rf_reg1[bd_n].rx_agc     ={c2_agc[bd_n],c1_agc[bd_n]};
            rf_reg1[bd_n].state_ask  =rfreg[13+ SINGLE_BIAS*bd_n ];
            rfreg_read[14+ SINGLE_BIAS*bd_n ]      =rf_reg1[bd_n].fed_bk1;
            rfreg_read[15+ SINGLE_BIAS*bd_n ]      =rf_reg1[bd_n].fed_bk2;
            rf_reg1[bd_n].ref_switch =rfreg[16+ SINGLE_BIAS*bd_n ];
            rf_reg1[bd_n].addr_rf    =rfreg[ 17+ SINGLE_BIAS*bd_n ];
        end








    end

integer lp_10;//读写自测
    always_comb begin : w_r_loop   //0x4000 +0x800
        for(lp_10=0;lp_10<10;lp_10=lp_10+1)
            rfreg_read[512+lp_10]=rfreg[512+lp_10];
    end


endgenerate




vio_rd_local vio_rd_local (
  .clk(local_clk),              // input wire clk
  .probe_in0(rfreg_read[14]),  // input wire [23 : 0] probe_in0
  .probe_in1(rfreg_read[15]),  // input wire [15 : 0] probe_in1
  .probe_in2(rfreg_read[14+24]),  // input wire [23 : 0] probe_in2
  .probe_in3(rfreg_read[15+24])  // input wire [15 : 0] probe_in3
);




endmodule