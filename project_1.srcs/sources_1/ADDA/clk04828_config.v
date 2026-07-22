`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/06 09:51:32
// Design Name: 
// Module Name: clk04828_config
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



module clk04828_config(
    input	                        sys_clk		                      ,		
	input	                        sys_rst 	                      , 
	
	input							LMK_STATUS						  ,
	input							LMK_STATUS_LD2					  ,	
	output							LMK_RST					 		  ,
	output							LMK_CLKSEL0						  ,
	output							LMK_CLKSEL1						  ,
	output							LMK_SYNC						  ,
	
	output	                        clk04828_spi_sclk	              ,       	
	output	                        clk04828_spi_cs    	              ,
	inout							clk04828_spi_sdio

 
    );  


wire	clk04828_spi_miso	;
wire	clk04828_spi_mosi	;
wire	clk04828_inout_sel	;


vio_0 LMK_VIO (
  .clk(sys_clk),                // input wire clk
  .probe_in0(LMK_STATUS		),	// input wire [0 : 0] probe_in0
  .probe_in1(LMK_STATUS_LD2	),	// input wire [0 : 0] probe_in1
  .probe_out0(LMK_RST		),  // output wire [0 : 0] probe_out0
  .probe_out1(LMK_SYNC		),  // output wire [0 : 0] probe_out1
  .probe_out2(LMK_CLKSEL0	),  // output wire [0 : 0] probe_out2
  .probe_out3(LMK_CLKSEL1	)   // output wire [0 : 0] probe_out3
);

assign	clk04828_spi_sdio= clk04828_inout_sel ?clk04828_spi_miso:clk04828_spi_mosi;

//04824
	//assign	LMK_RST		=0	;
	//assign	LMK_CLKSEL0	=0	;
	//assign	LMK_CLKSEL1	=0	;
	//assign	LMK_SYNC	=0	;	//待�'�?
	

    parameter                       REG_LEN            =   'd24       ;  //发�?�寄存器数据宽度
    parameter	                      REG_NUM            =   'd137	    ;   //寄存器数
    reg      [REG_LEN-1:0]          spi_cfg_rom  [REG_NUM:0]          ;

//---------------------spi_cfg_rom format------------------------------//  
/*
[x_                 XXX_                XXXX_XXXX_XXXX_         XXX_XXXX]  
[W1/R0              默认000             地址控制字addr          �?/写数�? ]     
*/
initial begin
    spi_cfg_rom[000]      <=      { 1'b0, 2'b00, 13'h0000, 8'h90 }    ;   //R0 (INIT)	                                 
    spi_cfg_rom[001]      <=      { 1'b0, 2'b00, 13'h0000, 8'h10 }    ;   //R0			                                 
    spi_cfg_rom[002]      <=      { 1'b0, 2'b00, 13'h0002, 8'h00 }    ;   //R2			                                                                        
    spi_cfg_rom[003]      <=      { 1'b0, 2'b00, 13'h0003, 8'h06 }    ;   //R3			                                 
    spi_cfg_rom[004]      <=      { 1'b0, 2'b00, 13'h0004, 8'hD0 }    ;   //R4			                                 
    spi_cfg_rom[005]      <=      { 1'b0, 2'b00, 13'h0005, 8'h5B }    ;   //R5			
    spi_cfg_rom[006]      <=      { 1'b0, 2'b00, 13'h0006, 8'h00 }    ;   //R6			                                
    spi_cfg_rom[007]      <=      { 1'b0, 2'b00, 13'h000C, 8'h51 }    ;   //R12			                              
    spi_cfg_rom[008]      <=      { 1'b0, 2'b00, 13'h000D, 8'h04 }    ;   //R13			                                 
    spi_cfg_rom[009]      <=      { 1'b0, 2'b00, 13'h0100, 8'h0A }    ;   //R256		                                 
    spi_cfg_rom[010]      <=      { 1'b0, 2'b00, 13'h0101, 8'h55 }    ;   //R257		
    spi_cfg_rom[011]      <=      { 1'b0, 2'b00, 13'h0102, 8'h55 }    ;   //R258		                                
    spi_cfg_rom[012]      <=      { 1'b0, 2'b00, 13'h0103, 8'h01 }    ;   //R259		                              
    spi_cfg_rom[013]      <=      { 1'b0, 2'b00, 13'h0104, 8'h02 }    ;   //R260		                                 
    spi_cfg_rom[014]      <=      { 1'b0, 2'b00, 13'h0105, 8'h00 }    ;   //R261		                                 
    spi_cfg_rom[015]      <=      { 1'b0, 2'b00, 13'h0106, 8'h70 }    ;   //R262		
    spi_cfg_rom[016]      <=      { 1'b0, 2'b00, 13'h0107, 8'h11 }    ;   //R263		                                
    spi_cfg_rom[017]      <=      { 1'b0, 2'b00, 13'h0108, 8'h0A }    ;   //R264		                              
    spi_cfg_rom[018]      <=      { 1'b0, 2'b00, 13'h0109, 8'h55 }    ;   //R265		                                 
    spi_cfg_rom[019]      <=      { 1'b0, 2'b00, 13'h010A, 8'h55 }    ;   //R266		                                 
    spi_cfg_rom[020]      <=      { 1'b0, 2'b00, 13'h010B, 8'h01 }    ;   //R267		
    spi_cfg_rom[021]      <=      { 1'b0, 2'b00, 13'h010C, 8'h02 }    ;   //R268		
    spi_cfg_rom[022]      <=      { 1'b0, 2'b00, 13'h010D, 8'h00 }    ;   //R269		
    spi_cfg_rom[023]      <=      { 1'b0, 2'b00, 13'h010E, 8'h70 }    ;   //R270		                                 
    spi_cfg_rom[024]      <=      { 1'b0, 2'b00, 13'h010F, 8'h11 }    ;   //R271		                                 
    spi_cfg_rom[025]      <=      { 1'b0, 2'b00, 13'h0110, 8'h0A }    ;   //R272		                                                                        
    spi_cfg_rom[026]      <=      { 1'b0, 2'b00, 13'h0111, 8'h55 }    ;   //R273		                                 
    spi_cfg_rom[027]      <=      { 1'b0, 2'b00, 13'h0112, 8'h55 }    ;   //R274		                                 
    spi_cfg_rom[028]      <=      { 1'b0, 2'b00, 13'h0113, 8'h01 }    ;   //R275		
    spi_cfg_rom[029]      <=      { 1'b0, 2'b00, 13'h0114, 8'h22 }    ;   //R276		                                
    spi_cfg_rom[030]      <=      { 1'b0, 2'b00, 13'h0115, 8'h00 }    ;   //R277		                              
    spi_cfg_rom[031]      <=      { 1'b0, 2'b00, 13'h0116, 8'h70 }    ;   //R278		                                 
    spi_cfg_rom[032]      <=      { 1'b0, 2'b00, 13'h0117, 8'h11 }    ;   //R279		                                 
    spi_cfg_rom[033]      <=      { 1'b0, 2'b00, 13'h0118, 8'h0A }    ;   //R280		
    spi_cfg_rom[034]      <=      { 1'b0, 2'b00, 13'h0119, 8'h55 }    ;   //R281		                                
    spi_cfg_rom[035]      <=      { 1'b0, 2'b00, 13'h011A, 8'h55 }    ;   //R282		                              
    spi_cfg_rom[036]      <=      { 1'b0, 2'b00, 13'h011B, 8'h01 }    ;   //R283		                                 
    spi_cfg_rom[037]      <=      { 1'b0, 2'b00, 13'h011C, 8'h22 }    ;   //R284		                                 
    spi_cfg_rom[038]      <=      { 1'b0, 2'b00, 13'h011D, 8'h00 }    ;   //R285		
    spi_cfg_rom[039]      <=      { 1'b0, 2'b00, 13'h011E, 8'h70 }    ;   //R286		                                
    spi_cfg_rom[040]      <=      { 1'b0, 2'b00, 13'h011F, 8'h10 }    ;   //R287		                              
    spi_cfg_rom[041]      <=      { 1'b0, 2'b00, 13'h0120, 8'h0A }    ;   //R288		                                 
    spi_cfg_rom[042]      <=      { 1'b0, 2'b00, 13'h0121, 8'h55 }    ;   //R289		                                 
    spi_cfg_rom[043]      <=      { 1'b0, 2'b00, 13'h0122, 8'h55 }    ;   //R290		
    spi_cfg_rom[044]      <=      { 1'b0, 2'b00, 13'h0123, 8'h01 }    ;   //R291		
    spi_cfg_rom[045]      <=      { 1'b0, 2'b00, 13'h0124, 8'h22 }    ;   //R292		
    spi_cfg_rom[046]      <=      { 1'b0, 2'b00, 13'h0125, 8'h00 }    ;   //R293		                                 
    spi_cfg_rom[047]      <=      { 1'b0, 2'b00, 13'h0126, 8'h70 }    ;   //R294		                                 
    spi_cfg_rom[048]      <=      { 1'b0, 2'b00, 13'h0127, 8'h10 }    ;   //R295		                                                                        
    spi_cfg_rom[049]      <=      { 1'b0, 2'b00, 13'h0128, 8'h1E }    ;   //R296		                                 
    spi_cfg_rom[050]      <=      { 1'b0, 2'b00, 13'h0129, 8'h55 }    ;   //R297		                                 
    spi_cfg_rom[051]      <=      { 1'b0, 2'b00, 13'h012A, 8'h55 }    ;   //R298		
    spi_cfg_rom[052]      <=      { 1'b0, 2'b00, 13'h012B, 8'h01 }    ;   //R299		                                
    spi_cfg_rom[053]      <=      { 1'b0, 2'b00, 13'h012C, 8'h22 }    ;   //R300		                              
    spi_cfg_rom[054]      <=      { 1'b0, 2'b00, 13'h012D, 8'h00 }    ;   //R301		                                 
    spi_cfg_rom[055]      <=      { 1'b0, 2'b00, 13'h012E, 8'h70 }    ;   //R302		                                 
    spi_cfg_rom[056]      <=      { 1'b0, 2'b00, 13'h012F, 8'h01 }    ;   //R303		
    spi_cfg_rom[057]      <=      { 1'b0, 2'b00, 13'h0130, 8'h0A }    ;   //R304		                                
    spi_cfg_rom[058]      <=      { 1'b0, 2'b00, 13'h0131, 8'h55 }    ;   //R305		                              
    spi_cfg_rom[059]      <=      { 1'b0, 2'b00, 13'h0132, 8'h55 }    ;   //R306		                                 
    spi_cfg_rom[060]      <=      { 1'b0, 2'b00, 13'h0133, 8'h01 }    ;   //R307		                                 
    spi_cfg_rom[061]      <=      { 1'b0, 2'b00, 13'h0134, 8'h02 }    ;   //R308		
    spi_cfg_rom[062]      <=      { 1'b0, 2'b00, 13'h0135, 8'h00 }    ;   //R309		                                
    spi_cfg_rom[063]      <=      { 1'b0, 2'b00, 13'h0136, 8'h70 }    ;   //R310		                              
    spi_cfg_rom[064]      <=      { 1'b0, 2'b00, 13'h0137, 8'h11 }    ;   //R311		                                 
    spi_cfg_rom[065]      <=      { 1'b0, 2'b00, 13'h0138, 8'h30 }    ;   //R312		                                 
    spi_cfg_rom[066]      <=      { 1'b0, 2'b00, 13'h0139, 8'h02 }    ;   //R313		
    spi_cfg_rom[067]      <=      { 1'b0, 2'b00, 13'h013A, 8'h01 }    ;   //R314		
    spi_cfg_rom[068]      <=      { 1'b0, 2'b00, 13'h013B, 8'h77 }    ;   //R315		
    spi_cfg_rom[069]      <=      { 1'b0, 2'b00, 13'h013C, 8'h00 }    ;   //R316		                                 
    spi_cfg_rom[070]      <=      { 1'b0, 2'b00, 13'h013D, 8'h08 }    ;   //R317		                                 
    spi_cfg_rom[071]      <=      { 1'b0, 2'b00, 13'h013E, 8'h01 }    ;   //R318		                                                                        
    spi_cfg_rom[072]      <=      { 1'b0, 2'b00, 13'h013F, 8'h05 }    ;   //R319		                                 
    spi_cfg_rom[073]      <=      { 1'b0, 2'b00, 13'h0140, 8'h82 }    ;   //R320		                                 
    spi_cfg_rom[074]      <=      { 1'b0, 2'b00, 13'h0141, 8'h00 }    ;   //R321		
    spi_cfg_rom[075]      <=      { 1'b0, 2'b00, 13'h0142, 8'h00 }    ;   //R322		                                
    spi_cfg_rom[076]      <=      { 1'b0, 2'b00, 13'h0143, 8'h11 }    ;   //R323		                              
    spi_cfg_rom[077]      <=      { 1'b0, 2'b00, 13'h0144, 8'hFF }    ;   //R324		                                 
    spi_cfg_rom[078]      <=      { 1'b0, 2'b00, 13'h0145, 8'h7F }    ;   //R325		                                 
    spi_cfg_rom[079]      <=      { 1'b0, 2'b00, 13'h0146, 8'h18 }    ;   //R326		
    spi_cfg_rom[080]      <=      { 1'b0, 2'b00, 13'h0147, 8'h18 }    ;   //R327		                                
    spi_cfg_rom[081]      <=      { 1'b0, 2'b00, 13'h0148, 8'h02 }    ;   //R328		                              
    spi_cfg_rom[082]      <=      { 1'b0, 2'b00, 13'h0149, 8'h42 }    ;   //R329		                                 
    spi_cfg_rom[083]      <=      { 1'b0, 2'b00, 13'h014A, 8'h02 }    ;   //R330		                                 
    spi_cfg_rom[084]      <=      { 1'b0, 2'b00, 13'h014B, 8'h0E }    ;   //R331		
    spi_cfg_rom[085]      <=      { 1'b0, 2'b00, 13'h014C, 8'h00 }    ;   //R332		                                
    spi_cfg_rom[086]      <=      { 1'b0, 2'b00, 13'h014D, 8'h00 }    ;   //R333		                              
    spi_cfg_rom[087]      <=      { 1'b0, 2'b00, 13'h014E, 8'hC0 }    ;   //R334		                                 
    spi_cfg_rom[088]      <=      { 1'b0, 2'b00, 13'h014F, 8'h7F }    ;   //R335		                                 
    spi_cfg_rom[089]      <=      { 1'b0, 2'b00, 13'h0150, 8'h01 }    ;   //R336		
    spi_cfg_rom[090]      <=      { 1'b0, 2'b00, 13'h0151, 8'h02 }    ;   //R337		
    spi_cfg_rom[091]      <=      { 1'b0, 2'b00, 13'h0152, 8'h00 }    ;   //R338		
    spi_cfg_rom[092]      <=      { 1'b0, 2'b00, 13'h0153, 8'h00 }    ;   //R339		                                 
    spi_cfg_rom[093]      <=      { 1'b0, 2'b00, 13'h0154, 8'h05 }    ;   //R340		                                 
    spi_cfg_rom[094]      <=      { 1'b0, 2'b00, 13'h0155, 8'h00 }    ;   //R341		                                                                        
    spi_cfg_rom[095]      <=      { 1'b0, 2'b00, 13'h0156, 8'h0A }    ;   //R342		                                 
    spi_cfg_rom[096]      <=      { 1'b0, 2'b00, 13'h0157, 8'h00 }    ;   //R343		                                 
    spi_cfg_rom[097]      <=      { 1'b0, 2'b00, 13'h0158, 8'h96 }    ;   //R344		
    spi_cfg_rom[098]      <=      { 1'b0, 2'b00, 13'h0159, 8'h00 }    ;   //R345		                                
    spi_cfg_rom[099]      <=      { 1'b0, 2'b00, 13'h015A, 8'h01 }    ;   //R346		                              
    spi_cfg_rom[100]      <=      { 1'b0, 2'b00, 13'h015B, 8'hD4 }    ;   //R347		                                 
    spi_cfg_rom[101]      <=      { 1'b0, 2'b00, 13'h015C, 8'h20 }    ;   //R348		                                 
    spi_cfg_rom[102]      <=      { 1'b0, 2'b00, 13'h015D, 8'h00 }    ;   //R349		
    spi_cfg_rom[103]      <=      { 1'b0, 2'b00, 13'h015E, 8'h00 }    ;   //R350		                                
    spi_cfg_rom[104]      <=      { 1'b0, 2'b00, 13'h015F, 8'h03 }    ;   //R351		                              
    spi_cfg_rom[105]      <=      { 1'b0, 2'b00, 13'h0160, 8'h00 }    ;   //R352		                                 
    spi_cfg_rom[106]      <=      { 1'b0, 2'b00, 13'h0161, 8'h01 }    ;   //R353		                                 
    spi_cfg_rom[107]      <=      { 1'b0, 2'b00, 13'h0162, 8'h24 }    ;   //R354		
    spi_cfg_rom[108]      <=      { 1'b0, 2'b00, 13'h0163, 8'h00 }    ;   //R355		                                
    spi_cfg_rom[109]      <=      { 1'b0, 2'b00, 13'h0164, 8'h00 }    ;   //R356		                              
    spi_cfg_rom[110]      <=      { 1'b0, 2'b00, 13'h0165, 8'h0A }    ;   //R357		                                 
    spi_cfg_rom[111]      <=      { 1'b0, 2'b00, 13'h0171, 8'hAA }    ;   //R369		                                 
    spi_cfg_rom[112]      <=      { 1'b0, 2'b00, 13'h0172, 8'h02 }    ;   //R370		
    spi_cfg_rom[113]      <=      { 1'b0, 2'b00, 13'h017C, 8'h15 }    ;   //R380		
    spi_cfg_rom[114]      <=      { 1'b0, 2'b00, 13'h017D, 8'h33 }    ;   //R381		
    spi_cfg_rom[115]      <=      { 1'b0, 2'b00, 13'h0166, 8'h00 }    ;   //R358		                                 
    spi_cfg_rom[116]      <=      { 1'b0, 2'b00, 13'h0167, 8'h00 }    ;   //R359		                                 
    spi_cfg_rom[117]      <=      { 1'b0, 2'b00, 13'h0168, 8'h96 }    ;   //R360		                                                                        
    spi_cfg_rom[118]      <=      { 1'b0, 2'b00, 13'h0169, 8'h59 }    ;   //R361		                                 
    spi_cfg_rom[119]      <=      { 1'b0, 2'b00, 13'h016A, 8'h20 }    ;   //R362		                                 
    spi_cfg_rom[120]      <=      { 1'b0, 2'b00, 13'h016B, 8'h00 }    ;   //R363		
    spi_cfg_rom[121]      <=      { 1'b0, 2'b00, 13'h016C, 8'h00 }    ;   //R364		                                
    spi_cfg_rom[122]      <=      { 1'b0, 2'b00, 13'h016D, 8'h00 }    ;   //R365		                              
    spi_cfg_rom[123]      <=      { 1'b0, 2'b00, 13'h016E, 8'h13 }    ;   //R366		                                 
    spi_cfg_rom[124]      <=      { 1'b0, 2'b00, 13'h0173, 8'h00 }    ;   //R371		                                 
    spi_cfg_rom[125]      <=      { 1'b0, 2'b00, 13'h0182, 8'h00 }    ;   //R386		
    spi_cfg_rom[126]      <=      { 1'b0, 2'b00, 13'h0183, 8'h00 }    ;   //R387		                                
    spi_cfg_rom[127]      <=      { 1'b0, 2'b00, 13'h0184, 8'h00 }    ;   //R388		                              
    spi_cfg_rom[128]      <=      { 1'b0, 2'b00, 13'h0185, 8'h00 }    ;   //R389		                                 
    spi_cfg_rom[129]      <=      { 1'b0, 2'b00, 13'h0188, 8'h00 }    ;   //R392		                                 
    spi_cfg_rom[130]      <=      { 1'b0, 2'b00, 13'h0189, 8'h00 }    ;   //R393		
    spi_cfg_rom[131]      <=      { 1'b0, 2'b00, 13'h018A, 8'h00 }    ;   //R394		                                
    spi_cfg_rom[132]      <=      { 1'b0, 2'b00, 13'h018B, 8'h00 }    ;   //R395		                              
    spi_cfg_rom[133]      <=      { 1'b0, 2'b00, 13'h1FFD, 8'h00 }    ;   //R8189		                                 
    spi_cfg_rom[134]      <=      { 1'b0, 2'b00, 13'h1FFE, 8'h00 }    ;   //R8190		                                 
    spi_cfg_rom[135]      <=      { 1'b0, 2'b00, 13'h1FFF, 8'h53 }    ;   //R8191			
    //READ LOCKED 
    spi_cfg_rom[136]      <=      { 1'b1, 2'b00, 13'h017C, 8'h00 }    ;
end

//====================================================================//
//-------------------------logic module-------------------------------//  
//====================================================================//
//inst sig
    reg                             o_spi_start                       ;
    reg                             o_spi_end                         ;
    reg   [REG_LEN-1:0]             o_data_send                       ;
    reg   [5:0]                     o_read_data_width                 ;
    reg   [5:0]                     o_send_data_width                 ;
    wire                            i_trans_done                      ;
    wire  [32-1:0]                  i_read_data                       ;
    wire                            i_read_vaild                      ;

//st sig
    reg   [7:0]                     state                             ;
    reg   [7:0]                     config_cnt                        ;
    reg   [32:0]                    wait_cnt                          ;
    reg   [32:0]                    delay_cnt                         ;
    localparam                      WAIT_NUM  = 'd100           ;
    localparam                      DELAY_NUM = 'd100           ;
    reg   [7:0]                     pll_locked_data                   ;
    wire                            pll_locked_state                  ;
    assign                          pll_locked_state = pll_locked_data[0];

    localparam                      IDLE       = 8'b0000_0001           ;
    localparam                      WRIT       = 8'b0000_0010           ;
	localparam						WRIT_WAIT  = 8'b0000_0100			;
    localparam                      WAIT       = 8'b0000_1000           ;
    localparam                      WRIT_LAST  = 8'b0001_0000           ;
    localparam                      READ_DELAY = 8'b0010_0000           ;
    localparam                      READ       = 8'b0100_0000           ;
    localparam                      FINS       = 8'b1000_0000           ;

    always @(posedge sys_clk) begin
        if(sys_rst)begin
            state                   <=      IDLE  ;
            config_cnt              <=      'd0   ;
            wait_cnt                <=      'd0   ;
            delay_cnt               <=      'd0   ;
            o_spi_start             <=      'd0   ;
            o_spi_end               <=      'd0   ;
            o_data_send             <=      'd0   ;
            o_read_data_width       <=      'd0   ;
            o_send_data_width       <=      'd0   ;
            pll_locked_data         <=      'd0   ;
        end
        else begin
            case(state)
            IDLE:begin
						state                   <=      WRIT                    ;
						config_cnt              <=      'd1                     ;
						wait_cnt                <=      'd0                     ;
						delay_cnt               <=      'd0                     ;
						o_spi_start             <=      'd1                     ;
						o_spi_end               <=      'd0                     ;
						o_data_send             <=      spi_cfg_rom[config_cnt] ;
						o_read_data_width       <=      'd0                     ;
						o_send_data_width       <=      'd24                    ;
            end
            WRIT:begin
                if(config_cnt == (REG_NUM - 'd1) && i_trans_done)begin
                    state                   <=      WAIT                    ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd1                     ;
                    o_data_send             <=      'd0                     ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ;
                end
                else if(i_trans_done) begin
                    state                   <=      WRIT_WAIT              ;
                    config_cnt              <=      config_cnt		        ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd1                     ;
                    o_data_send             <=      spi_cfg_rom[config_cnt] ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ;                    
                end
                else begin
                    state                   <=      state                   ;
                    config_cnt              <=      config_cnt              ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      o_data_send             ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ;                     
                end
            end
			WRIT_WAIT:
					begin
						if(wait_cnt == WAIT_NUM - 'd1)
							begin
								state                   <=      WRIT                   ;
								config_cnt              <=      config_cnt + 'd1        ;
							    wait_cnt                <=      'd0                     ;
							    o_spi_start             <=      'd1                     ;
							    o_spi_end               <=      'd0                     ;
							    o_data_send             <=      spi_cfg_rom[config_cnt] ;
							    o_read_data_width       <=      'd0                     ;
							    o_send_data_width       <=      'd24                    ;
							end
						else
							begin
								state                   <=      state                   ;
								config_cnt              <=      config_cnt              ;
								wait_cnt                <=      wait_cnt + 'd1          ;
								o_spi_start             <=      'd0                     ;
								o_spi_end               <=      'd0                     ;
								o_data_send             <=      spi_cfg_rom[config_cnt] ;
								o_read_data_width       <=      'd0                     ;
								o_send_data_width       <=      'd24                    ; 
							end
					end
            WAIT:begin
                if(wait_cnt == WAIT_NUM - 'd1) begin
                    state                   <=      WRIT_LAST               ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd1                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      spi_cfg_rom[135]        ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ; 
                end
                else begin
                    state                   <=      state                   ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      wait_cnt + 'd1          ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      'd0                     ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ; 
                end
            end
            WRIT_LAST: begin
                if(i_trans_done) begin
                    state                   <=      READ_DELAY              ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd1                     ;
                    o_data_send             <=      'd0                     ; 
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ; 
                end
                else begin
                    state                   <=      state                   ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      spi_cfg_rom[135]        ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ;                    
                end
            end
            READ_DELAY:begin
                if(delay_cnt == DELAY_NUM - 'd1) begin
                    state                   <=      READ                    ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    delay_cnt               <=      'd0                     ;
                    o_spi_start             <=      'd1                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      spi_cfg_rom[136]        ;
                    o_read_data_width       <=      'd8                     ;
                    o_send_data_width       <=      'd16                    ; 
                end
                else begin
                    state                   <=      state                   ;
                    config_cnt              <=      'd0                     ;
                    delay_cnt               <=      delay_cnt + 'd1         ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      'd0                     ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd24                    ; 
                end
            end                
            READ:begin
                if(i_trans_done) begin
                    state                   <=      FINS                    ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd1                     ;
                    o_data_send             <=      'd0                     ;
                    o_read_data_width       <=      'd0                     ;
                    o_send_data_width       <=      'd0                     ; 
                end
                else begin
                    state                   <=      state                   ;
                    config_cnt              <=      'd0                     ;
                    wait_cnt                <=      'd0                     ;
                    o_spi_start             <=      'd0                     ;
                    o_spi_end               <=      'd0                     ;
                    o_data_send             <=      o_data_send             ;
                    o_read_data_width       <=      'd8                     ;
                    o_send_data_width       <=      'd16                    ;                   
                end

                if(i_read_vaild) begin
                    pll_locked_data         <=      i_read_data[7:0]        ;
                end                     
                else begin                      
                    pll_locked_data         <=      pll_locked_data         ;
                end
            end                
            FINS:begin
                state                   <=      state                    ;
                config_cnt              <=      'd0                      ;
                wait_cnt                <=      'd0                      ;
                o_spi_start             <=      'd0                      ;
                o_spi_end               <=      'd0                      ;
                o_data_send             <=      'd0                      ;
                o_read_data_width       <=      'd0                      ;
                o_send_data_width       <=      'd0                      ;                 
            end
            default:begin
                state                   <=      8'b11111111               ;
                config_cnt              <=      'd0                      ;
                wait_cnt                <=      'd0                      ;
                delay_cnt               <=      'd0                      ;
                o_spi_start             <=      'd0                      ;
                o_spi_end               <=      'd0                      ;
                o_data_send             <=      'd0                      ;
                o_read_data_width       <=      'd0                      ;
                o_send_data_width       <=      'd0                      ;                 
            end
            endcase
        end
    end

//====================================================================//
//--------------------------inst module-------------------------------//  
//====================================================================//
general_spi_dri #(
  .REG_LEN                          (REG_LEN                           )
) general_spi_dri_inst                         
(                          
  .sys_clk		                      (sys_clk		                       ),	 // 全局时钟50MHz
  .sys_rst 	                        (sys_rst 	                         ),	 // 复位信号，低电平有效         
  .i_spi_start	                    (o_spi_start	                     ),	 // 发�?�传输开始信号，�?个高电平
  .i_spi_end		                    (o_spi_end		                     ),	 // 发�?�传输结束信号，�?个高电平
  .i_data_send                      (o_data_send                       ), 	 // 要发送的数据
  .o_trans_done	                    (i_trans_done	                     ),	 // �?次数据传输完�? 
  .o_read_data                      (i_read_data                       ),	
  .o_read_vaild	                    (i_read_vaild	                     ),	 //数据读完后的有效信号    
  .i_read_data_width                (o_read_data_width                 ),
  .i_send_data_width                (o_send_data_width                 ),  
  .spi_sclk	                        (clk04828_spi_sclk                 ),	// SPI时钟
  .spi_csn   	                      (clk04828_spi_cs                   ),	// SPI片�?�信�?,低电平有�?
  .spi_mosi	                        (clk04828_spi_mosi                 ),	// SPI输出，用来给从机发�?�数�?  
  .spi_miso                         (clk04828_spi_miso                 ),   // SPI输入，接收从机发送的数据
  .clk04828_inout_sel				        (clk04828_inout_sel				         )
);
//====================================================================//
//----------------------------test area-------------------------------//
//====================================================================//
ila_0482 ila_0482_inst (
	.clk                               (sys_clk                          ), // input wire clk
	.probe0                            (i_read_vaild                     ), // input wire [0:0]  probe0  
	.probe1                            (o_read_data_width                )  // input wire [31:0]  probe1
);

endmodule