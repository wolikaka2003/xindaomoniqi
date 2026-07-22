module wr_ctrl_module #
( 
	parameter	    					DATA_WIDTH	= 512	,		
	parameter	    					ADDR_WIDTH	= 30			
)(  
//时钟与复位-------------------------------------------------       	
    input                   			ui_clk				,		
    input                   			ui_clk_sync_rst		,		
//用户端信号------------------------------------------------- 	
	input								wr_burst_start		,  //wr_burst_req		
	input	[ADDR_WIDTH - 1:0]			wr_burst_len		,  //wr_burst_len		
	input	[ADDR_WIDTH - 1:0]			wr_burst_addr		,  //wr_burst_addr		
	input	[DATA_WIDTH - 1:0]			wr_burst_data		,  //wr_burst_data					
	output								wr_burst_ack		,  //wr_burst_ack							
	output	reg							wr_burst_done		,  //wr_burst_done		
	output	reg							wr_burst_busy		,  //wr_burst_busy		
//MIG端控制信号----------------------------------------------	
    output	reg                			app_en				,		
    input                   			app_rdy				,		
    output		[2:0]     				app_cmd				,		
    output	reg	[ADDR_WIDTH - 1:0]		app_addr			,		
    input                   			app_wdf_rdy			,		
    output	                			app_wdf_wren		,		
	output								app_wdf_end			,		
 	output		[(DATA_WIDTH/8) - 1:0]	app_wdf_mask		,		
    output		[DATA_WIDTH - 1:0]		app_wdf_data				
);
 
//parameter define
localparam								WRITE =  'd0            ;				
//reg define    
reg				[ADDR_WIDTH - 1:0]		wr_burst_cnt		    ;		
reg				[ADDR_WIDTH - 1:0]		wr_burst_len_r		    ;		
reg				[ADDR_WIDTH - 1:0]		wr_burst_addr_r		    ;		
reg										wr_burst_start_r	    ;	

reg                                     app_en_continuous       ;
//wire define					
wire									wr_burst_last		    ;	
wire									wr_burst_last_first16	;
wire                                    wr_burst_start_second   ;
wire                                    wr_burst_cnt_en         ;


assign app_wdf_mask     =   'd0	          ;
assign app_cmd          =   WRITE         ;				              
assign app_wdf_wren     =   wr_burst_ack  ;
assign app_wdf_data     =   wr_burst_data ; 
assign app_wdf_end      =   app_wdf_wren  ; 

assign wr_burst_last = app_wdf_wren && (wr_burst_cnt == wr_burst_len_r+ 'd1) ;
assign wr_burst_last_first16 = wr_burst_cnt_en && (wr_burst_cnt == ('d16- 'd1)) ;
assign wr_burst_start_second = wr_burst_cnt_en && (wr_burst_cnt == 'd17) ;
assign wr_burst_ack = app_en && app_wdf_rdy && app_rdy;
assign wr_burst_cnt_en = app_en_continuous && app_wdf_rdy && app_rdy;

always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		wr_burst_start_r <= 'd0;
	else 
		wr_burst_start_r <= wr_burst_start;		
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        wr_burst_len_r <=  'd0;
	else if(wr_burst_start)
		wr_burst_len_r <= wr_burst_len;
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        wr_burst_addr_r <=  'd0;
	else if(wr_burst_start)
		wr_burst_addr_r <= wr_burst_addr;
end
 
always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		app_en <= 'd0;
	else if(wr_burst_start_r || wr_burst_start_second)
		app_en <= 'd1;		
	else if(wr_burst_last || wr_burst_last_first16)
		app_en <= 'd0;
	else 
		app_en <= app_en;		
end

always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		app_en_continuous <= 'd0;
	else if(wr_burst_start_r )
		app_en_continuous <= 'd1;		
	else if(wr_burst_last )
		app_en_continuous <= 'd0;
	else 
		app_en_continuous <= app_en_continuous;		
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        wr_burst_busy <= 'd0;
	else if(wr_burst_start)
		wr_burst_busy <= 'd1;				
	else if(wr_burst_done)
		wr_burst_busy <= 'd0;				
	else 
		wr_burst_busy <= wr_burst_busy;		
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        app_addr <= 'd0;
	else if(wr_burst_start_r)					
		app_addr <= wr_burst_addr_r;	
	else if(app_wdf_wren)				
		app_addr <= app_addr + 'd8;		
	else 
		app_addr <= app_addr;
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        wr_burst_done <= 'd0;
	else if(wr_burst_last)
		wr_burst_done <= 'd1;				
	else 
		wr_burst_done <= 'd0;		
end

always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        wr_burst_cnt <= 'd0;
//	else if(app_wdf_wren)begin
	else if(wr_burst_cnt_en)begin
	//	if(wr_burst_cnt == wr_burst_len_r - 1)	
		if(wr_burst_cnt == wr_burst_len_r+ 'd1 )		
			wr_burst_cnt <= 'd0;					
		else
			wr_burst_cnt <= wr_burst_cnt + 'd1;
	end
	else 
		wr_burst_cnt <= wr_burst_cnt;
end
endmodule