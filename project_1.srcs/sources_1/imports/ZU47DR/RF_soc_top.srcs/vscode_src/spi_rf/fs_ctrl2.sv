`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/14 23:31:25
// Design Name: 
// Module Name: fs_ctrl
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


module fs_ctrl2(
  input                           clk   ,
  input rst,
  input             [  7: 0]     addr,
  input             [   7: 0]     t1_atten,

  input             [   7: 0]     fs_ctrl,
  input                           fs_ctrl_vlid,
  output                          spi_cs,
  output                          spi_clk,
  output                          spi_mosi,
  input                           spi_miso ,
  RF_board_reg.i1 rf_reg1
    ); 
    localparam           idel= 12'b1000_0000;
    localparam           fsend= 12'b10000_0000;
    localparam           sendheader= 12'b0000_0000;
    localparam           sendnco= 12'b0000_0001;
    localparam           sendnco1 = 12'b100000_0000;
    localparam           sendnco2 = 12'b1000000_0000;
    localparam           sendt1at= 12'b0000_0010;
    localparam           sendt2at= 12'b0000_0100;
    localparam           sendr1at= 12'b0000_1000;
    localparam           sendr2at= 12'b0001_0000;
    localparam           sendfsctrl= 12'b0010_0000;
    localparam           sendtail= 12'b0100_0000;


reg [8*7-1 :0]fs_ctrl_data;
reg send_vlid;
reg send_vlidr;
wire sendpose;
reg [11:0]state = idel;  
reg [7:0]spidata = 8'b0  ;
reg change = 1'b0;
wire wrdone;
wire busy  ;
reg [8*9-1:0]ask_back_data;//返回值
reg [8*9-1:0]ask_back_data_as='d0;
logic ask_end2;
always@(posedge clk)begin
    send_vlid <= wr_ena_d[1];
    send_vlidr <= send_vlid;
end
assign sendpose = send_vlid & !send_vlidr;
always@(posedge clk)begin
    //if(rf_reg1.wr_ena)
   //   fs_ctrl_data <= {8'haa,4'h0,addr,t1_atten,t2_atten,r1_atten,r2_atten,fs_ctrl,8'hbb};
      fs_ctrl_data <= ask_end2?   56'd0:{8'haa,8'hbb,ADDR_case,by2,by1,by0 ,8'hff};
end
logic ask_d;//查询标志
reg ask_start;
reg [1:0]wr_ena_d;
always @(posedge clk) begin
    wr_ena_d<={wr_ena_d,rf_reg1.wr_ena};
end
    logic [   7: 0]ADDR_case;
  logic [   7: 0]     by2;
  logic [   7: 0]     by1;
  logic [   7: 0]     by0;
always_comb begin
    rf_reg1.fed_bk1[23:0]=ask_back_data_as[8 +: 8*3];
    rf_reg1.fed_bk2[15:0]=ask_back_data_as[8*4 +:16]  ;
end
always_ff @(posedge clk) begin

    if(~wr_ena_d[1] &wr_ena_d[0])//一级解码
        ADDR_case<=rf_reg1.addr_rf;
        case(rf_reg1.addr_rf)
            8'd1:begin
                by0<=rf_reg1.fr_1[0       +:8];
                by1<=rf_reg1.fr_1[0+8     +:8];
                by2<=rf_reg1.fr_1[0+16    +:8];
            end
            8'd2:begin
                by0<=rf_reg1.fr_2[0       +:8];
                by1<=rf_reg1.fr_2[0+8     +:8];
                by2<=rf_reg1.fr_2[0+16    +:8];
            end
            8'd3:begin
                by0<=rf_reg1.trx_ste[0       +:8];
                by1<=rf_reg1.wk_ste[0     +:8];
                by2<=rf_reg1.wk_ste[0+8    +:8];
            end
            8'd4:begin//发射增益
                by0<='d0;
                by1<=rf_reg1.tx_atten[0     +:8];
                by2<=rf_reg1.tx_atten[0+8    +:8];
            end
            8'd5:begin
                by0<='d0;
                by1<=rf_reg1.rx_atten[0     +:8];
                by2<=rf_reg1.rx_atten[0+8    +:8];
            end
            8'd6:begin
                by0<='d0;
                by1<=rf_reg1.rx_agc[0     +:8];
                by2<=rf_reg1.rx_agc[0+8    +:8];
            end
            8'd7:begin
                by0<='d0;
                by1<='d0;
                by2<='d0;
            end
            8'd8:begin
                by2<=rf_reg1.ref_switch;
                by1<='d0;
                by0<='d0;
            end
            default:begin
                by0<='d0;
                by1<='d0;
                by2<='d0;
            end



        endcase
end

logic ask_end;//下降言指示查询发送完成
logic ask_end_d;
logic ask_end_flg;
always@(posedge clk)ask_end_d<=ask_end;
assign ask_end_flg= ask_end_d& (~ask_end);
logic [7:0]cnt_2us;
always_ff @( posedge clk ) begin  
    if(rst)
        cnt_2us<=0;
    else if(cnt_2us==100)//50m时钟
        cnt_2us<=0;
    
    else if(cnt_2us!=0)
        cnt_2us<=cnt_2us+1;
    else if(ask_end_flg)
        cnt_2us<=1;

end

assign ask_d= cnt_2us==100;



always@(posedge clk)begin
    case(state)
     idel : begin
      ask_start<=0;
      ask_end<=0;
         if(ask_d)
            state <= sendheader;
            
         else if(sendpose)begin
            state <= sendnco2;
            if(rf_reg1.addr_rf ==8'd7)//上升沿且地址判断是否为查询
                ask_end<=1;
            else 
                ask_end<=0;
         end
                
         else
            state <= idel;
     end
     sendheader: begin
        change<=0;
        ask_end2<=1;
        state<=sendnco;
     end
   
     sendnco :begin
      ask_start<=1;
      if(!busy)begin
        spidata <= 8'd0;//fs_ctrl_data[64+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendnco1;
         change <= 0;
     end 
     end  
     sendnco1:if(!busy)begin
        spidata <= 8'd0;//fs_ctrl_data[56+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendnco2;
         change <= 0;
     end   
     sendnco2:begin
        //ask_end<=(rf_reg1.addr_rf ==8'd7)& ? 1'b1:'d0;
        if(!busy)begin//7个byte================
            spidata <= fs_ctrl_data[48+:8];
            change <= 1;
        end
     
        else if(wrdone)begin
        state <= sendt1at;
         change <= 0;
    end
     end   
     sendt1at :if(!busy)begin
        spidata <= fs_ctrl_data[40+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendt2at;
        change <= 0;
     end   
     sendt2at : if(!busy)begin
        spidata <= fs_ctrl_data[32+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendr1at;
        change <= 0;
     end   
     sendr1at : if(!busy)begin
        spidata <= fs_ctrl_data[24+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendr2at;
        change <= 0;
     end   
     sendr2at:if(!busy)begin
        spidata <= fs_ctrl_data[16+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendfsctrl;
        change <= 0;
     end   
     sendfsctrl:if(!busy)begin
        spidata <= fs_ctrl_data[8+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= sendtail;
        change <= 0;
     end   
     sendtail:if(!busy)begin
        spidata <= fs_ctrl_data[0+:8];
        change <= 1;
     end
        else if(wrdone)begin
        state <= fsend;
        change <= 0;
     end   
     fsend:begin
      ask_start<=0;
      ask_end<=0;
          state <= idel;
        ask_end2<=0;
     end
     default: state <= idel;
    endcase
end
reg wrdone_d,ask_start_d;
always @(posedge clk) begin
   wrdone_d<=wrdone;
   ask_start_d<=ask_start;
end
wire[7:0] rd_8b;
wire end_flag;//结束标志 为1断言 ask_back_data
assign end_flag= ask_start_d&(~ask_start);
always @(posedge clk) begin
   if(rst)
      ask_back_data<=0;
   else if(wrdone& (~wrdone_d))
      ask_back_data<={ask_back_data,rd_8b};
end

always @(posedge clk) begin
    if(end_flag)
        ask_back_data_as<=ask_back_data;
end

 SPI_module spi_uu(
        .clk                                   (clk                          ),
        .rst                                   (1'b1                         ),
        .data                                  (spidata                      ),
        .change                                (change                       ),
        .busy                                  (busy                         ),
        .wrdone                                (wrdone                       ),
        .spi_cs                                (spi_cs                       ),
        .spi_clk                               (spi_clk                      ),
        .spi_mosi                              (spi_mosi                     ),
        .spi_miso                              (spi_miso                     ) ,
        .rd_8b(rd_8b)
    );

vio_rdback_pa vio_rdback_pa (
  .clk(clk),              // input wire clk
  .probe_in0(ask_back_data_as[0+8*8 +:8]),  // input wire [7 : 0] probe_in0
  .probe_in1(ask_back_data_as[0+8*7 +:8]),  // input wire [7 : 0] probe_in1
  .probe_in2(ask_back_data_as[0+8*6 +:8]),  // input wire [7 : 0] probe_in2
  .probe_in3(ask_back_data_as[0+8*5 +:8]),  // input wire [7 : 0] probe_in3
  .probe_in4(ask_back_data_as[0+8*4 +:8]),  // input wire [7 : 0] probe_in4
  .probe_in5(ask_back_data_as[0+8*3 +:8]),  // input wire [7 : 0] probe_in5
  .probe_in6(ask_back_data_as[0+8*2 +:8]),  // input wire [7 : 0] probe_in6
  .probe_in7(ask_back_data_as[0+8*1 +:8]),  // input wire [7 : 0] probe_in7
  .probe_in8(ask_back_data_as[0+8*0 +:8])  // input wire [7 : 0] probe_in8
);

ila_rf_spi ila_rf_spi (
	.clk(clk), // input wire clk


	.probe0(
        {
            spidata,
            change,
            busy     ,
            wrdone   ,
            spi_cs   ,
            spi_clk  ,
            spi_mosi ,
            spi_miso ,
            rd_8b,
            ask_d,
            ask_end_flg,
            cnt_2us,
            end_flag,
            ask_end2
        }
    ) // input wire [19:0] probe0
);

vio_RFreg vio_RFreg (
  .clk(clk),              // input wire clk
  .probe_in0(
    {
        rf_reg1.wr_ena    ,
        rf_reg1.fr_1      ,
        rf_reg1.fr_2      ,
        rf_reg1.wk_ste    ,
        rf_reg1.trx_ste   ,
        rf_reg1.tx_atten  ,
        rf_reg1.rx_atten  ,
        rf_reg1.rx_agc    ,
        
        rf_reg1.ref_switch,
        rf_reg1.addr_rf   
    }
  ),  // input wire [170 : 0] probe_in0
  .probe_in1(
    {
        rf_reg1.fed_bk1,
        rf_reg1.fed_bk2
    }
  )  // input wire [63 : 0] probe_in1
);


endmodule
