`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/06 09:53:50
// Design Name: 
// Module Name: general_spi_dri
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
module general_spi_dri#(
  parameter   REG_LEN   = 24
)
(
  // 系统接口
  input                       sys_clk		        ,			 
  input                       sys_rst 	            ,			 
  // 用户接口	          
  input                       i_spi_start	        ,			// 发送传输开始信号，一个高电平
  input               	      i_spi_end		        ,			// 发送传输结束信号，一个高电平
  input         [REG_LEN-1:0] i_data_send           , 		    // 要发送的数据
  output  reg                 o_trans_done	        ,			// 一次数据传输完成 
  output  reg   [32-1:0]      o_read_data           ,		
  output  reg                 o_read_vaild	        ,		    //数据读完后的有效信号    
  input         [5:0]         i_read_data_width     ,
  input         [5:0]         i_send_data_width     ,   
  // SPI物理接口      
  output  reg                 spi_sclk	            ,			// SPI时钟
  output  reg                 spi_csn   	        ,			// SPI片选信号,低电平有效
  output  reg                 spi_mosi	            ,			// SPI输出，用来给从机发送数据  
  input                       spi_miso              ,           // SPI输入，接收从机发送的数据
  output  reg				  clk04828_inout_sel	
);

    reg  [5:0]                ALL_WR_RD_WIDTH       ;
    reg  [REG_LEN:0]          shift_buff            ;
    reg  [9:0]                shift_counter         ;
    reg  [9:0]                wr_rd_counter         ;
    reg	 [1:0]	              cnt                   ;			//4分频计数器
    reg	 [4:0]	              bit_cnt_send          ;			//发送计数器
    reg                       spi_csn_0_1_0_flag    ;
    reg                       spi_csn_0_1_0_flag_r  ;     //一次发送结束后的 ssn low--high--low计数 

always @(posedge sys_clk)begin
	if(sys_rst)
		ALL_WR_RD_WIDTH <= 6'd0;						
	else 
	  ALL_WR_RD_WIDTH<=i_send_data_width+1'd1+i_read_data_width;		
end

//----------------------------生成spi_sclk时钟--------------------------//
//4分频计数器
always @(posedge sys_clk)begin
	if(sys_rst)
		cnt <= 2'd0;						
	else if(!spi_csn)begin
		if(cnt == 2'd3)
			cnt <= 2'd0;
		else
		cnt <= cnt + 1'b1;		
	end
	else 
		cnt <= 2'd0;	
end

always @(posedge sys_clk)begin
	if(sys_rst)
		spi_sclk <= 1'b0;			//模式0默认为低电平					
	else if(!spi_csn && (wr_rd_counter > 1))begin			//在SPI传输过程中
		if(cnt == 2'd1 )
			spi_sclk <= 1'b0;
		else if (cnt == 2'd3) //posedge
			spi_sclk <= 1'b1;
		else 
			spi_sclk <= spi_sclk;	
	end
	else 
		spi_sclk <= 1'b0;			//模式0默认为低电平		
end

//------------------------生成片选信号spi_csn 010-----------------------//
always @(posedge sys_clk)begin
	if(sys_rst)
		    spi_csn_0_1_0_flag <= 1'b0;					     
    else if(i_spi_end)
		    spi_csn_0_1_0_flag<= 1'b1 ;
    else 
        spi_csn_0_1_0_flag<= 1'b0 ;	
end

always @(posedge sys_clk)begin
	if(sys_rst)
		spi_csn_0_1_0_flag_r <= 1'b0;				      
    else
		spi_csn_0_1_0_flag_r<= spi_csn_0_1_0_flag;

end

always @(posedge sys_clk)begin
	if(sys_rst)
		spi_csn<= 1'b1;				                            //默认为高电平	     
	else if(i_spi_start || spi_csn_0_1_0_flag)	begin			//开始SPI准备传输，拉低片选信号
		spi_csn<= 1'b0;    
  end
  else if(o_trans_done || spi_csn_0_1_0_flag_r) begin
   spi_csn<= 1'b1;   
  end
	//拉高片选high_low_hig后，拉高片选信号，结束SPI传输
end

//-------------------------------发送数据过程------------------------------//

//移位寄存器获取数据,并计数
always @(posedge sys_clk)begin
	if(sys_rst) begin
        shift_buff      <=  'd0;
        shift_counter   <=  'd0;
    end
	else if(i_spi_start)	begin			//开始SPI准备传输，移位寄存器获取数据
        shift_buff[REG_LEN-1:0] <= i_data_send;
      end
	else if((cnt == 2'd2) && (!spi_csn) && (wr_rd_counter < (i_send_data_width + 1'd1))) begin
             if(shift_counter < i_send_data_width+1'd1)  begin
	        	    shift_buff     <= shift_buff << 1     ;
                shift_counter  <= shift_counter + 1'b1;	
               end
             if(shift_counter  == i_send_data_width+1'd1) begin
                shift_counter <='d0;
             end 
    end
    else if(spi_csn) begin
           shift_counter<= 'd0;
           shift_buff<='d0;
    end
    else begin
         shift_counter    <= shift_counter;
         shift_buff       <= shift_buff;   
    end
end

always @(posedge sys_clk)begin
	if(sys_rst)begin
        spi_mosi <= 1'b0;	
    end
    else if(cnt == 2'd2 && !spi_csn)begin//模式0的上升沿
        if( (shift_counter>=1) && (shift_counter < i_send_data_width+1'd1))  begin
		      spi_mosi <= shift_buff[REG_LEN];	//发送数据移位        
        end
      end
    else if(spi_csn)begin
           spi_mosi<='d0;
        end
     else   begin
          spi_mosi <=spi_mosi;
    end
    end

//总的读写计数
  always @(posedge sys_clk)begin
	if(sys_rst) begin
        wr_rd_counter <= 0;
    end
	else if(cnt == 2'd2 && !spi_csn)begin
             if(wr_rd_counter  == ALL_WR_RD_WIDTH) begin
                wr_rd_counter <= 0;
             end 
             else begin
              wr_rd_counter    <= wr_rd_counter + 1'b1;	
             end
    end
    else if(spi_csn)begin
            wr_rd_counter<= 0;
        end
    else   begin
          wr_rd_counter    <= wr_rd_counter;
    end
end

//-------------------------------读取数据过程------------------------------//

always @(posedge sys_clk)begin
	if(sys_rst)begin
       o_read_data <= 32'd0;	
   end
   else if (i_spi_start)begin
        o_read_data <= 32'd0;	
   end
   else if(cnt == 2'd3 && !spi_csn && (wr_rd_counter> i_send_data_width+1'd1))begin //根据实际情况  (这里下降沿时，有时考虑_counter，不是第一位开始就接收数据的)
          o_read_data<={o_read_data[32-2:0],spi_miso};
    end
    else begin
        o_read_data<=o_read_data;
    end
   end

always @(posedge sys_clk)begin
	if(sys_rst)begin
       clk04828_inout_sel <= 'd0;	
	end
	else if( (wr_rd_counter> i_send_data_width+1'd1) && (wr_rd_counter<=ALL_WR_RD_WIDTH))begin
          clk04828_inout_sel<='d1;
    end
	else begin
          clk04828_inout_sel <='d0;
    end
   end




//读数据有效信号，在读完数据后会拉高
  always @(posedge sys_clk)begin
	if(sys_rst)begin
       o_read_vaild <= 'd0;	
   end
   else if  (i_read_data_width>'d0) begin   
       o_read_vaild <= o_trans_done;	
     end    
   end
  
// 发送数据标志
always @(posedge sys_clk)begin
	if(sys_rst)
		o_trans_done <= 1'b0;			
	else if(cnt == 2'd2 && wr_rd_counter  == ALL_WR_RD_WIDTH)		//发送完了xxbit数据，并有读取 xx bit个数据
		o_trans_done <= 1'b1;								                        //拉高一个周期，表示发送完成	
	else 
		o_trans_done <= 1'b0;			
end

endmodule