`timescale 1ns / 100ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/26 11:22:54
// Design Name: 
// Module Name: tb_sigc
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


module tb_sigc(

    );
    
    reg PL_CLK=1;
    always #5 PL_CLK=~PL_CLK;
     reg RFSOC_rst_n=0;
     initial begin 
        #200 RFSOC_rst_n=1;
     end
     
     
wire [15:0]TX_DDS_I0,TX_DDS_Q0,TX_DDS_I1,TX_DDS_Q1;
wire DDS_data_valid  ;
 
dds2	inst_dds_ip_generate(

	.clk			                  (PL_CLK			            ),
	.rst			                  ('d0				            ),
	.TX_DDS_I0_O		              (TX_DDS_I0		            ),
	.TX_DDS_Q0_O		              (TX_DDS_Q0		            ),	
	.TX_DDS_I1_O		              (TX_DDS_I1		            ),
	.TX_DDS_Q1_O		              (TX_DDS_Q1		            ),	
	.TX_DDS_I2_O		              ( 		            ),
	.TX_DDS_Q2_O		              ( 		            ),	
	.TX_DDS_I3_O		              ( 		            ),
	.TX_DDS_Q3_O		              ( 		            ),	
	.TX_DDS_I4_O		              ( 		            ),
	.TX_DDS_Q4_O		              ( 		            ),		
	.TX_DDS_I5_O		              ( 		            ),
	.TX_DDS_Q5_O		              ( 		            ),
	.TX_DDS_I6_O		              ( 		            ),
	.TX_DDS_Q6_O		              ( 		            ),
	.TX_DDS_I7_O		              ( 		            ),
	.TX_DDS_Q7_O		              ( 		            ),
    .DDS_data_valid	                  (DDS_data_valid               ),
	.DAC_ready		                  (1'b1     		        )
    );		   
    

wire ila_port;
wire [255:0]	data_36path_out1			;
wire [255:0]	data_2path_out_2			;
wire [255:0]	data_2path_out_3			;
wire [255:0]	data_2path_out_4			;
wire [255:0]	data_2path_out_5			;
wire [255:0]	data_2path_out_6			;
wire [255:0]	data_2path_out_7			;
wire [255:0]	data_2path_out_8			;

if_logic_port if_logic_port_1();
general_ch wave1( );


 User_Logic_top User_Logic_top_inst(
	// .userclk			(PL_CLK					),
	// .userrst			(!RFSOC_rst_n						),
        PL_CLK,
        !RFSOC_rst_n,
       
       // 'd0,
       {    {2{TX_DDS_I0[15]}}, TX_DDS_I0[15:2],
             {2{TX_DDS_Q0[15]}}, TX_DDS_Q0[15:2], 
               {2{TX_DDS_I1[15]}}, TX_DDS_I1[15:2], 
                {2{TX_DDS_Q1[15]}}, TX_DDS_Q1[15:2] 
            },//注意前后相位顺序
        'd0,
        'd0,
        'd0,
        'd0,
        'd0,
        'd0,
        'd0,

        	data_36path_out1			,
        	data_2path_out_2			,
        	data_2path_out_3			,
        	data_2path_out_4			,
        	data_2path_out_5			,
        	data_2path_out_6			,
        	data_2path_out_7			,
        	data_2path_out_8			,

	// .data_36path_in1	( 			),
	// .data_2path_in_2	( 			),
	// .data_2path_in_3	( 			),
	// .data_2path_in_4	( 			),
	// .data_2path_in_5	( 			),
	// .data_2path_in_6	( 			),
	// .data_2path_in_7	( 			),
	// .data_2path_in_8	( 			),
	// 


        if_logic_port_1,
        wave1,
        ila_port

    
);   
    
    
    always_comb begin  
      wave1.delay_param_ch[0]	=0;
      wave1.fade_freq_1_ch[0]	=0;
      wave1.fade_freq_2_ch[0]	=0;
      wave1.fade_freq_3_ch[0]	=0;
      wave1.fade_freq_4_ch[0]	=0;
      wave1.fade_freq_5_ch[0]	=0;
      wave1.fade_freq_6_ch[0]	=0;
      wave1.fade_freq_7_ch[0]	=0;
      wave1.fade_freq_8_ch[0]	=0;
      wave1.fade_freq_9_ch[0]	=0;
      wave1.fade_freq_10_ch[0] =0;
      wave1.sel_fade_ch[0]	    =0;
      wave1.amp_path_ch[0]	    =0;
      wave1.los_k_param_ch[0]	=0;
      wave1.sel_fade_etc_ch[0] =0;
      wave1.sel_fade_guss_ch[0]=0;
    end
    
    
    
    
    
    
    
    
endmodule
