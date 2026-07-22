`timescale 1ns / 1ps
module local_config_bus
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

    input                               vu9p_load_sel   ,
    //0,加载第一片vu9p；1,加载第二片vu9p；
    output reg                          host_cfg_ena0   ,
    output reg                          host_cfg_str0   ,
    output reg                          host_cfg_rst0   ,
    output reg                          host_cfg_sel0   , //useless
    output reg  [31:0]                  host_cfg_len0   ,  
    input       [31:0]                  host_cfg_sta0   ,
    input                               fpga_cfg_done0  ,           

    output reg                          host_cfg_ena1   ,
    output reg                          host_cfg_str1   ,
    output reg                          host_cfg_rst1   ,
    output reg                          host_cfg_sel1   , //useless
    output reg  [31:0]                  host_cfg_len1   , 
    input       [31:0]                  host_cfg_sta1   ,
    input                               fpga_cfg_done1      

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
    (*mark_debug*)reg [3:0]              cmd_done_l = 0;
    wire                   cmd_done_clc  ;
    
    (*mark_debug*)reg [3:0]              rreg_update_l = 0;
    
    reg [31:0]             wr_ram[63:0];
    reg [31:0]             ro_ram[63:0];
    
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
      if(vu9p_load_sel == 'd1)begin
        host_cfg_ena0 <= 'd0          ;
        host_cfg_str0 <= 'd0          ;
        host_cfg_rst0 <= 'd0          ;
        host_cfg_sel0 <= 'd0          ;
        host_cfg_len0 <= 'd0          ;
        host_cfg_ena1 <= wr_ram[0][0] ;
        host_cfg_str1 <= wr_ram[0][16];
        host_cfg_rst1 <= wr_ram[0][31];
        host_cfg_sel1 <= wr_ram[1]    ;
        host_cfg_len1 <= wr_ram[2]    ;
     end
     else begin
        host_cfg_ena0 <= wr_ram[0][0] ;
        host_cfg_str0 <= wr_ram[0][16];
        host_cfg_rst0 <= wr_ram[0][31];
        host_cfg_sel0 <= wr_ram[1]    ;
        host_cfg_len0 <= wr_ram[2]    ;
        host_cfg_ena1 <= 'd0          ;
        host_cfg_str1 <= 'd0          ;
        host_cfg_rst1 <= 'd0          ;
        host_cfg_sel1 <= 'd0          ;
        host_cfg_len1 <= 'd0          ;
     end
    end
    




    // always@(posedge clk)begin 
    //     auto_cfg_ena     <= (wr_ram[3] == 16'h5FAA);
    // end
    always@(posedge local_clk)begin 
      if(vu9p_load_sel == 'd1)begin
        ro_ram[0] <= host_cfg_sta1;
        // ro_ram[1] <= flash_ready;
        ro_ram[2] <= fpga_cfg_done1;
      end
      else begin
         ro_ram[0] <= host_cfg_sta0;
         // ro_ram[1] <= flash_ready;
         ro_ram[2] <= fpga_cfg_done0;
      end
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