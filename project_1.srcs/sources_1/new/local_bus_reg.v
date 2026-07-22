`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/22 18:45:47
// Design Name: 
// Module Name: local_bus_reg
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


`timescale 1ns / 1ps
module local_bus_reg
#(
//====================================================================//
//--------------------------- 传递参数 -------------------------------//
//====================================================================//
    parameter           LOCALBUS_ADDR   = 12,
    parameter           MK          = "true",   // mark_debug & keep_true
    parameter           TEST_SEC    = 1'b1      // test area effetive or not
)
(
    input                               rst             ,
    input                               clk             ,
    input                               local_rst       ,
    input                               local_clk       ,
    input                               local_wrcs      ,
    input                               local_wren      ,
    input       [LOCALBUS_ADDR-1:0]     local_wradd     ,
    input       [31:0]                  local_wrdat     ,
    input                               local_rdcs      ,
    input                               local_rden      ,
    input       [LOCALBUS_ADDR-1:0]     local_rdadd     ,
    output reg  [31:0]                  local_rddat = 0 ,
    output reg                          local_rdvad = 0 ,
    
    output reg  [31:0]                  write_reg00 = 0,
    output reg  [31:0]                  write_reg01 = 0,
    output reg  [31:0]                  write_reg02 = 0,
    output reg  [31:0]                  write_reg03 = 0,
    output reg  [31:0]                  write_reg04 = 0,
    output reg  [31:0]                  write_reg05 = 0,
    output reg  [31:0]                  write_reg06 = 0,
    output reg  [31:0]                  write_reg07 = 0,
    output reg  [31:0]                  write_reg08 = 0,
    output reg  [31:0]                  write_reg09 = 0,
    output reg  [31:0]                  write_reg10 = 0,
    output reg  [31:0]                  write_reg11 = 0,
//    output reg  [31:0]                  write_reg12 = 0,
//    output reg  [31:0]                  write_reg13 = 0,
//    output reg  [31:0]                  write_reg14 = 0,
//    output reg  [31:0]                  write_reg15 = 0,
//    output reg  [31:0]                  write_reg16 = 0,
//    output reg  [31:0]                  write_reg17 = 0,
//    output reg  [31:0]                  write_reg18 = 0,
//    output reg  [31:0]                  write_reg19 = 0,
//    output reg  [31:0]                  write_reg20 = 0,
//    output reg  [31:0]                  write_reg21 = 0,
//    output reg  [31:0]                  write_reg22 = 0,
//    output reg  [31:0]                  write_reg23 = 0,
//    output reg  [31:0]                  write_reg24 = 0,
//    output reg  [31:0]                  write_reg25 = 0,
//    output reg  [31:0]                  write_reg26 = 0,
//    output reg  [31:0]                  write_reg27 = 0,
//    output reg  [31:0]                  write_reg28 = 0,
//    output reg  [31:0]                  write_reg29 = 0,
//    output reg  [31:0]                  write_reg30 = 0,
//    output reg  [31:0]                  write_reg31 = 0,
    
    input      	[31:0]                  read_reg00  ,
    input      	[31:0]                  read_reg01  ,
    input      	[31:0]                  read_reg02  ,
    input      	[31:0]                  read_reg03  ,
    input      	[31:0]                  read_reg04  ,
    input      	[31:0]                  read_reg05  
//    input      	[31:0]                  read_reg06  ,
//    input      	[31:0]                  read_reg07  ,
//    input      	[31:0]                  read_reg08  ,
//    input      	[31:0]                  read_reg09  ,  
//    input      	[31:0]                  read_reg10 	,
//    input      	[31:0]                  read_reg11 	,
//    input      	[31:0]                  read_reg12 	,  
//    input      	[31:0]                  read_reg13 	,  
//    input      	[31:0]                  read_reg14 	,  
//    input      	[31:0]                  read_reg15 	,  
//    input      	[31:0]                  read_reg16	,  
//    input  		[31:0]                  read_reg17	,
//    input  		[31:0]                  read_reg18	,
//    input  		[31:0]                  read_reg19	,
//    input  		[31:0]                  read_reg20	,
//    input  		[31:0]                  read_reg21	,
//    input  		[31:0]                  read_reg22	,
//    input  		[31:0]                  read_reg23	,
//    input  		[31:0]                  read_reg24	,
//    input  		[31:0]                  read_reg25	,
//    input  		[31:0]                  read_reg26  ,
//    input  		[31:0]                  read_reg27  ,
//    input  		[31:0]                  read_reg28  ,
//    input  		[31:0]                  read_reg29  ,
//    input  		[31:0]                  read_reg30  ,
//    input  		[31:0]                  read_reg31  
);
//====================================================================//
//-------------------------- 变量声明 --------------------------------//
//====================================================================//

    //=======================  XXXX  =======================//
    // wire                aaa;
    // wire        [00:0]  aaa;
    // reg                 bbb;
    // reg         [00:0]  bbb = 0;
    // localparam          IDLE = 0;

    
    (* ram_style="distributed" *)reg [31:0]             wr_ram[63:0];
    (* ram_style="distributed" *)reg [31:0]             ro_ram[63:0];
    
    integer i;
    initial begin
        for(i=0; i<64; i=i+1) begin
            wr_ram[i] = 0;
            ro_ram[i] = 0;
        end
    end
//====================================================================//
//-------------------------   逻辑控制   -----------------------------//
//====================================================================//
    localparam RAM_DEPTH0 = 9;
    localparam RAM_DEPTH  = RAM_DEPTH0 - 1;
    //=======================  XXXX  =======================//
    // assign           aaa = 0;

    //=======================  XXXX  =======================//
    always@(posedge local_clk)begin                   //  每个always必须说明功能
        if(local_wrcs & local_wren & (local_wradd[(LOCALBUS_ADDR-3) +: 2] == 0)) begin
            wr_ram[local_wradd[RAM_DEPTH:2]] <= local_wrdat;
        end
        
        
        local_rdvad <= (local_rdcs & local_rden);
        if(local_rdcs & local_rden) begin
            
            case (local_rdadd[(LOCALBUS_ADDR-3) +: 2] )
            0: begin local_rddat <= wr_ram[local_rdadd[RAM_DEPTH:2]]; end
            1: begin local_rddat <= ro_ram[local_rdadd[RAM_DEPTH:2]]; end
            
            default:begin
                local_rddat <= 0;   
            end
            endcase
        end
        else begin
            local_rddat <= 0;   
            // local_rdvad <= 1'b0;
        end
        
    end
    
    always@(posedge clk)begin 
        write_reg00        <= wr_ram[0];
        write_reg01        <= wr_ram[1];
        write_reg02        <= wr_ram[2];
        write_reg03        <= wr_ram[3];
        write_reg04        <= wr_ram[4];
        write_reg05        <= wr_ram[5];
        write_reg06        <= wr_ram[06];
        write_reg07        <= wr_ram[07];
        write_reg08        <= wr_ram[08];
//        write_reg09        <= wr_ram[09];
//        write_reg10        <= wr_ram[10];
//        write_reg11        <= wr_ram[11];
//        write_reg12        <= wr_ram[12];
//        write_reg13        <= wr_ram[13];
//        write_reg14        <= wr_ram[14];
//        write_reg15        <= wr_ram[15];
//        write_reg16        <= wr_ram[16];
//        write_reg17        <= wr_ram[17];
//        write_reg18        <= wr_ram[18];
//        write_reg19        <= wr_ram[19];
//        write_reg20        <= wr_ram[20];
//        write_reg21        <= wr_ram[21];
//        write_reg22        <= wr_ram[22];
//        write_reg23        <= wr_ram[23];
//        write_reg24        <= wr_ram[24];
//        write_reg25        <= wr_ram[25];
//        write_reg26        <= wr_ram[26];
//        write_reg27        <= wr_ram[27];
//        write_reg28        <= wr_ram[28];
//        write_reg29        <= wr_ram[29];
//        write_reg30        <= wr_ram[30];
//        write_reg31        <= wr_ram[31];
    end

    
    always@(posedge local_clk)begin 
        ro_ram[0] <= read_reg00	   ;   //local_rdadd[8:2] = 0  //local_rdadd[9 +: 2]  = 1
        ro_ram[1] <= read_reg01	   ;
        ro_ram[2] <= read_reg02	   ;
        ro_ram[3] <= read_reg03	   ;
        ro_ram[4] <= read_reg04    ;
        ro_ram[5] <= read_reg05    ;
//        ro_ram[06] <= read_reg06  ;
//        ro_ram[07] <= read_reg07  ;
//        ro_ram[08] <= read_reg08  ;
//        ro_ram[09] <= read_reg09  ;
//        ro_ram[10] <= read_reg10  ;
//        ro_ram[11] <= read_reg11  ;
//        ro_ram[12] <= read_reg12  ;
//        ro_ram[13] <= read_reg13  ;
//        ro_ram[14] <= read_reg14  ;
//        ro_ram[15] <= read_reg15  ;
//        ro_ram[16] <= read_reg16  ;
//        ro_ram[17] <= read_reg17  ;
//        ro_ram[18] <= read_reg18  ;
//        ro_ram[19] <= read_reg19  ;
//        ro_ram[20] <= read_reg20  ;
//        ro_ram[21] <= read_reg21  ;
//        ro_ram[22] <= read_reg22  ;
//        ro_ram[23] <= read_reg23  ;
//        ro_ram[24] <= read_reg24  ;
//        ro_ram[25] <= read_reg25  ;
//        ro_ram[26] <= read_reg26  ;
//        ro_ram[27] <= read_reg27  ;
//        ro_ram[28] <= read_reg28  ;
//        ro_ram[29] <= read_reg29  ;
//        ro_ram[30] <= read_reg30  ;
//        ro_ram[31] <= read_reg31  ;
    end
        
//====================================================================//
//--------------------------  TEST AREA  -----------------------------//
//====================================================================//
    generate
        if (TEST_SEC) begin: test_code
            // test code ...
        end
        else begin: no_test_code
            // no code
        end
    endgenerate
    // (*keep = MK*)(*mark_debug = MK*)
    // (*async_reg = "true"*)
    // (*srl_style = "reg_srl_reg"*)    // reg_srl,srl_reg,srl,register
    // (*black_box = "yes"*)
    // (*dont_touch = "true"*)
    // (*fsm_encoding = "one_hot"*)     // gray,sequential,auto,johnson
    // (*gated_clock = "true"*)
    // (*keep_hierarchy = "true"*)
    // (*ram_style = "block"*)          // distributed
    // (*rom_style = "block"*)          // distributed
    // (*use_dsp48 = "yes"*)            // no
//====================================================================//
//-------------------------  Instantiation  --------------------------//
//====================================================================//
/*

*/
endmodule
