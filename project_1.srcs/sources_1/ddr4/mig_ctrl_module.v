module mig_ctrl_module #(
	parameter	            				FIFO_DATA_WIDTH	= 128	,	
	parameter	            				FIFO_ADDR_WIDTH	= 30	,	
	parameter	            				MIG_DATA_WIDTH	= 512	,	
	parameter	            				MIG_ADDR_WIDTH	= 30		
)(
	input                   				ui_clk				    ,	
    input                   				ui_clk_sync_rst		    ,	
	input               					init_calib_complete	    ,   
    input   	           					wr_fifo_wr_clk  	    ,  
    input   	           					wr_fifo_wr_req  	    ,  
    input   	[FIFO_DATA_WIDTH - 1:0]		wr_fifo_wr_data 	    ,  
    input   	           					wr_fifo_rst			    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]  	wr_b_addr  			    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]  	wr_e_addr  			    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]		wr_len    			    ,  
    output  	[8:0]						wr_fifo_num     	    ,  	
    output  	    						wr_fifo_rdy             ,  	
    input   	            				rd_fifo_rd_clk  	    ,  
    input   	            				rd_fifo_rd_req  	    ,  
    output  	[FIFO_DATA_WIDTH - 1:0]		rd_fifo_rd_data 	    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_b_addr 			    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_e_addr 			    ,  
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_len    			    ,  
    input   	        					rd_fifo_rst			    ,  
    output  	[9:0]						rd_fifo_num     	    ,
    output  	 reg   						rd_fifo_rdy             ,  				  
    input                   				app_rdy				    ,	
	output	                				app_en				    ,	
    output		[2:0]     					app_cmd				    ,	
    output		[MIG_ADDR_WIDTH - 1:0]		app_addr			    ,	
	input	    [MIG_DATA_WIDTH - 1:0]   	app_rd_data             ,	
	input									app_rd_data_end         ,	
	input									app_rd_data_valid       ,	
    input                   				app_wdf_rdy			    ,	
    output	                				app_wdf_wren		    ,	
	output									app_wdf_end			    ,	
 	output		[(MIG_DATA_WIDTH/8) - 1:0]	app_wdf_mask		    ,
    output		[MIG_DATA_WIDTH - 1:0]		app_wdf_data		    ,
    input    	[MIG_ADDR_WIDTH - 1:0 ]     rd_fifo_num_len         ,
    input       [MIG_ADDR_WIDTH - 1:0 ]     app_addr_prestore_len                 //prestore data_num in ddr4
);
//reg/wire define
    reg                                     read_valid              ;   
    wire									wr_burst_req		    ;	
    wire	[FIFO_ADDR_WIDTH - 1:0]			wr_burst_addr		    ;	
    wire									wr_burst_busy		    ;	
    wire									wr_burst_done   	    ;	
    wire	[MIG_DATA_WIDTH - 1:0]			wr_burst_data		    ;					
    wire									wr_burst_ack		    ;   
    wire	[FIFO_ADDR_WIDTH - 1:0]			wr_burst_len		    ;	
    wire									rd_burst_req		    ;	
    wire	[FIFO_ADDR_WIDTH - 1:0]			rd_burst_addr		    ;	
    wire									rd_burst_busy   	    ;	
    wire									rd_burst_done   	    ;	
    wire	[MIG_DATA_WIDTH - 1:0]   		rd_burst_data           ;	
    wire									rd_burst_ack		    ;	
    wire	[FIFO_ADDR_WIDTH - 1:0]			rd_burst_len		    ;	
    wire                                    rd_rdy                  ;

    wire									app_en_wr   		    ; 	
    wire	[2:0]     						app_cmd_wr  		    ; 		
    wire	[MIG_ADDR_WIDTH - 1:0]			app_addr_wr 		    ;
    wire									app_en_rd			    ; 	
    wire	[2:0]     						app_cmd_rd  		    ;
    wire	[MIG_ADDR_WIDTH - 1:0]			app_addr_rd 		    ;
//assign define     
    assign	app_en	 = rd_burst_busy ?  app_en_rd   : app_en_wr		; 
    assign  app_cmd	 = rd_burst_busy ?  app_cmd_rd  : app_cmd_wr	; 
    assign  app_addr = rd_burst_busy ?  app_addr_rd : app_addr_wr	;
    
     always@(posedge ui_clk) begin
        if(ui_clk_sync_rst)begin
            rd_fifo_rdy <= 'd0					       ; 
        end
         else begin
            rd_fifo_rdy <= rd_rdy && read_valid         ;
         end
       end
   
//read_valid contorl
    always@(posedge ui_clk) begin
        if(ui_clk_sync_rst)begin
            read_valid <= 'd0					       ; 
        end
        else if(app_addr >= app_addr_prestore_len - 1'b1) begin        //app_addr_prestore_len=1536
            read_valid <= 1'b1				          ;
        end
        else begin
            read_valid <= read_valid		          ;
        end    
    end

fifo_ctrl_moudle #(
	.FIFO_DATA_WIDTH						(FIFO_DATA_WIDTH	),	
	.FIFO_ADDR_WIDTH						(FIFO_ADDR_WIDTH	),	
	.MIG_DATA_WIDTH							(MIG_DATA_WIDTH		),	
	.MIG_ADDR_WIDTH							(MIG_ADDR_WIDTH		)	
)
u_fifo_ctrl_moudle(
	.ui_clk									(ui_clk				),	
    .ui_clk_sync_rst						(ui_clk_sync_rst	),	
	.init_calib_complete					(init_calib_complete),	
    .wr_fifo_wr_clk  						(wr_fifo_wr_clk		),  
    .wr_fifo_wr_req  						(wr_fifo_wr_req		),  
    .wr_fifo_wr_data 						(wr_fifo_wr_data	),  
    .wr_fifo_rst							(wr_fifo_rst		),  
    .wr_b_addr  							(wr_b_addr			),  
    .wr_e_addr  							(wr_e_addr			),  
    .wr_len    								(wr_len				),  
    .wr_fifo_num     						(wr_fifo_num		),  
    .wr_rdy     						    (wr_fifo_rdy		),  	
    .rd_fifo_rd_clk  						(rd_fifo_rd_clk  	),  
    .rd_fifo_rd_req  						(rd_fifo_rd_req  	),  
    .rd_fifo_rd_data 						(rd_fifo_rd_data 	),  
    .rd_b_addr 								(rd_b_addr 			),  
    .rd_e_addr 								(rd_e_addr 			),  
    .rd_len    								(rd_len    			),  
    .rd_fifo_rst							(rd_fifo_rst		),  
    .rd_fifo_num     						(rd_fifo_num     	),  
    .rd_rdy          						(rd_rdy         	),    
    .read_valid      						(read_valid			),	
	.wr_burst_busy							(wr_burst_busy		),	
	.wr_burst_done   						(wr_burst_done  	),	
	.wr_burst_ack							(wr_burst_ack		),  
	.wr_burst_data							(wr_burst_data		),						
	.wr_burst_req							(wr_burst_req		),	
	.wr_burst_addr							(wr_burst_addr		),	
	.wr_burst_len							(wr_burst_len		),	
	.rd_burst_busy   						(rd_burst_busy  	),	
	.rd_burst_done   						(rd_burst_done  	),	
	.rd_burst_ack							(rd_burst_ack		),	
	.rd_burst_data      					(rd_burst_data  	),	
	.rd_burst_req							(rd_burst_req		),	
	.rd_burst_addr							(rd_burst_addr		),	
	.rd_burst_len							(rd_burst_len		),
	.rd_fifo_num_len                        ( rd_fifo_num_len   ) 	
);

wr_ctrl_module #( 
	.DATA_WIDTH								(MIG_DATA_WIDTH		),	
	.ADDR_WIDTH								(MIG_ADDR_WIDTH		)	
)
u_wr_ctrl_module(         
    .ui_clk									(ui_clk				),	
    .ui_clk_sync_rst						(ui_clk_sync_rst	),	     					                        
	.wr_burst_start							(wr_burst_req		),	
	.wr_burst_len							(wr_burst_len		),	
	.wr_burst_addr							(wr_burst_addr		),	
	.wr_burst_data							(wr_burst_data		),	
	.wr_burst_ack							(wr_burst_ack		),	
	.wr_burst_done							(wr_burst_done		),
	.wr_burst_busy							(wr_burst_busy		),	
					 					    
    .app_en									(app_en_wr			),
    .app_cmd								(app_cmd_wr			),
    .app_addr								(app_addr_wr		),								
	.app_rdy								(app_rdy			),	
    .app_wdf_rdy							(app_wdf_rdy		),	
    .app_wdf_wren							(app_wdf_wren		),	
	.app_wdf_end							(app_wdf_end		),	
 	.app_wdf_mask							(app_wdf_mask		),
    .app_wdf_data							(app_wdf_data		)	
);					
						
rd_ctrl_module #( 					
	.DATA_WIDTH								(MIG_DATA_WIDTH		),	
	.ADDR_WIDTH								(MIG_ADDR_WIDTH		)	
)					
u_rd_ctrl_module(         					
    .ui_clk									(ui_clk				),	
    .ui_clk_sync_rst						(ui_clk_sync_rst	),	  					 		                                   
	.rd_burst_start							(rd_burst_req		),								
	.rd_burst_len							(rd_burst_len		),								
	.rd_burst_addr							(rd_burst_addr		),								
	.rd_burst_data							(rd_burst_data		),								
	.rd_burst_ack							(rd_burst_ack		),								
	.rd_burst_done							(rd_burst_done		),
	.rd_burst_busy							(rd_burst_busy		),					 		              
    .app_en									(app_en_rd			),
    .app_cmd								(app_cmd_rd			),
    .app_addr								(app_addr_rd		),			
    .app_rdy								(app_rdy			),		
	.app_rd_data        					(app_rd_data		),
	.app_rd_data_end    					(app_rd_data_end	),
	.app_rd_data_valid  					(app_rd_data_valid	)
);
endmodule