module para_ini_rom (
    input               clk         ,
    input               rst         ,
    input               vio_switch  ,
    output logic [31:0] addr1       ,
    output logic [31:0] data1       ,
    output logic        valid1      ,
    output     logic [15:0]cnt_o 
);
parameter DATA_LENGTH = 24;
    logic [31:0]rom_addr[DATA_LENGTH-1:0];
    logic [31:0]rom_data[DATA_LENGTH-1:0];

    initial
    begin
        $readmemh("rom_ADDR.dat",rom_addr,0,DATA_LENGTH-1); // $readmemb 2进制
        $readmemh("rom_DATA.dat",rom_data,0,DATA_LENGTH-1); // $readmemb 2进制
    end
logic vio_switch_r;
logic rd_en;
always @(posedge clk) vio_switch_r<=vio_switch;
always @(posedge clk) begin
    if(rst)
        rd_en<=0;
    else if(cnt_o==DATA_LENGTH-1)
        rd_en<=0;
    else if(~vio_switch_r & vio_switch)
        rd_en<= 1;
 
end
always @(posedge clk) begin
    if(rst)
        cnt_o<=0;
    else if(cnt_o==DATA_LENGTH-1)
        cnt_o<=0;
    else if(rd_en)
        cnt_o<=cnt_o+1;   
end

always @(posedge clk) begin
    if(rd_en)begin
        addr1   <=rom_addr[cnt_o];
        data1   <=rom_data[cnt_o];
        valid1  <=1;
    end
    else begin
        addr1   <=0;
        data1   <=0;
        valid1  <=0;
    end

end

ila_inirom ila_inirom (
	.clk(clk), // input wire clk


	.probe0(rd_en), // input wire [0:0]  probe0  
	.probe1(rst), // input wire [0:0]  probe1 
	.probe2(vio_switch), // input wire [0:0]  probe2 
	.probe3(valid1), // input wire [0:0]  probe3 
	.probe4(addr1), // input wire [31:0]  probe4 
	.probe5(data1), // input wire [31:0]  probe5 
	.probe6(cnt_o) // input wire [15:0]  probe6
);


endmodule