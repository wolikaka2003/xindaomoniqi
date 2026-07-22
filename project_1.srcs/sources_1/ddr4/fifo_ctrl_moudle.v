module fifo_ctrl_moudle #(
	parameter	integer				FIFO_DATA_WIDTH	= 128		,	
	parameter	integer				FIFO_ADDR_WIDTH	= 30		,	
	parameter	integer				MIG_DATA_WIDTH	= 512		,	
	parameter	integer				MIG_ADDR_WIDTH	= 30			
)(
//时钟和复位 -----------------------------------------------------
	input                   				ui_clk				,	
    input                   				ui_clk_sync_rst		,	
	input               					init_calib_complete	,   
	//写fifo信号-------------------------------------------------
    input   	           					wr_fifo_wr_clk  	,   
    input   	           					wr_fifo_wr_req  	,   
    input   	[FIFO_DATA_WIDTH - 1:0]		wr_fifo_wr_data 	,   
    input   	           					wr_fifo_rst			,   
    input   	[FIFO_ADDR_WIDTH - 1:0]  	wr_b_addr  			,   
    input   	[FIFO_ADDR_WIDTH - 1:0]  	wr_e_addr  			,   
    input   	[FIFO_ADDR_WIDTH - 1:0]		wr_len    			,   
    output  	[8:0]						wr_fifo_num     	,   
    output  	    						wr_rdy          	,   
	//读fifo信号-------------------------------------------------		
    input   	            				rd_fifo_rd_clk  	,   
    input   	            				rd_fifo_rd_req  	,   
    output  	[FIFO_DATA_WIDTH - 1:0]		rd_fifo_rd_data 	,   
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_b_addr 			,   
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_e_addr 			,   
    input   	[FIFO_ADDR_WIDTH - 1:0]		rd_len    			,   
    input   	        					rd_fifo_rst			,   
    output  	[9:0]						rd_fifo_num     	,   
    input  	    [MIG_ADDR_WIDTH - 1:0 ]     rd_fifo_num_len     ,
    output  	    						rd_rdy          	,    
	//控制信号----------------------------------------------------	
    input               					read_valid      	,
	//突发写模块 ------------------------------------------------
	input									wr_burst_busy		,	
	input									wr_burst_done   	,	
	input									wr_burst_ack		,   
	output		[MIG_DATA_WIDTH - 1:0]		wr_burst_data		,						
	output		[FIFO_ADDR_WIDTH - 1:0]		wr_burst_len		,			
	output	reg								wr_burst_req		,	
	output	reg	[FIFO_ADDR_WIDTH - 1:0]		wr_burst_addr		,	
	//突发读模块 ------------------------------------------------
	input									rd_burst_busy   	,	
	input									rd_burst_done   	,	
	input									rd_burst_ack		,	
	output		[FIFO_ADDR_WIDTH - 1:0]		rd_burst_len		,	
	input		[MIG_DATA_WIDTH - 1:0]   	rd_burst_data       ,	
	output	reg								rd_burst_req		,	
	output	reg	[FIFO_ADDR_WIDTH - 1:0]		rd_burst_addr		
);

//reg define 
  (* DONT_TOUCH= "TRUE" *)    reg                            wr_fifo_wr_req_r   ;
  (* DONT_TOUCH= "TRUE" *)	  reg   [FIFO_DATA_WIDTH - 1:0]	 wr_fifo_wr_data_r  ; 
  (* DONT_TOUCH= "TRUE" *)    reg   [MIG_DATA_WIDTH - 1:0]   rd_burst_data_r    ;  
  (* DONT_TOUCH= "TRUE" *)    reg   	                     rd_burst_ack_r     ; 
//wire define 
    wire                                                     almost_full        ;
    wire                                                     empty              ;        
    wire                                                     almost_empty       ;

    reg                                                      r_wr_fifo_rst      ;
    reg                                                      r_rd_fifo_rst      ;
////timing requriment-slack    
//    always@(posedge wr_fifo_wr_clk) begin
//        r_wr_fifo_rst    <=   wr_fifo_rst                   ;
//        r_rd_fifo_rst    <=   rd_fifo_rst                   ;
//    end
//logic define
    assign     rd_rdy           =      ~almost_empty              ;
    assign     wr_rdy           =      ~almost_full               ;
    assign	   wr_burst_len     =     wr_len                      ;
    assign	   rd_burst_len     =     rd_len                      ;
    
always@(posedge wr_fifo_wr_clk) begin
    if(wr_fifo_rst)begin
        wr_fifo_wr_data_r <= 'd0;
        wr_fifo_wr_req_r  <= 'd0;
        end
    else   begin
        wr_fifo_wr_data_r <=wr_fifo_wr_data;
        wr_fifo_wr_req_r <=wr_fifo_wr_req;
      end
end

  always@(posedge ui_clk) begin
    if(ui_clk_sync_rst)begin
        rd_burst_data_r <= 'd0;
        rd_burst_ack_r  <= 'd0;
        end
    else   begin
        rd_burst_data_r <=rd_burst_data;
        rd_burst_ack_r <=rd_burst_ack;
      end
end
 
always@(posedge ui_clk)begin
    if(ui_clk_sync_rst)begin
        wr_burst_req <= 'd0;
        rd_burst_req <= 'd0;
    end
    else if(init_calib_complete) begin
		if(~wr_burst_busy && ~rd_burst_busy)begin	 
		    if((wr_fifo_num >= 'd96) && ~wr_burst_req && ~rd_burst_req)begin   	
				wr_burst_req <= 'd1;   			
				rd_burst_req <= 'd0;
		    end
		    else if((rd_fifo_num < rd_fifo_num_len) && read_valid && ~rd_burst_req && ~wr_burst_req)begin  
			 	wr_burst_req <= 'd0;
			 	rd_burst_req <= 'd1;   			
		    end
			else begin
				wr_burst_req <= 'd0;
				rd_burst_req <= 'd0;
			end
		end
		else begin		
			wr_burst_req <= 'd0;
			rd_burst_req <= 'd0;				
		end
   	end
    else begin			
		wr_burst_req <= 'd0;
		rd_burst_req <= 'd0;
	end
end
 
always@(posedge ui_clk)begin
    if(ui_clk_sync_rst)
        wr_burst_addr <= wr_b_addr;
//    else if(wr_fifo_rst)    
//        wr_burst_addr <= wr_b_addr;								
    else if(wr_burst_done) 										
        begin
            if(wr_burst_addr < (wr_e_addr - (wr_len) * 'd8))        
                wr_burst_addr <= wr_burst_addr + (wr_len) * 'd8;	
            else        
                wr_burst_addr <= wr_b_addr;						
        end
     else begin
        wr_burst_addr <= wr_burst_addr;
        end
end		
 
always@(posedge ui_clk)begin
    if(ui_clk_sync_rst)
        rd_burst_addr <= rd_b_addr;
//    else if(rd_fifo_rst)
//        rd_burst_addr <= rd_b_addr;
    else if(rd_burst_done) 										
        begin
            if(rd_burst_addr < (rd_e_addr - (rd_len) * 'd8))        
                rd_burst_addr <= rd_burst_addr +(rd_len) * 'd8;	
            else    
                rd_burst_addr <= rd_b_addr;						
        end
    else begin
        rd_burst_addr <= rd_burst_addr;	
    end
end

//wr_FIFO
wr_fifo_w128r512d1024	wr_fifo_w128r512d1024_inst (
	.wr_clk				(wr_fifo_wr_clk		    ),           
	.wr_rst				(wr_fifo_rst		    ),           
	.wr_en				(wr_fifo_wr_req_r		),           
	.din				(wr_fifo_wr_data_r  	),           
	.rd_clk				(ui_clk				    ),           
	.rd_rst				(ui_clk_sync_rst        ),   
	.rd_en				(wr_burst_ack		    ),           
	.dout				(wr_burst_data		    ),           
	.full				(					    ),
	.almost_full        (almost_full            ),               
	.empty				(					    ),           
	.rd_data_count		(wr_fifo_num		    )		
);

//rd_FIFO
rd_fifo_w5125r128d1024	rd_fifo_w5125r128d1024_inst (
	.wr_clk				(ui_clk				    ),             
	.wr_rst				(ui_clk_sync_rst        ),       
	.din				(rd_burst_data_r	    ),             
	.wr_en				(rd_burst_ack_r		    ),             	
	.rd_clk				(rd_fifo_rd_clk		    ),             
	.rd_rst				(rd_fifo_rst		    ),             
	.rd_en				(rd_fifo_rd_req  	    ),             
	.dout				(rd_fifo_rd_data	    ),             	
	.full				(					    ),             
	.empty				(empty	      		    ),
	.almost_empty       (almost_empty           ),              
	.wr_data_count		(rd_fifo_num		    )	
);

endmodule