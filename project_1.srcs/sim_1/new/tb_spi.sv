`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2025 06:01:34 PM
// Design Name: 
// Module Name: tb_spi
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


module tb_spi(

    );
    
    reg clk=1;
    reg rst=1;
    always #5 clk=~clk;
    initial begin
        #2000 rst=0;
        
        end
    
    
  RF_board_reg real_rfSPI ();
  
  always_comb begin
    real_rfSPI.addr_rf='h07;
    
    
    
    
    end
 logic [15:0]cnt;
 always @(posedge clk) if(rst)cnt<=0;
    else if(cnt==10000)
        cnt<=0;
    else 
        cnt<=cnt+1;

  always_ff @(posedge clk)begin
    if(rst)
        real_rfSPI.wr_ena<=0;
    else if(cnt==50)
        real_rfSPI.wr_ena<=1;
    else
        real_rfSPI.wr_ena<=0;
        end
  
  
  
        fs_ctrl2 u_fs_ctrl_S3(
        .clk                (clk     ),
        .rst(rst   ),
        //.addr           (        ),
        //.t1_atten           (  ),
  
        //.fs_ctrl       (  ),
        //.fs_ctrl_vlid       (    ),//上升沿处罚写
        .spi_cs             (    ),
        .spi_clk            (       ),
        .spi_mosi           (       ),
        .spi_miso           (     ),
        .rf_reg1(real_rfSPI )
        //.rf_reg1(rf_reg1)
        
    );  
    
    
    
    
    
    
    
endmodule
