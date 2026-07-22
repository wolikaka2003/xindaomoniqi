interface if_user_reg(//负责管理寄存器
    

);
logic [31:0]write_reg1[1023:0];
logic  [31:0]read_reg1;
modport s1 (
input write_reg1,
output read_reg1
);

modport m1(
output write_reg1,
input read_reg1




);


endinterface : if_user_reg

interface general_ch
#( 
    parameter mult_road =  36
)();//通道的通用参数接口 240015 8通道都有

    logic [13 :0]		delay_param_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_1_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_2_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_3_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_4_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_5_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_6_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_7_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_8_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_9_ch	 [mult_road-1:0]	 		;
    logic [31 :0]		fade_freq_10_ch  [mult_road-1:0]	 		;
    logic [2  :0]		sel_fade_ch	     [mult_road-1:0]	 		;
    logic [11 :0]		amp_path_ch	     [mult_road-1:0]	 		;
    logic [15 :0]		los_k_param_ch	 [mult_road-1:0]	 		;
    logic               sel_fade_etc_ch  [mult_road-1:0]            ;
    logic               sel_fade_guss_ch [mult_road-1:0]            ;
    logic [31 :0]       fr_word_ch		=0				            ;           //频偏部分的频率控制字,通道的
    logic [15 :0]	    amp_freq_ch		=0			                ;           //频偏部分的幅值控制字,通道的


    modport o1 (
        output  	    delay_param_ch	     		,
        output  	    fade_freq_1_ch	     		,
        output  	    fade_freq_2_ch	     		,
        output  	    fade_freq_3_ch	     		,
        output  	    fade_freq_4_ch	     		,
        output  	    fade_freq_5_ch	     		,
        output  	    fade_freq_6_ch	     		,
        output  	    fade_freq_7_ch	     		,
        output  	    fade_freq_8_ch	     		,
        output  	    fade_freq_9_ch	     		,
        output  	    fade_freq_10_ch      		,
        output  	    sel_fade_ch	         		,
        output  	    amp_path_ch	         		,
        output  	    los_k_param_ch	     		,
        output          sel_fade_etc_ch             ,
        output          sel_fade_guss_ch            ,
        output          fr_word_ch					,            
        output          amp_freq_ch					             
    );

        modport i1 (
        input  	    delay_param_ch	     		,
        input  	    fade_freq_1_ch	     		,
        input  	    fade_freq_2_ch	     		,
        input  	    fade_freq_3_ch	     		,
        input  	    fade_freq_4_ch	     		,
        input  	    fade_freq_5_ch	     		,
        input  	    fade_freq_6_ch	     		,
        input  	    fade_freq_7_ch	     		,
        input  	    fade_freq_8_ch	     		,
        input  	    fade_freq_9_ch	     		,
        input  	    fade_freq_10_ch      		,
        input  	    sel_fade_ch	         		,
        input  	    amp_path_ch	         		,
        input  	    los_k_param_ch	     		,
        input        sel_fade_etc_ch             ,
        input        sel_fade_guss_ch            ,
        input        fr_word_ch					,            
        input         amp_freq_ch					             
    );


endinterface : general_ch


interface if_logic_port();//特殊参数

           logic   [31:0]   noise_fr_word        =0        ;         
           logic            noise_choose         =0        ;
           logic            noise_en             =0        ;
           logic    [1:0]   choose_bw            =0        ;
           logic    [11:0]  amp_freq_noise       =0        ;
           logic            noise_en_ch1         =0        ;
           logic            noise_en_ch2         =0        ;
           logic            noise_en_ch3         =0        ;
           logic            noise_en_ch4         =0        ;
           logic            noise_en_ch5         =0        ;
           logic            noise_en_ch6         =0        ;
           logic            noise_en_ch7         =0        ;
           logic            noise_en_ch8         =0        ;

        

    modport i1 (

        input          noise_fr_word                ,         
        input               noise_choose                 ,
        input               noise_en                     ,
        input           choose_bw                    ,
        input          amp_freq_noise               ,
        input               noise_en_ch1                 ,
        input               noise_en_ch2                 ,
        input               noise_en_ch3                 ,
        input               noise_en_ch4                 ,
        input               noise_en_ch5                 ,
        input               noise_en_ch6                 ,
        input               noise_en_ch7                 ,
        input               noise_en_ch8                  

    );
        modport o1 (

        output          noise_fr_word                ,         
        output               noise_choose            ,
        output               noise_en                ,
        output           choose_bw                   ,
        output          amp_freq_noise               ,
        output               noise_en_ch1                 ,
        output               noise_en_ch2                 ,
        output               noise_en_ch3                 ,
        output               noise_en_ch4                 ,
        output               noise_en_ch5                 ,
        output               noise_en_ch6                 ,
        output               noise_en_ch7                 ,
        output               noise_en_ch8                  

    );
    



 
	


endinterface : if_logic_port



interface data_buff_num
#( 
    parameter PATH_NUM = 36 
)
(
     
);
  logic signed  [15:0] data_buff[PATH_NUM-1:0]   ;
   //[PATH_NUM-1:0]
    
modport i1 (
input data_buff 
 
);
modport o1 (
output data_buff 
 
);

endinterface : data_buff_num

interface mult_path_data
#( 
    parameter PATH_NUM = 64 
)
();
    logic  [15:0]  data_i_real[PATH_NUM-1:0];//1通道的1i
    logic signed  [21:0]add1_data_i_div64[PATH_NUM/64-1:0];


    modport i1 (
        input data_i_real ,
        output add1_data_i_div64
    
    );

        modport o1 (
        output data_i_real ,
        input add1_data_i_div64
    
    );


endinterface : mult_path_data


interface OneIQNum//1路(并行)iq的
#( 
    parameter  PATH_NUM = 64 
)(

);
    logic [15:0]data_i[PATH_NUM-1:0];
    logic [15:0]data_q[PATH_NUM-1:0];
    modport i1 (
    input data_i,
    input data_q
    );

    modport o1 (
    output data_i,
    output data_q
    );



endinterface : OneIQNum

interface OneADC// 
#( 
    parameter  PATH_NUM = 64 
)(

);
    logic [15:0]data_i ;
    logic [15:0]data_q ;
    modport i1 (
    input data_i,
    input data_q
    );

    modport o1 (
    output data_i,
    output data_q
    );



endinterface : OneADC

interface ADC8// 
(

);
    logic [15:0]data_i[7:0] ;
    logic [15:0]data_q[7:0] ;
    modport i1 (
    input data_i,
    input data_q
    );

    modport o1 (
    output data_i,
    output data_q
    );



endinterface : ADC8

interface Multipath_para
#( 
        parameter mult_road = 64 
)();
logic [7:0]multi_path_aen;//是否启用多径
    logic [13 :0]		delay_param_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_1_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_2_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_3_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_4_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_5_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_6_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_7_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_8_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_9_ch	 [mult_road-1:0]	 		;
    // logic [31 :0]		fade_freq_10_ch  [mult_road-1:0]	 		;
    // logic [2  :0]		sel_fade_ch	     [mult_road-1:0]	 		;
    logic [11 :0]		amp_path_ch	     [mult_road-1:0]	 		;
    // logic [15 :0]		los_k_param_ch	 [mult_road-1:0]	 		;
    // logic               sel_fade_etc_ch  [mult_road-1:0]            ;
    // logic               sel_fade_guss_ch [mult_road-1:0]            ;


modport i1 (
    input delay_param_ch	,
    // input fade_freq_1_ch	,
    // input fade_freq_2_ch	,
    // input fade_freq_3_ch	,
    // input fade_freq_4_ch	,
    // input fade_freq_5_ch	,
    // input fade_freq_6_ch	,
    // input fade_freq_7_ch	,
    // input fade_freq_8_ch	,
    // input fade_freq_9_ch	,
    // input fade_freq_10_ch ,
    // input sel_fade_ch	    ,
    input amp_path_ch	    ,
    // input los_k_param_ch	,
    // input sel_fade_etc_ch ,
    // input sel_fade_guss_ch,
    input multi_path_aen
);
modport o1 (
    output delay_param_ch	,
    // output fade_freq_1_ch	,
    // output fade_freq_2_ch	,
    // output fade_freq_3_ch	,
    // output fade_freq_4_ch	,
    // output fade_freq_5_ch	,
    // output fade_freq_6_ch	,
    // output fade_freq_7_ch	,
    // output fade_freq_8_ch	,
    // output fade_freq_9_ch	,
    // output fade_freq_10_ch ,
    // output sel_fade_ch	    ,
    output amp_path_ch	    ,
    // output los_k_param_ch	,
    // output sel_fade_etc_ch ,
    // output sel_fade_guss_ch,
    output multi_path_aen
);





endinterface : Multipath_para


interface C_para();

    logic [31 :0]       fr_word_ch[7:0]		 		;           //频偏部分的频率控制字,通道的
    logic [15 :0]	    amp_freq_ch[7:0]		 ;  

    logic [7:0]noise_en_ch;

    logic    [31:0]  noise_fr_word        =0        ;         
    logic            noise_choose         =0        ;
    logic            noise_en             =0        ;
    logic    [1:0]   choose_bw            =0        ;
   // logic    [11:0]  amp_freq_noise[7:0]       =0        ;
    logic    [11:0]  amp_freq_noise[7:0]               ;
    // logic            noise_en_ch1         =0        ;
    // logic            noise_en_ch2         =0        ;
    // logic            noise_en_ch3         =0        ;
    // logic            noise_en_ch4         =0        ;
    // logic            noise_en_ch5         =0        ;
    // logic            noise_en_ch6         =0        ;
    // logic            noise_en_ch7         =0        ;
    // logic            noise_en_ch8         =0        ;
    logic       pect_sel;
    logic [4:0] jam_sel ;
modport i1 (
    input fr_word_ch,
    input  amp_freq_ch,
    input noise_en_ch,
    input noise_fr_word  ,
    input noise_choose  , 
    input noise_en     ,  
    input choose_bw    ,  
    input amp_freq_noise ,
    input pect_sel,
    input jam_sel 
);

modport o1 (
    output fr_word_ch,
    output  amp_freq_ch,
    output  noise_en_ch,
    output  noise_fr_word  ,
    output  noise_choose  , 
    output  noise_en     ,  
    output  choose_bw    ,  
    output  amp_freq_noise ,
    output pect_sel,
    output jam_sel 
);

endinterface : C_para