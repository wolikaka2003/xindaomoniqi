
module ddr4_user_interface_top
#(
    parameter	 			 FIFO_DATA_WIDTH	   =    128              ,	
    parameter	 			 FIFO_ADDR_WIDTH	   =    30               ,	
    parameter	 			 MIG_DATA_WIDTH	       =    512              ,	
    parameter	 			 MIG_ADDR_WIDTH	       =    30                          
)(  
    //PHY interface
    input  wire                             c0_sys_clk_i                  ,
    input  wire                             c0_ddr4_sys_rst               ,//high active
    output wire                             c0_init_calib_complete        ,
    output wire [16 : 0]                    c0_ddr4_adr                   ,  
    output wire [1 : 0]                     c0_ddr4_ba                    , 
    output wire [0 : 0]                     c0_ddr4_cke                   , 
    output wire [0 : 0]                     c0_ddr4_cs_n                  ,     
    inout  wire [7 : 0]                     c0_ddr4_dm_dbi_n              ,     
    inout  wire [63 : 0]                    c0_ddr4_dq                    , 
    inout  wire [7 : 0]                     c0_ddr4_dqs_c                 ,     
    inout  wire [7 : 0]                     c0_ddr4_dqs_t                 ,     
    output wire [0 : 0]                     c0_ddr4_odt                   ,     
    output wire [0 : 0]                     c0_ddr4_bg                    ,     
    output wire                             c0_ddr4_reset_n               ,     
    output wire                             c0_ddr4_act_n                 ,     
    output wire [0 : 0]                     c0_ddr4_ck_c                  ,     
    output wire [0 : 0]                     c0_ddr4_ck_t                  ,
    //USER interface      
    input   	           					uesr_fifo_clk  	              , 
    input   	           					uesr_fifo_rst			      ,
    output  	    						uesr_wr_fifo_rdy              ,  
    input   	           					uesr_wr_fifo_req  	          ,  
    input   	[FIFO_DATA_WIDTH - 1:0]		uesr_wr_fifo_data 	          ,
    output  	     						uesr_rd_fifo_rdy              ,    
    input   	            				uesr_rd_fifo_req  	          ,  
    output  	[FIFO_DATA_WIDTH - 1:0]		uesr_rd_fifo_data 	            
    );
  
    //sig define
    wire               				       c0_ddr4_app_rdy                ;
    wire               				       c0_ddr4_app_en                 ;
    wire  [2:0]     					   c0_ddr4_app_cmd                ;
    wire  [MIG_ADDR_WIDTH - 1:0]		   c0_ddr4_app_addr               ;
    wire  [MIG_DATA_WIDTH - 1:0]   	       c0_ddr4_app_rd_data            ;
    wire  							       c0_ddr4_app_rd_data_end        ;
    wire  							       c0_ddr4_app_rd_data_valid      ;
    wire               				       c0_ddr4_app_wdf_rdy            ;
    wire               				       c0_ddr4_app_wdf_wren           ;
    wire  							       c0_ddr4_app_wdf_end            ;
    wire  [(MIG_DATA_WIDTH/8) - 1:0]	   c0_ddr4_app_wdf_mask           ;
    wire  [MIG_DATA_WIDTH - 1:0]		   c0_ddr4_app_wdf_data           ;

    wire    	[9:0]						rd_fifo_num     	          ;
    wire    	[8:0]						wr_fifo_num     	          ; 
//    reg                                     

mig_ctrl_module  mig_ctrl_module_inst
    (
	.ui_clk				                    (c0_ddr4_ui_clk               ),	
    .ui_clk_sync_rst		                (c0_ddr4_ui_clk_sync_rst      ),	
	.init_calib_complete	                (c0_init_calib_complete       ),   
    .wr_fifo_wr_clk  	                    (uesr_fifo_clk                ),  
    .wr_fifo_wr_req  	                    (uesr_wr_fifo_req             ),  
    .wr_fifo_wr_data 	                    (uesr_wr_fifo_data            ),  
    .wr_fifo_rst			                (uesr_fifo_rst                ),  
    .wr_b_addr  			                ( 'd0                         ),  
    .wr_e_addr  			                ( 'd1073741823                ),  
    .wr_len    			                    ( 'd32                        ),  
    .wr_fifo_num     	                    (wr_fifo_num                  ),  	
    .wr_fifo_rdy                            (uesr_wr_fifo_rdy             ),  		
    .rd_fifo_rd_clk  	                    (uesr_fifo_clk                ),  
    .rd_fifo_rd_req  	                    (uesr_rd_fifo_req             ),  
    .rd_fifo_rd_data 	                    (uesr_rd_fifo_data            ),  
    .rd_b_addr 			                    ( 'd0                         ),  
    .rd_e_addr 			                    ( 'd1073741823                ),  
    .rd_len    			                    ( 'd32                        ),  
    .rd_fifo_rst			                (uesr_fifo_rst                ),  
    .rd_fifo_num     	                    (rd_fifo_num                  ),
    .rd_fifo_rdy                            (uesr_rd_fifo_rdy             ),  				  
    .app_rdy				                (c0_ddr4_app_rdy              ),	
	.app_en				                    (c0_ddr4_app_en               ),	
    .app_cmd				                (c0_ddr4_app_cmd              ),	
    .app_addr			                    (c0_ddr4_app_addr             ),	
	.app_rd_data                            (c0_ddr4_app_rd_data          ),	
	.app_rd_data_end                        (c0_ddr4_app_rd_data_end      ),	
	.app_rd_data_valid                      (c0_ddr4_app_rd_data_valid    ),	
    .app_wdf_rdy			                (c0_ddr4_app_wdf_rdy          ),	
    .app_wdf_wren		                    (c0_ddr4_app_wdf_wren         ),	
	.app_wdf_end			                (c0_ddr4_app_wdf_end          ),	
 	.app_wdf_mask		                    (c0_ddr4_app_wdf_mask         ),
    .app_wdf_data		                    (c0_ddr4_app_wdf_data         ),
    .rd_fifo_num_len                        (   'd200                     ),
    .app_addr_prestore_len                  (   'd3000                    )  //prestore data_num in ddr4
);

ddr4_0 ddr4_0_inst (
  .c0_init_calib_complete                   (c0_init_calib_complete       ),  // output wire c0_init_calib_complete
  .c0_sys_clk_i                             (c0_sys_clk_i                 ),  // input wire c0_sys_clk_i
  .dbg_bus                                  (dbg_bus                      ),  // output wire [511 : 0] dbg_bus
  .dbg_clk                                  (dbg_clk                      ),  // output wire dbg_clk
  .c0_ddr4_adr                              (c0_ddr4_adr                  ),  // output wire [16 : 0] c0_ddr4_adr
  .c0_ddr4_ba                               (c0_ddr4_ba                   ),  // output wire [1 : 0] c0_ddr4_ba
  .c0_ddr4_cke                              (c0_ddr4_cke                  ),  // output wire [0 : 0] c0_ddr4_cke
  .c0_ddr4_cs_n                             (c0_ddr4_cs_n                 ),  // output wire [0 : 0] c0_ddr4_cs_n
  .c0_ddr4_dm_dbi_n                         (c0_ddr4_dm_dbi_n             ),  // inout wire [7 : 0] c0_ddr4_dm_dbi_n
  .c0_ddr4_dq                               (c0_ddr4_dq                   ),  // inout wire [63 : 0] c0_ddr4_dq
  .c0_ddr4_dqs_c                            (c0_ddr4_dqs_c                ),  // inout wire [7 : 0] c0_ddr4_dqs_c
  .c0_ddr4_dqs_t                            (c0_ddr4_dqs_t                ),  // inout wire [7 : 0] c0_ddr4_dqs_t
  .c0_ddr4_odt                              (c0_ddr4_odt                  ),  // output wire [0 : 0] c0_ddr4_odt
  .c0_ddr4_bg                               (c0_ddr4_bg                   ),  // output wire [0 : 0] c0_ddr4_bg
  .c0_ddr4_reset_n                          (c0_ddr4_reset_n              ),  // output wire c0_ddr4_reset_n
  .c0_ddr4_act_n                            (c0_ddr4_act_n                ),  // output wire c0_ddr4_act_n
  .c0_ddr4_ck_c                             (c0_ddr4_ck_c                 ),  // output wire [0 : 0] c0_ddr4_ck_c
  .c0_ddr4_ck_t                             (c0_ddr4_ck_t                 ),  // output wire [0 : 0] c0_ddr4_ck_t
  .c0_ddr4_ui_clk                           (c0_ddr4_ui_clk               ),  // output wire c0_ddr4_ui_clk
  .c0_ddr4_ui_clk_sync_rst                  (c0_ddr4_ui_clk_sync_rst      ),  // output wire c0_ddr4_ui_clk_sync_rst
  .c0_ddr4_app_en                           (c0_ddr4_app_en               ),  // input  wire c0_ddr4_app_en
  .c0_ddr4_app_hi_pri                       ('d0                          ),  // input  wire c0_ddr4_app_hi_pri
  .c0_ddr4_app_wdf_end                      (c0_ddr4_app_wdf_end          ),  // input  wire c0_ddr4_app_wdf_end
  .c0_ddr4_app_wdf_wren                     (c0_ddr4_app_wdf_wren         ),  // input  wire c0_ddr4_app_wdf_wren
  .c0_ddr4_app_rd_data_end                  (c0_ddr4_app_rd_data_end      ),  // output wire c0_ddr4_app_rd_data_end
  .c0_ddr4_app_rd_data_valid                (c0_ddr4_app_rd_data_valid    ),  // output wire c0_ddr4_app_rd_data_valid
  .c0_ddr4_app_rdy                          (c0_ddr4_app_rdy              ),  // output wire c0_ddr4_app_rdy
  .c0_ddr4_app_wdf_rdy                      (c0_ddr4_app_wdf_rdy          ),  // output wire c0_ddr4_app_wdf_rdy
  .c0_ddr4_app_addr                         (c0_ddr4_app_addr             ),  // input  wire [29 : 0] c0_ddr4_app_addr
  .c0_ddr4_app_cmd                          (c0_ddr4_app_cmd              ),  // input  wire [2 : 0] c0_ddr4_app_cmd
  .c0_ddr4_app_wdf_data                     (c0_ddr4_app_wdf_data         ),  // input  wire [511 : 0] c0_ddr4_app_wdf_data
  .c0_ddr4_app_wdf_mask                     (c0_ddr4_app_wdf_mask         ),  // input  wire [63 : 0] c0_ddr4_app_wdf_mask
  .c0_ddr4_app_rd_data                      (c0_ddr4_app_rd_data          ),  // output wire [511 : 0] c0_ddr4_app_rd_data
  .sys_rst                                  (c0_ddr4_sys_rst              )   // input   wire sys_rst//high active
);

endmodule
