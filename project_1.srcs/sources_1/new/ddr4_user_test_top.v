`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/24 20:33:24
// Design Name: 
// Module Name: ddr4_user_test_top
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

module ddr4_user_test_top#(
//=========================================================//
//---------------------- 传递参数 -------------------------//
//=========================================================//  	    
	parameter	integer				FIFO_DATA_WIDTH	= 128   ,	
	parameter	integer				FIFO_ADDR_WIDTH	= 30    ,	
	parameter	integer				MIG_DATA_WIDTH	= 512   ,	
	parameter	integer				MIG_ADDR_WIDTH	= 30   	
)
(
//-------------------- clk/rst -------------------------//
input                               fifo_clk               ,
input                               fifo_rst               , 
input                               init_calib_complete    , 
//--------------------test_interface --------------------// 
//wr_fifo
input                                ddr4_test_start        ,

input                                wr_fifo_rdy            ,
output  reg                          wr_fifo_req            ,
output  reg [FIFO_DATA_WIDTH - 1:0]  wr_fifo_data           ,

//rd_fifo
input                                rd_fifo_rdy            ,
output  reg                          rd_fifo_req            ,
input       [FIFO_DATA_WIDTH - 1:0]  rd_fifo_data           ,

//data_check
output  reg                          rd_data_check            //读取数据正误判断,0正确，1错误
);

//------------------- reg define  ----------------------//
reg     [FIFO_DATA_WIDTH - 1:0]      rd_fifo_data_check             ;

//-----------------  assign define  ---------------------//        
//assign rd_fifo_req = (rd_fifo_rdy)? 1'b1:1'b0                                    ;
//assign wr_fifo_req = (init_calib_complete && wr_fifo_rdy)?1'b1:1'b0 ;

//------------------  always define  -------------------//
always@(posedge fifo_clk) begin
    if(fifo_rst)begin
        wr_fifo_req <= 'd0;
    end
    else if(ddr4_test_start && init_calib_complete && wr_fifo_rdy) begin
        wr_fifo_req <= 'd1;
    end
    else if(ddr4_test_start && init_calib_complete && (!wr_fifo_rdy)) begin
        wr_fifo_req <= 'd0;
    end
    else begin
        wr_fifo_req <= wr_fifo_req;
    end
end

always@(posedge fifo_clk) begin
    if(fifo_rst)begin
        rd_fifo_req <= 'd0;
    end
    else if(rd_fifo_rdy) begin
        rd_fifo_req <= 'd1;
    end
    else if (!rd_fifo_rdy) begin
        rd_fifo_req <= 'd0;
    end
    else begin
        rd_fifo_req <= rd_fifo_req;
    end
end

always@(posedge fifo_clk)begin
    if(!init_calib_complete | fifo_rst)begin
        wr_fifo_data <=  'd0 ;	
    end
    else if(wr_fifo_req)begin
      if(wr_fifo_data =='d1024)begin		
            wr_fifo_data <= 'd0 ;	 		
        end
        else begin
             wr_fifo_data <=wr_fifo_data+1'd1;  
        end
    end
    else begin
            wr_fifo_data <= wr_fifo_data ;
    end
end	

always@(posedge fifo_clk) begin
    if(!init_calib_complete | fifo_rst)
        rd_fifo_data_check <= 'd0 ;
    else if (rd_fifo_req) begin
          if(rd_fifo_data_check=='d1024)
             rd_fifo_data_check<='d0 ;
        else 
             rd_fifo_data_check<=rd_fifo_data_check+'d1;
        end
    else
        rd_fifo_data_check<=rd_fifo_data_check;
end

always @(posedge fifo_clk) begin
    if(rd_fifo_req)begin
        if(rd_fifo_data_check!=rd_fifo_data)begin
            rd_data_check <= 'd1;
        end
        else begin
            rd_data_check <= 'd0;
        end
    end
    else begin
        rd_data_check <= 'd0;
    end
end

// ila_ddr4_test_check ila_ddr4_test_check_inst (
//     .clk                             (fifo_clk                ), // input wire clk
//     .probe0                          (wr_fifo_req             ), // input wire [0:0]  probe0  
//     .probe1                          (wr_fifo_data            ), // input wire [127:0]  probe1 
//     .probe2                          (rd_fifo_req             ), // input wire [0:0]  probe2 
//     .probe3                          (rd_fifo_data            ), // input wire [127:0]  probe3 
//     .probe4                          (rd_data_check           ),  // input wire [0:0]  probe4
// 	.probe5                          (rd_fifo_data_check      )  // input wire [127:0]  probe4
// );

endmodule
    
    

