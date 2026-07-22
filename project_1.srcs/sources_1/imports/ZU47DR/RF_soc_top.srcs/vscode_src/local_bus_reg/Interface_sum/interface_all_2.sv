interface Multipath_para_2//一个径共31个参数
#( 
        parameter mult_road = 64 
)();

    logic [13 :0]		delay_param_ch	 [mult_road-1:0]	 		;//相对时延
    logic [11 :0]		amp_path_ch	     [mult_road-1:0]	 		;//相对功率

modport i1 (

   input	delay_param_ch	  		,
   input	amp_path_ch	      		 

);
modport o1 (
   output	delay_param_ch	  		,
   output	amp_path_ch	      		 

);

endinterface : Multipath_para_2


interface naka_param
#( 
        parameter CHANNEL = 1 
)();
    logic [31 :0]		fr1  		;//频率控制字
    logic [31 :0]		fr2  		;
    logic [31 :0]		fr3  		;
    logic [31 :0]		fr4  		;
    logic [31 :0]		fr5  		;
    logic [31 :0]		fr6  		;
    logic [31 :0]		fr7  		;
    logic [31 :0]		fr8  		;
    logic [31 :0]		fr9  		;
    logic [31 :0]		fr10 		;

    logic [15 :0]		amp1   	 		;
    logic [15 :0]		amp2   	 		;
    logic [15 :0]		amp3   	 		;
    logic [15 :0]		amp4   	 		;
    logic [15 :0]		amp5   	 		;
    logic [15 :0]		amp6   	 		;
    logic [15 :0]		amp7   	 		;
    logic [15 :0]		amp8   	 		;
    logic [15 :0]		amp9   	 		;
    logic [15 :0]		amp10  	 		;
    logic [15 :0]		amp11  	 		;
    logic [15 :0]		amp12  	 		;
    logic [15 :0]		amp13  	 		;
    logic [15 :0]		amp14  	 		;
    logic [15 :0]		amp15  	 		;
    logic [15 :0]		amp16  	 		;
    logic [15 :0]		amp17  	 		;
    logic [15 :0]		amp18  	 		;


    logic [15 :0]		los_k	         	 		;
    logic [3:0]      naka_data_sel  	   ;
    logic            fade_choose    	      ;


    modport i1 (

   input	fr1   		,
   input	fr2   		,
   input	fr3   		,
   input	fr4   		,
   input	fr5   		,
   input	fr6   		,
   input	fr7   		,
   input	fr8   		,
   input	fr9   		,
   input	fr10   		,

   input	amp1   		,
   input	amp2   		,
   input	amp3   		,
   input	amp4   		,
   input	amp5   		,
   input	amp6   		,
   input	amp7   		,
   input	amp8   		,
   input	amp9   		,
   input	amp10  		,
   input	amp11  		,
   input	amp12  		,
   input	amp13  		,
   input	amp14  		,
   input	amp15  		,
   input	amp16  		,
   input	amp17  		,
   input	amp18  		,

   input	los_k	 ,
   input naka_data_sel,
   input fade_choose     
);
modport o1 (

   output	fr1   		,
   output	fr2   		,
   output	fr3   		,
   output	fr4   		,
   output	fr5   		,
   output	fr6   		,
   output	fr7   		,
   output	fr8   		,
   output	fr9   		,
   output	fr10   		,

   output	amp1   		        ,
   output	amp2   		        ,
   output	amp3   		        ,
   output	amp4   		        ,
   output	amp5   		        ,
   output	amp6   		        ,
   output	amp7   		        ,
   output	amp8   		        ,
   output	amp9   		        ,
   output	amp10  		        ,
   output	amp11  		        ,
   output	amp12  		        ,
   output	amp13  		        ,
   output	amp14  		        ,
   output	amp15  		        ,
   output	amp16  		        ,
   output	amp17  		        ,
   output	amp18  		        ,

   output	los_k	 ,
   output naka_data_sel,
   output fade_choose     
);

endinterface : naka_param




interface multipath_select();


logic[7:0] 	i_path_ct_en_re			; 
logic [7:0]	i_path_enum_re		   [7:0];  
logic  		i_mult_valid_user_re	;

modport i1 (
input i_path_ct_en_re,
input i_path_enum_re,
input i_mult_valid_user_re
);

modport o1 (
output i_path_ct_en_re,
output i_path_enum_re,
output i_mult_valid_user_re
);









endinterface : multipath_select

interface RF_board_reg();

logic [7:0]    addr_rf     ;
logic [23:0]   fr_1        ;
logic [23:0]   fr_2        ; 
logic [23:0]   wk_ste      ;
logic [31:0]   trx_ste  ;
logic [15:0]   tx_atten    ;
logic [15:0]   rx_atten    ;
logic   [15:0] rx_agc      ;
logic [7:0]    state_ask   ;
logic          ref_switch  ;
logic          wr_ena      ;
logic          wr_add      ;

logic [23:0]fed_bk1     ;
logic [15:0]fed_bk2     ;


modport i1 (
input addr_rf     ,
input fr_1        ,
input fr_2        ,
input wk_ste      ,
input trx_ste,
input tx_atten    ,
input rx_atten    ,
input rx_agc      ,
input state_ask   ,
input ref_switch  ,
input wr_ena      ,
input wr_add      ,

output  fed_bk1,
output  fed_bk2
);

modport o1 (
output addr_rf     ,
output fr_1        ,
output fr_2        ,
output wk_ste      ,
output trx_ste,
output tx_atten    ,
output rx_atten    ,
output rx_agc      ,
output state_ask   ,
output ref_switch  ,
output wr_ena      ,
output wr_add      ,

input  fed_bk1,
input  fed_bk2
);











endinterface : RF_board_reg