module rd_ctrl_module #
( 
	parameter	 					    DATA_WIDTH	= 512	,		
	parameter	 					    ADDR_WIDTH	= 30			
)	
(   
//时钟与复位-------------------------------------------------       
    input                   			ui_clk				,		
    input                   			ui_clk_sync_rst		,		
//用户端信号------------------------------------------------- 	
	input								rd_burst_start		,  //rd_burst_req		
	input	[ADDR_WIDTH - 1:0]			rd_burst_len		,  //rd_burst_len		
	input	[ADDR_WIDTH - 1:0]			rd_burst_addr		,  //rd_burst_addr		
	output	[DATA_WIDTH - 1:0]			rd_burst_data		,  //rd_burst_data		
	output								rd_burst_ack		,  //rd_burst_ack			
	output	reg							rd_burst_done		,  //rd_burst_done   	
	output	reg							rd_burst_busy		,  //rd_burst_busy		
//MIG端控制信号----------------------------------------------	
    output	reg                			app_en				,		
    input                   			app_rdy				,		
    output		[2:0]     				app_cmd				,		
    output	reg	[ADDR_WIDTH - 1:0]		app_addr			,		
	input	    [DATA_WIDTH - 1:0]   	app_rd_data         ,		
	input								app_rd_data_end     ,		
	input								app_rd_data_valid   		
);
 
//parameter define
localparam								READ =  'd1            ;				
//reg define   
reg				[ADDR_WIDTH - 1:0]		rd_addr_cnt			   ;		
reg				[ADDR_WIDTH - 1:0]		rd_data_cnt			   ;		
reg				[ADDR_WIDTH - 1:0]		rd_burst_len_r		   ;		
reg				[ADDR_WIDTH - 1:0]		rd_burst_addr_r		   ;		
reg										rd_burst_start_r	   ;

reg                                     app_en_continuous      ;
//wire define					
wire									rd_addr_last		   ;		
wire									rd_data_last		   ;		
wire                                    rd_burst_start_second  ;
wire                                    rd_burst_last_first16  ;
wire                                    rd_burst_cnt_en        ;

assign app_cmd = READ;
assign rd_burst_data = app_rd_data;				              
assign rd_addr_last = app_en && app_rdy && (rd_addr_cnt == rd_burst_len_r + 'd1)   ;
assign rd_burst_last_first16= rd_burst_cnt_en && (rd_addr_cnt == ('d16 - 'd1))     ;
assign rd_burst_start_second = rd_burst_cnt_en && (rd_addr_cnt == 'd17)            ;
assign rd_data_last = app_rd_data_valid && (rd_data_cnt == rd_burst_len_r - 'd1)   ;
assign rd_burst_ack = app_rd_data_valid;
assign  rd_burst_cnt_en=app_en_continuous && app_rdy;


always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		app_en_continuous <= 'd0;
	else if(rd_burst_start_r )
		app_en_continuous <= 'd1;		
	else if(rd_addr_last )
		app_en_continuous <= 'd0;
	else 
		app_en_continuous <= app_en_continuous;		
end

//锁存请求信号
always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		rd_burst_start_r <= 'd0;
	else 
		rd_burst_start_r <= rd_burst_start;		
end

//锁存突发长度
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_burst_len_r <= 'd0;
	else if(rd_burst_start)
		rd_burst_len_r <= rd_burst_len;
end
 
//锁存突发地址
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_burst_addr_r <= 'd0;
	else if(rd_burst_start)
		rd_burst_addr_r <= rd_burst_addr;
end

//app_en控制：突发开始时一直拉高，直到突发结束   
always @(posedge ui_clk) begin
	if(ui_clk_sync_rst)
		app_en <= 0;
	else if(rd_burst_start_r|| rd_burst_start_second)
		app_en <= 1;
	else if(rd_addr_last|| rd_burst_last_first16)
		app_en <= 0;
	else 
		app_en <= app_en;		
end

//突发读忙状态，拉高表示其处于突发读状态
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_burst_busy <= 'd0;
	else if(rd_burst_start)
		rd_burst_busy <= 'd1;				
	else if(rd_burst_done)
		rd_burst_busy <= 'd0;				
	else 
		rd_burst_busy <= rd_burst_busy;		
end
//读取地址
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        app_addr <= 'd0;
	else if(rd_burst_start_r)					
		app_addr <= rd_burst_addr_r;		
	else if(app_en && app_rdy)	
		app_addr <= app_addr + 'd8;		
	else 
		app_addr <= app_addr;
end
//突发读完成信号
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_burst_done <= 'd0;
	else if(rd_addr_last)  //此处做修改rd_data_last
		rd_burst_done <= 'd1;				
	else 
		rd_burst_done <= 'd0;		
end
//读出地址个数计数（读取突发长度计数器）
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_addr_cnt <= 'd0;
	else if(rd_addr_last)
		rd_addr_cnt <= 'd0;
	//else if(app_en && app_rdy)begin
 else if(app_en_continuous && app_rdy)begin
		rd_addr_cnt <= rd_addr_cnt + 'd1;
	end
	else 
		rd_addr_cnt <= rd_addr_cnt;
end
//读出数据个数计数
always @(posedge ui_clk) begin
    if(ui_clk_sync_rst)
        rd_data_cnt <= 'd0;
	else if(rd_data_last)
		rd_data_cnt <= 'd0;
	else if(app_rd_data_valid)begin
		rd_data_cnt <= rd_data_cnt + 'd1;
	end
	else 
		rd_data_cnt <= rd_data_cnt;
end
endmodule