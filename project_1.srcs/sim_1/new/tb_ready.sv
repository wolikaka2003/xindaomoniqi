`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/30 15:20:48
// Design Name: 
// Module Name: tb_ready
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


module tb_ready(

    );
    
    
reg clk=1;
reg rst=1;

always #5 clk=~clk;
initial begin

    #200 rst=0;
end

logic [7:0]path_ct_en; //[0]代表0通道有多径
logic mult_valid_user_cons;
logic  [7:0]path_enum[7:0];
logic signed[15:0]data1[7:0];
logic  signed [21:0] add1_data_i_div64[7:0]  ;
logic [31:0]cnt;
always@(posedge clk)begin
    if(rst)
        cnt<=0;
    else if(cnt=='d5500)
        cnt<=0;
    else 
        cnt<=cnt+1;
end
always@(posedge clk)begin
    if(rst)
        mult_valid_user_cons<=0;
    else 
        mult_valid_user_cons<=(cnt>=4500)?1'b0:1'b1;
end
always_ff@(posedge clk)begin
    if(rst)begin
        data_add[1]<= -666;
        data_add[2]<= -666;
    end
    else begin
        data_add[1]<=(~data_add[1]+1)+1;
        data_add[2]<=(~data_add[2]+1)+1;
    end
end
assign path_enum[0]=1,
  path_enum[1]=2,
  path_enum[2]=4,
  path_enum[3]=0,
  path_enum[4]=0,
  path_enum[5]=0,
  path_enum[6]=0,
  path_enum[7]=0,
  
  path_ct_en[0]=1,
  path_ct_en[1]=1,
  path_ct_en[2]=1,
  path_ct_en[3]=1,
  path_ct_en[4]=1,
  path_ct_en[5]=1,
  path_ct_en[6]=1,
  path_ct_en[7]=1,
  
  
  data1[0] = -100,
   data1[1]= -200, 
   data1[2]= -3,
   data1[3]= -4,
   data1[4]= -5,
   data1[5]= -6,
   data1[6]= -7,
   data1[7]= -8,
   data_add[0] =    -100,
   //data_add[1] =    -200,
   //data_add[2] =    -3,  
   data_add[3] =    -4,  
   data_add[4] =    -5,  
   data_add[5] =    -6,  
   data_add[6] =    -7,  
   data_add[7] =    -8,  
   
   data_add [8] = -100,
   data_add [9] = -200,
   data_add [10] = -3,  
   data_add [11] = -4,  
   data_add [12] = -5,  
   data_add [13] = -6,  
   data_add [14] = -7,  
   data_add [15] = -8,  
   
   data_add  [16] = -100,    
   data_add  [17] = -200,    
   data_add  [18] = -3,      
   data_add  [19] = -4,      
   data_add  [20] = -5,      
   data_add  [21] = -6,      
   data_add  [22] = -7,      
   data_add  [23] = -8,      
   
   data_add   [24] = -100,    
   data_add   [25] = -200,    
   data_add   [26] = -3,      
   data_add   [27] = -4,      
   data_add   [28] = -5,      
   data_add   [29] = -6,      
   data_add   [30] = -7,      
   data_add   [31] = -8     
   /*
   data_add   [] = -100,    
   data_add   [] = -200,    
   data_add   [] = -3,      
   data_add   [] = -4,      
   data_add   [] = -5,      
   data_add   [] = -6,      
   data_add   [] = -7,      
   data_add   [] = -8,      
   
   data_add  [] = -100,    
   data_add  [] = -200,    
   data_add  [] = -3,      
   data_add  [] = -4,      
   data_add  [] = -5,      
   data_add  [] = -6,      
   data_add  [] = -7,      
   data_add  [] = -8,      
   
   data_add [] = -100,    
   data_add [] = -200,    
   data_add [] = -3,      
   data_add [] = -4,      
   data_add [] = -5,      
   data_add [] = -6,      
   data_add [] = -7,      
   data_add [] = -8,      
   
   data_add  [] = -100,    
   data_add  [] = -200,    
   data_add  [] = -3,      
   data_add  [] = -4,      
   data_add  [] = -5,      
   data_add  [] = -6,      
   data_add  [] = -7,      
   data_add  [] = -8      
   
   */
  ;
      

parameter PATH_NUM=64;
 logic [15:0]data_i[PATH_NUM-1:0];
  logic signed [15:0]data_add[PATH_NUM-1:0];
logic [PATH_NUM-1:0]ch_ready_real[8:1] ;

mult_path_top
#(
.PATH_NUM(PATH_NUM)
) u_mult_path_top(

.clk,
.rst,
.path_ct_en,
.mult_valid_user_cons,
.path_enum,
.data1,
.data_i,
.data_add,

.add1_data_i_div64,
.ch_ready_real 















);









endmodule
