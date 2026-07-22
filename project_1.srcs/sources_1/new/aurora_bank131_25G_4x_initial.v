`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/21 19:23:24
// Design Name: 
// Module Name: aurora_fiber_3125G_4x_initial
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

//--------------------------- moudle define----------------------------//
//-------Aurora 64B/66B Duplex Normal Operation Reset Sequence---------//

module aurora_bank131_25G_4x_initial(
  input     					reset1			        ,
  input   					    init_clk_in		        ,									
  output reg                    aurora_pma_init         ,
  output reg                    reset_pb            
  );                                        
//--------------------------  reg define  -----------------------------//  
  reg    [29:0]       cnt                 ;
//-------------------------  always define  ---------------------------//    
  always @ ( posedge init_clk_in ) begin
     if(reset1)
         cnt <= 30'd0;
     else if( cnt == 30'd100_000_101 )
         cnt <= cnt;
     else
         cnt <= cnt + 1'b1;
  end
    
  always @ ( posedge init_clk_in ) begin
     case(cnt)
         30'd200:
             aurora_pma_init <= 1'b0;
         30'd250:
             reset_pb <= 1'b0;
         30'd300:
             reset_pb <= 1'b1;
         30'd500:
             aurora_pma_init <= 1'b1;
         30'd100_000_000:
             aurora_pma_init <= 1'b0;
         30'd100_000_100:
             reset_pb <= 1'b0;
         default: begin
             aurora_pma_init <= aurora_pma_init;
             reset_pb <= reset_pb;
         end
     endcase
  end
   
endmodule