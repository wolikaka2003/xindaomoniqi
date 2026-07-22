`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:55:24 01/15/2024 
// Design Name: 
// Module Name:    SIPL193SP6 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module SPI_module(
    input        clk,
    input        rst,
    input [7:0] data,
    input        change,
    output reg    busy,
    output reg wrdone=1'b0,
    output reg spi_cs,
    output reg spi_clk,
    output reg spi_mosi,
    input wire  spi_miso,
    output reg [7:0]rd_8b 
    );




//判断频点是否发生改变
reg[1:0]  change_reg;
always @(posedge clk or negedge rst)
begin
    if(!rst)begin
        change_reg<=0;
    end
    else begin
        change_reg<={change_reg[0],change};
    end
end







parameter shut=4'h0;
parameter open=4'h1;
parameter work=4'h2;
parameter chck=4'h3;
parameter jump=4'h4;
parameter free=4'h5;

reg[3:0] state=0;
reg[31:0]clk_cnt=0;

always@(posedge clk)begin
if(state==free)
  busy <= 1'b0;
  else
    busy <= 1'b1;
end
localparam PERD = 9;
always @(posedge clk or negedge rst)
begin
    if(!rst)
    begin
        clk_cnt<=0;
        state<=shut;
    end
    else case(state)
    shut:begin
        spi_cs<=1;
        spi_clk<=0;
        spi_mosi<=0;
        clk_cnt<=0;
        state<=open;
    end
    open:begin
            clk_cnt<=clk_cnt+1;
            if(clk_cnt == 32'd30)begin//延时600ms，开始送数  30_000_000
                clk_cnt<=0;
                state<=work;   
		  //  state<=rback;   //芯片的地址的地址全部默认为0，不需要回读。。。。。
            end
    end
    work:begin

           state<=free;
               
    end
    jump:begin
           clk_cnt<=clk_cnt+1;
          case(clk_cnt)
            PERD:spi_cs<=0;	    
            PERD*2:spi_clk<=0;
            PERD*3:spi_mosi<=data[7];
            PERD*4:spi_clk<=1;    
            PERD*5:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*6:spi_mosi<=data[6];
            PERD*7:spi_clk<=1;    
            PERD*8:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*9:spi_mosi<=data[5];
            PERD*10:spi_clk<=1;    
            PERD*11:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*12:spi_mosi<=data[4];
            PERD*13:spi_clk<=1;   
            PERD*14:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*15:spi_mosi<=data[3];
            PERD*16:spi_clk<=1; 
            PERD*17:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*18:spi_mosi<=data[2];
            PERD*19:spi_clk<=1;
            PERD*20:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*21:spi_mosi<=data[1];
            PERD*22:spi_clk<=1;  
            PERD*23:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
            PERD*24:spi_mosi<=data[0];
            PERD*25:spi_clk<=1;
            PERD*26:begin
                spi_clk<=0;
                rd_8b<={rd_8b,spi_miso};
            end
		  
            PERD*27:spi_cs<=1;//
            PERD*27+1:begin clk_cnt<=0;  state<=free;wrdone<= 1'b1; end//一个寄存器发送完成，计数器清零
            endcase
		  
    end
    chck:begin//检测锁定指示的状态,延时检测
            clk_cnt<=0;
            state<=free;

    end
    free:begin
            if(change_reg==2'b01)begin//频点发生改变，重新送数
                state<=jump;
                wrdone <= 1'b0;
                end
		  else 
                state <= free;
    end
    
    endcase
end


endmodule
