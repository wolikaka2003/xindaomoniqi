
`timescale 1ns/1ps

`include "define.vh"

module RFsoc_top 
#(
//====================================================================//
//---------------------------PARAMETER_TRANS--------------------------//
//====================================================================//
    parameter                       MK        = "true"                   , // mark_debug & keep_true
    parameter                       TEST_SEC  = 1'b1                       // test area effetive or not
)   
(   
//Clock / Reset Interface
//clock from crys
    input                           osc_clk25m                           , 
//temp_monitor  
    inout                           ds18b20_dq                           ,
    
//clock from 0482   
    input                           rfsoc_sysref_p                       ,            
    input                           rfsoc_sysref_n                       ,           
    input                           rfsoc_sysclk_p                       ,            
    input                           rfsoc_sysclk_n                       ,            
//clock from vu9p             
    output                          vu0_clk_p                            , //50M  
    output                          vu0_clk_n                            ,   
    output                          vu1_clk_p                            ,   
    output                          vu1_clk_n                            ,  
//resetn for vu9p    
    output                          vu0_resetn                           ,
    output                          vu1_resetn                           ,
 //DDR4 Interface    
    input                           c0_ddr4_refclkp                      , //PLA_DDR4_REFCLKP
    input                           c0_ddr4_refclkn                      , //PLA_DDR4_REFCLKP
 `ifdef DDR4  

    output wire [16 : 0]            c0_ddr4_adr                          ,  
    output wire [1 : 0]             c0_ddr4_ba                           , 
    output wire [0 : 0]             c0_ddr4_cke                          , 
    output wire [0 : 0]             c0_ddr4_cs_n                         ,     
    inout  wire [7 : 0]             c0_ddr4_dm_dbi_n                     ,     
    inout  wire [63 : 0]            c0_ddr4_dq                           , 
    inout  wire [7 : 0]             c0_ddr4_dqs_c                        ,     
    inout  wire [7 : 0]             c0_ddr4_dqs_t                        ,     
    output wire [0 : 0]             c0_ddr4_odt                          ,     
    output wire [0 : 0]             c0_ddr4_bg                           ,     
    output wire                     c0_ddr4_reset_n                      ,     
    output wire                     c0_ddr4_act_n                        ,     
    output wire [0 : 0]             c0_ddr4_ck_c                         ,     
    output wire [0 : 0]             c0_ddr4_ck_t                         , 

    `endif  
//JTAG_SEL Interface             
    output                          JTAG_SEL                             ,

//BLOCK_DESIGN Interface      
    inout                           IIC_0_0_scl_io                       ,
    inout                           IIC_0_0_sda_io                       ,
    output                          TCK_0                                ,
    output                          TDI_0                                ,
    input                           TDO_0                                ,
    output                          TMS_0                                ,
    input                           axi_c2c_selio_rx_clk_in_vu9p0        ,
    input                           axi_c2c_selio_rx_clk_in_vu9p1        ,
    input [8:0]                     axi_c2c_selio_rx_data_in_vu9p0       ,
    input [8:0]                     axi_c2c_selio_rx_data_in_vu9p1       ,
    output                          axi_c2c_selio_tx_clk_out_vu9p0       ,
    output                          axi_c2c_selio_tx_clk_out_vu9p1       ,
    output [8:0]                    axi_c2c_selio_tx_data_out_vu9p0      ,
    output [8:0]                    axi_c2c_selio_tx_data_out_vu9p1      ,
//ADDA Interface    
    input                           adc0_clk_0_clk_n                     ,
    input                           adc0_clk_0_clk_p                     ,
    input                           adc1_clk_0_clk_n                     ,
    input                           adc1_clk_0_clk_p                     ,
    input                           adc2_clk_0_clk_n                     ,
    input                           adc2_clk_0_clk_p                     ,
    input                           adc3_clk_0_clk_n                     ,
    input                           adc3_clk_0_clk_p                     ,   
    input                           dac0_clk_0_clk_n                     ,
    input                           dac0_clk_0_clk_p                     ,
    input                           dac2_clk_0_clk_n                     ,
    input                           dac2_clk_0_clk_p                     ,
    input                           sysref_in_0_diff_n                   ,
    input                           sysref_in_0_diff_p                   ,
    input                           vin0_01_0_v_n                        ,
    input                           vin0_01_0_v_p                        ,
    input                           vin0_23_0_v_n                        ,
    input                           vin0_23_0_v_p                        ,
    input                           vin1_01_0_v_n                        ,
    input                           vin1_01_0_v_p                        ,
    input                           vin1_23_0_v_n                        ,
    input                           vin1_23_0_v_p                        ,
    input                           vin2_01_0_v_n                        ,
    input                           vin2_01_0_v_p                        ,
    input                           vin2_23_0_v_n                        ,
    input                           vin2_23_0_v_p                        ,
    input                           vin3_01_0_v_n                        ,
    input                           vin3_01_0_v_p                        ,
    input                           vin3_23_0_v_n                        ,
    input                           vin3_23_0_v_p                        ,
    output                          vout00_0_v_n                         ,
    output                          vout00_0_v_p                         ,
    output                          vout02_0_v_n                         ,
    output                          vout02_0_v_p                         ,
    output                          vout10_0_v_n                         ,
    output                          vout10_0_v_p                         ,
    output                          vout12_0_v_n                         ,
    output                          vout12_0_v_p                         ,
    output                          vout20_0_v_n                         ,
    output                          vout20_0_v_p                         ,
    output                          vout22_0_v_n                         ,
    output                          vout22_0_v_p                         ,
    output                          vout30_0_v_n                         ,
    output                          vout30_0_v_p                         ,
    output                          vout32_0_v_n                         ,
    output                          vout32_0_v_p                         ,
//clk04828_config
    input	                        LMK_STATUS				             ,
    input	                        LMK_STATUS_LD2			             ,
    output	                        LMK_RST					             ,
    output	                        LMK_CLKSEL0				             ,
    output	                        LMK_CLKSEL1				             ,
    output	                        LMK_SYNC				             ,
    output	                        clk04828_spi_sclk		             ,
    output	                        clk04828_spi_cs			             ,
    inout	                        clk04828_spi_sdio                    ,
//VU9P_DOWNLOAD Interface    
//  VU9P_0   
    output                          cfg_cclk_0                           ,
    output                          cfg_progb_n_0                        ,
    input                           cfg_init_n_0                         ,
    output                          cfg_csb_n_0                          ,
    output                          cfg_rwb_n_0                          ,   
//    output  [15:0]                  cfg_data_0                           ,   
    output  [7:0]                   cfg_data_0                           ,
    input                           cfg_done_0                           ,
//  VU9P_1                   
    output                          cfg_cclk_1                           ,
    output                          cfg_progb_n_1                        ,
    input                           cfg_init_n_1                         ,
    output                          cfg_csb_n_1                          ,
    output                          cfg_rwb_n_1                          ,   
//    output  [15:0]                  cfg_data_1                           ,
    output  [7:0]                   cfg_data_1                           ,
    input                           cfg_done_1                           ,        
                  
//  CDCM6208 Interface
    output                          cdcm_pdn                             ,  
    output                          cdcm_syncn                           ,  
    output                          cdcm_rstn                            ,  
    output                          cdcm_ref_sel                         ,  
    output                          spi_csn                              ,  
    output                          spi_sclk                             ,   
    output                          spi_mosi                             ,   
    input                           spi_miso                             ,           
    input                           pll_status0                          ,  
//F1_RFSOC_AURORA1  INTERFACE 
`ifdef AURORA4
     input                           f1_rfsoc1_gt_refclk1_p               , 
     input                           f1_rfsoc1_gt_refclk1_n               , 
     input       [3 : 0]             f1_rfsoc1_rxp                        , 
     input       [3 : 0]             f1_rfsoc1_rxn                        , 
     output      [3 : 0]             f1_rfsoc1_txp                        , 
     output      [3 : 0]             f1_rfsoc1_txn                        ,  
//F1_RFSOC_AURORA2  INTERFACE 
     input                           f1_rfsoc2_gt_refclk1_p               , 
     input                           f1_rfsoc2_gt_refclk1_n               , 
     input       [3 : 0]             f1_rfsoc2_rxp                        , 
     input       [3 : 0]             f1_rfsoc2_rxn                        , 
     output      [3 : 0]             f1_rfsoc2_txp                        , 
     output      [3 : 0]             f1_rfsoc2_txn                        ,  
`endif
//F2_RFSOC_AURORA1  INTERFACE
 `ifdef AURORA_VU2  
     input                           f2_rfsoc1_gt_refclk1_p               , 
     input                           f2_rfsoc1_gt_refclk1_n               , 
     input       [3 : 0]             f2_rfsoc1_rxp                        , 
     input       [3 : 0]             f2_rfsoc1_rxn                        , 
     output      [3 : 0]             f2_rfsoc1_txp                        , 
     output      [3 : 0]             f2_rfsoc1_txn                        ,  
//F2_RFSOC_AURORA2  INTERFACE
     input                           f2_rfsoc2_gt_refclk1_p               , 
     input                           f2_rfsoc2_gt_refclk1_n               , 
     input       [3 : 0]             f2_rfsoc2_rxp                        , 
     input       [3 : 0]             f2_rfsoc2_rxn                        , 
     output      [3 : 0]             f2_rfsoc2_txp                        , 
     output      [3 : 0]             f2_rfsoc2_txn                        ,  
    `endif 
//  LED Interface              
    output                          RFSOC_LED0                           ,  
    output                          RFSOC_LED1                           ,  
           
//  VPX_1V8_GA Interface           
    input  [5:0]                    VPX_1V8_GA                           ,  // GA0 -> GA6
                 
//  LVDS Interface           
    // input  [7:0]                    P6_LVDS_P                            , 
    // input  [7:0]                    P6_LVDS_N                            , 
//IO interface
    input [17:0]                    VU9P0IO                              , 
    input [17:0]                    VU9P1IO                              ,
//  TRIG Interface     
    output                          TRIG_DIR                             ,   //F9-1.8    //1, a->b; 0, b->a
    output                          TRIG_DATA                             ,   //D9-1.8    //port a

    output spi_cs6   ,
    output spi_clk6  ,
    output spi_mosi6 ,
    input spi_miso6  ,

    output  spi_cs7   ,
    output  spi_clk7  ,
    output  spi_mosi7 ,
    input    spi_miso7 ,

    output  SPI_6C_CS_S4  ,
    output  SPI_6C_CLK_S4 ,
    output  SPI_6C_MOSI_S4,
    input   SPI_6C_MISO_S4,

    output  SPI_6C_CS_S3  ,
    output  SPI_6C_CLK_S3 ,
    output  SPI_6C_MOSI_S3,
    input   SPI_6C_MISO_S3 
                
);

//======================================================================//
//-------------------CLK/RST Configure INTERFACE------------------------//
//======================================================================//  
    wire                             clk_vu9p0                            ;
    wire                             clk_vu9p1                            ;
    wire                             locked                               ;
    wire                             rst_50m                              ;
    wire                             clk_50m                              ;
    wire                             rst_100m                             ;
    wire                             clk_100m                             ;
    wire                             rst_200m                             ;
    wire                             clk_200m                             ;
    wire                             rst_300m                             ;
    wire                             clk_300m                             ;
    wire			                 PL_SYSREF			                  ;

    wire                             c0_sys_clk_i0                        ;
    wire                             c0_sys_clk_i                         ;


    IBUFDS #(
        .DIFF_TERM                  ("FALSE"                              ),
        .IBUF_LOW_PWR               ("TRUE"                               ),
        .IOSTANDARD                 ("DEFAULT"                            ) 
    ) IBUFDS_inst (                           
        .O                          (c0_sys_clk_i0                        ),
        .I                          (c0_ddr4_refclkp                      ),
        .IB                         (c0_ddr4_refclkn                      ) 
    );

    BUFG BUFG_inst (
       .O                           (c0_sys_clk_i                         ),
       .I                           (c0_sys_clk_i0                        ) 
    );    
wire clk_vu9p0_old;
    clk_wiz_0 clk_wiz_0_inst    
    (    
     .clk_50m                       (clk_50m                              ), 
     .clk_100m                      (clk_100m                             ), 
     .clk_200m                      (clk_200m                             ), 
     .clk_300m                      (clk_300m                             ), 
     .clk_vu9p0                     (clk_vu9p0_old                            ), 
     .clk_vu9p1                     (clk_vu9p1                            ), 
     .reset                         ('d0                                  ), 
     .locked                        (locked                               ), 
     .clk_in1                       (c0_sys_clk_i                         )
    );  
      
    sync_rst_module sync_rst_module_inst(    
     .locked                        (locked                               ),
     .clk_50m                       (clk_50m                              ),
     .clk_100m                      (clk_100m                             ), 
     .clk_200m                      (clk_200m                             ), 
     .clk_300m                      (clk_300m                             ), 
     .rst_50m                       (rst_50m                              ),       
     .rst_100m                      (rst_100m                             ),       
     .rst_200m                      (rst_200m                             ),       
     .rst_300m                      (rst_300m                             )       
    );     
    OBUFDS #(
     .IOSTANDARD                    ("DEFAULT"                            ),
     .SLEW                          ("SLOW"                               )          
    ) OBUFDS_inst0 (                       
     .O                             (vu0_clk_p                            ),     
     .OB                            (vu0_clk_n                            ),   
     .I                             (clk_vu9p0                            )      
    );
    OBUFDS #(
     .IOSTANDARD                    ("DEFAULT"                            ),
     .SLEW                          ("SLOW"                               )          
    ) OBUFDS_inst1 (                       
     .O                             (vu1_clk_p                            ),     
     .OB                            (vu1_clk_n                            ),   
     .I                             (clk_vu9p1                            )      
    );

//======================================================================//
//----------------------BLOCK_DESIGN INTERFACE--------------------------//
//======================================================================//  

    logic                             local_clk_vu9p                        ;
    wire      [19:0]                 local_rdadd_vu9p                      ;
    wire      [15:0]                 local_rdcs_vu9p                       ;
    wire      [511:0]                local_rddat_vu9p                      ;
    wire                             local_rden_vu9p                       ;
    wire      [15:0]                 local_rdvad_vu9p                      ;//0µÄÒ»²¿·Ö,2±»Õ¼ÓÃ
    wire                             local_rst_vu9p                        ;
    wire      [19:0]                 local_wradd_vu9p                      ;
    wire      [15:0]                 local_wrcs_vu9p                       ;
    wire      [31:0]                 local_wrdat_vu9p                      ;
    wire                             local_wren_vu9p                       ;

    wire      [0:0]                  host_cfg_ena_0                        ;
    wire      [0:0]                  host_cfg_rst_0                        ;
    wire      [0:0]                  host_cfg_sel_0                        ;
    wire      [0:0]                  host_cfg_str_0                        ;
    wire      [31:0]                 host_cfg_len_0                        ;
    wire      [31:0]                 host_cfg_sta_0                        ;  
    wire      [0:0]                  host_cfg_ena_1                        ;
    wire      [0:0]                  host_cfg_rst_1                        ;
    wire      [0:0]                  host_cfg_sel_1                        ;
    wire      [0:0]                  host_cfg_str_1                        ;
    wire      [31:0]                 host_cfg_len_1                        ;
    wire      [31:0]                 host_cfg_sta_1                        ;    
    reg                              host_cfg_dat_v_0                      ;
    reg       [31:0]                 host_cfg_dat_0                        ;
    reg                              host_cfg_dat_v_1                      ;
    reg       [31:0]                 host_cfg_dat_1                        ;
     
//local_bus     
    wire      [31:0]                 jtag_sel_signal                       ;
          
    wire                             axi_c2c_link_status_out_vu9p0         ;      
    wire                             axi_c2c_link_status_out_vu9p1         ; 
     
    wire     [31:0]                  dma_read_tdata                        ;
    wire     [3:0]                   dma_read_tkeep                        ;
    wire                             dma_read_tlast                        ;
    wire                             dma_read_tready                       ;
    wire                             dma_read_tvalid                       ;
    wire    [31:0]                   dma_write_tdata                       ;
    wire    [3:0]                    dma_write_tkeep                       ;
    wire                             dma_write_tlast                       ;
    wire                             dma_write_tready                      ;
    wire                             dma_write_tvalid                      ;


    logic      [127:0]                m00_axis_0_tdata                      ;
    logic                             m00_axis_0_tready                     ;
    logic                             m00_axis_0_tvalid                     ;
    logic      [127:0]                m01_axis_0_tdata                      ;
    logic                             m01_axis_0_tready                     ;
    logic                             m01_axis_0_tvalid                     ;
    logic      [127:0]                m02_axis_0_tdata                      ;
    logic                             m02_axis_0_tready                     ;
    logic                             m02_axis_0_tvalid                     ;
    logic      [127:0]                m03_axis_0_tdata                      ;
    logic                             m03_axis_0_tready                     ;
    logic                             m03_axis_0_tvalid                     ;
    logic      [127:0]                m10_axis_0_tdata                      ;
    logic                             m10_axis_0_tready                     ;
    logic                             m10_axis_0_tvalid                     ;
    logic      [127:0]                m11_axis_0_tdata                      ;
    logic                             m11_axis_0_tready                     ;
    logic                             m11_axis_0_tvalid                     ;
    logic      [127:0]                m12_axis_0_tdata                      ;
    logic                             m12_axis_0_tready                     ;
    logic                             m12_axis_0_tvalid                     ;
    logic      [127:0]                m13_axis_0_tdata                      ;
    logic                             m13_axis_0_tready                     ;
    logic                             m13_axis_0_tvalid                     ;
    logic      [127:0]                m20_axis_0_tdata                      ;
    logic                             m20_axis_0_tready                     ;
    logic                             m20_axis_0_tvalid                     ;
    logic      [127:0]                m21_axis_0_tdata                      ;
    logic                             m21_axis_0_tready                     ;
    logic                             m21_axis_0_tvalid                     ;
    logic      [127:0]                m22_axis_0_tdata                      ;
    logic                             m22_axis_0_tready                     ;
    logic                             m22_axis_0_tvalid                     ;
    logic      [127:0]                m23_axis_0_tdata                      ;
    logic                             m23_axis_0_tready                     ;
    logic                             m23_axis_0_tvalid                     ;
    logic      [127:0]                m30_axis_0_tdata                      ;
    logic                             m30_axis_0_tready                     ;
    logic                             m30_axis_0_tvalid                     ;
    logic      [127:0]                m31_axis_0_tdata                      ;
    logic                             m31_axis_0_tready                     ;
    logic                             m31_axis_0_tvalid                     ;
    logic      [127:0]                m32_axis_0_tdata                      ;
    logic                             m32_axis_0_tready                     ;
    logic                             m32_axis_0_tvalid                     ;
    logic      [127:0]                m33_axis_0_tdata                      ;
    logic                             m33_axis_0_tready                     ;
    logic                             m33_axis_0_tvalid                     ;
    logic      [255:0]                s00_axis_0_0_tdata                    ;
    logic                             s00_axis_0_0_tready                   ;
    logic                             s00_axis_0_0_tvalid                   ;
    logic      [255:0]                s02_axis_0_0_tdata                    ;
    logic                             s02_axis_0_0_tready                   ;
    logic                             s02_axis_0_0_tvalid                   ;
    logic      [255:0]                s10_axis_0_0_tdata                    ;
    logic                             s10_axis_0_0_tready                   ;
    logic                             s10_axis_0_0_tvalid                   ;
    logic      [255:0]                s12_axis_0_0_tdata                    ;
    logic                             s12_axis_0_0_tready                   ;
    logic                             s12_axis_0_0_tvalid                   ;
    logic      [255:0]                s20_axis_0_0_tdata                    ;
    logic                             s20_axis_0_0_tready                   ;
    logic                             s20_axis_0_0_tvalid                   ;
    logic      [255:0]                s22_axis_0_0_tdata                    ;
    logic                             s22_axis_0_0_tready                   ;
    logic                             s22_axis_0_0_tvalid                   ;
    logic      [255:0]                s30_axis_0_0_tdata                    ;
    logic                             s30_axis_0_0_tready                   ;
    logic                             s30_axis_0_0_tvalid                   ;
    logic      [255:0]                s32_axis_0_0_tdata                    ;
    logic                             s32_axis_0_0_tready                   ;
    logic                             s32_axis_0_0_tvalid                   ;

    wire			                 user_sysref_adc_0	                   ;
    wire			                 user_sysref_dac_0	                   ;	
    wire			                 PL_CLK				                   ;
    wire			                 RFSOC_SYSCLK		                   ;

    wire 	[15:0]	                 current_out                           ;
    wire 	[15:0]	                 voltage_out                           ;	
  
    //**********************PL clock ***************************************
    IBUFDS #(
      .DIFF_TERM                      ("TRUE"                            ),   
      .IBUF_LOW_PWR                   ("TRUE"                             ),    
      .IOSTANDARD                     ("DEFAULT"                          )  
   ) IBUFDS_inst_1 (                      
      .O                              (RFSOC_SYSCLK                       ),  
      .I                              (rfsoc_sysclk_p                     ),
      .IB                             (rfsoc_sysclk_n                     ) 
   );
   wire PL_CLK_0;
   BUFG BUFG_inst1 (
      .O                              (PL_CLK_0                             ), 
      .I                              (RFSOC_SYSCLK                       ) 
  );
wire ad_locked1;

  clk_wz_ad clk_wz_ad
   (
    // Clock out ports
    .clk_out1(PL_CLK),     // output clk_out1
    .clk_out2(clk_vu9p0),     // output clk_out2
    // Status and control signals
    .locked(ad_locked1),       // output locked
   // Clock in ports
    .clk_in1(PL_CLK_0));      // input clk_in1





    //******************************PL_SYSREF*******************************
   IBUFDS #(
      .DIFF_TERM                      ("TRUE"                            ),
      .IBUF_LOW_PWR                   ("TRUE"                             ),
      .IOSTANDARD                     ("DEFAULT"                          ) 
   ) IBUFDS_inst_2 (                                      
      .O                              (PL_SYSREF		                  ),
      .I                              (rfsoc_sysref_p                     ),
      .IB                             (rfsoc_sysref_n                     ) 
   );
    //*********************user_syref_adc user_syref_dac generater**********
     reg	                            user_syref_adc	                     ;
     always @(posedge PL_CLK)
       begin
            user_syref_adc	<=	PL_SYSREF	;
       end 
     assign	                         user_sysref_adc_0	=	user_syref_adc	;
     assign	                         user_sysref_dac_0	=	user_syref_adc	;	
    //********************************************************************** 

    wire local_clk_vu9p_0;  
    design_1_wrapper design_1_wrapper_inst(
     .TCK_0                                 (TCK_0                                ),
     .TDI_0                                 (TDI_0                                ),
     .TDO_0                                 (TDO_0                                ),
     .TMS_0                                 (TMS_0                                ),
     .axi_c2c_link_status_out_vu9p0         (axi_c2c_link_status_out_vu9p0        ),
     .axi_c2c_link_status_out_vu9p1         (axi_c2c_link_status_out_vu9p1        ),
     .axi_c2c_selio_rx_clk_in_vu9p0         (axi_c2c_selio_rx_clk_in_vu9p0        ),
     .axi_c2c_selio_rx_clk_in_vu9p1         (axi_c2c_selio_rx_clk_in_vu9p1        ),
     .axi_c2c_selio_rx_data_in_vu9p0        (axi_c2c_selio_rx_data_in_vu9p0       ),
     .axi_c2c_selio_rx_data_in_vu9p1        (axi_c2c_selio_rx_data_in_vu9p1       ),
     .axi_c2c_selio_tx_clk_out_vu9p0        (axi_c2c_selio_tx_clk_out_vu9p0       ),
     .axi_c2c_selio_tx_clk_out_vu9p1        (axi_c2c_selio_tx_clk_out_vu9p1       ),
     .axi_c2c_selio_tx_data_out_vu9p0       (axi_c2c_selio_tx_data_out_vu9p0      ),
     .axi_c2c_selio_tx_data_out_vu9p1       (axi_c2c_selio_tx_data_out_vu9p1      ),
     .clk_200m                              (clk_200m                             ),
     .clk_100m                              (clk_100m                             ),
     .clk_300m                              (PL_CLK                               ), 
     .clk_50m                               (clk_50m                              ), 
     .rst_100m                              (rst_100m                             ),
     .rst_300m                              (!RFSOC_rst_n                         ),
     .rst_200m                              (rst_200m                             ),
     .rst_50m                               (rst_50m                              ),
     .dma_read_tdata                        (dma_read_tdata                       ), //output
     .dma_read_tlast                        (dma_read_tlast                       ), //output
     .dma_read_tready                       (dma_read_tready                      ), //input 
     .dma_read_tvalid                       (dma_read_tvalid                      ), //output
     .dma_write_tdata                       (dma_write_tdata                      ), //input 
     .dma_write_tlast                       (dma_write_tlast                      ), //input 
     .dma_write_tready                      (dma_write_tready                     ), //output
     .dma_write_tvalid                      (dma_write_tvalid                     ), //input 
     .local_clk_vu9p                        (local_clk_vu9p_0                       ),
     .local_rdadd_vu9p                      (local_rdadd_vu9p                     ),
     .local_rdcs_vu9p                       (local_rdcs_vu9p                      ),
     .local_rddat_vu9p                      (local_rddat_vu9p                     ),
     .local_rden_vu9p                       (local_rden_vu9p                      ),
     .local_rdvad_vu9p                      (local_rdvad_vu9p                     ),
     .local_rst_vu9p                        (local_rst_vu9p                       ),
     .local_wradd_vu9p                      (local_wradd_vu9p                     ),
     .local_wrcs_vu9p                       (local_wrcs_vu9p                      ),
     .local_wrdat_vu9p                      (local_wrdat_vu9p                     ),
     .local_wren_vu9p                       (local_wren_vu9p                      ),
     //****************************sample clock****************************	
     .adc0_clk_0_0_clk_n             (adc0_clk_0_clk_n                    ),
     .adc0_clk_0_0_clk_p             (adc0_clk_0_clk_p                    ),
     .adc1_clk_0_0_clk_n             (adc1_clk_0_clk_n                    ),
     .adc1_clk_0_0_clk_p             (adc1_clk_0_clk_p                    ),
     .adc2_clk_0_0_clk_n             (adc2_clk_0_clk_n                    ),
     .adc2_clk_0_0_clk_p             (adc2_clk_0_clk_p                    ),
     .adc3_clk_0_0_clk_n             (adc3_clk_0_clk_n                    ),
     .adc3_clk_0_0_clk_p             (adc3_clk_0_clk_p                    ), 
     .dac0_clk_0_0_clk_n             (dac0_clk_0_clk_n                    ),
     .dac0_clk_0_0_clk_p             (dac0_clk_0_clk_p                    ),
     .dac2_clk_0_0_clk_n             (dac2_clk_0_clk_n                    ),
     .dac2_clk_0_0_clk_p             (dac2_clk_0_clk_p                    ), 
     //************************************ADC DATA************************
     //***************************Tile_224 ADC0  I data********************	
     .m00_axis_0_0_tdata             (m00_axis_0_tdata                    ),
     .m00_axis_0_0_tready            (1                                   ),
     .m00_axis_0_0_tvalid            (m00_axis_0_tvalid                   ),
     //***************************Tile_224 ADC0  Q data********************	
     .m01_axis_0_0_tdata             (m01_axis_0_tdata                    ),
     .m01_axis_0_0_tready            (1                                   ),
     .m01_axis_0_0_tvalid            (m01_axis_0_tvalid                   ),
     //**************************Tile_224 ADC1  I data**********************	
     .m02_axis_0_0_tdata             (m02_axis_0_tdata                    ),
     .m02_axis_0_0_tready            (1                                   ),
     .m02_axis_0_0_tvalid            (m02_axis_0_tvalid                   ),
     //**************************Tile_224 ADC1  Q data**********************	
     .m03_axis_0_0_tdata             (m03_axis_0_tdata                    ),
     .m03_axis_0_0_tready            (1                                   ),
     .m03_axis_0_0_tvalid            (m03_axis_0_tvalid                   ),
     //***************************Tile_225 ADC0  I data********************
     .m10_axis_0_0_tdata             (m10_axis_0_tdata                    ),
     .m10_axis_0_0_tready            (1                                   ),
     .m10_axis_0_0_tvalid            (m10_axis_0_tvalid                   ),
     //***************************Tile_225 ADC0  Q data******************** 
     .m11_axis_0_0_tdata             (m11_axis_0_tdata                    ),
     .m11_axis_0_0_tready            (1                                   ),
     .m11_axis_0_0_tvalid            (m11_axis_0_tvalid                   ),
     //***************************Tile_225 ADC1  I data********************
     .m12_axis_0_0_tdata             (m12_axis_0_tdata                    ),
     .m12_axis_0_0_tready            (1                                   ),
     .m12_axis_0_0_tvalid            (m12_axis_0_tvalid                   ),
     //***************************Tile_225 ADC1  Q data********************
     .m13_axis_0_0_tdata             (m13_axis_0_tdata                    ),
     .m13_axis_0_0_tready            (1                                   ),
     .m13_axis_0_0_tvalid            (m13_axis_0_tvalid                   ),
     //***************************Tile_226 ADC0  I data********************
     .m20_axis_0_0_tdata             (m20_axis_0_tdata                    ),
     .m20_axis_0_0_tready            (1                                   ),
     .m20_axis_0_0_tvalid            (m20_axis_0_tvalid                   ),
     //***************************Tile_226 ADC0  Q data********************
     .m21_axis_0_0_tdata             (m21_axis_0_tdata                    ),
     .m21_axis_0_0_tready            (1                                   ),
     .m21_axis_0_0_tvalid            (m21_axis_0_tvalid                   ),
     //***************************Tile_226 ADC1  I data********************
     .m22_axis_0_0_tdata             (m22_axis_0_tdata                    ),
     .m22_axis_0_0_tready            (1                                   ),
     .m22_axis_0_0_tvalid            (m22_axis_0_tvalid                   ),
     //***************************Tile_226 ADC1  Q data********************
     .m23_axis_0_0_tdata             (m23_axis_0_tdata                    ),
     .m23_axis_0_0_tready            (1                                   ),
     .m23_axis_0_0_tvalid            (m23_axis_0_tvalid                   ),
     //***************************Tile_227 ADC0  I data******************** 
     .m30_axis_0_0_tdata             (m30_axis_0_tdata                    ),
     .m30_axis_0_0_tready            (1                                   ),
     .m30_axis_0_0_tvalid            (m30_axis_0_tvalid                   ),
     //***************************Tile_227 ADC0  Q data********************
     .m31_axis_0_0_tdata             (m31_axis_0_tdata                    ),
     .m31_axis_0_0_tready            (1                                   ),
     .m31_axis_0_0_tvalid            (m31_axis_0_tvalid                   ),
     //***************************Tile_227 ADC1  I data********************
     .m32_axis_0_0_tdata             (m32_axis_0_tdata                    ),
     .m32_axis_0_0_tready            (1                                   ),
     .m32_axis_0_0_tvalid            (m32_axis_0_tvalid                   ),
     //***************************Tile_227 ADC1  Q data********************
     .m33_axis_0_0_tdata             (m33_axis_0_tdata                    ),
     .m33_axis_0_0_tready            (1                                   ),
     .m33_axis_0_0_tvalid            (m33_axis_0_tvalid                   ),
     //************************************DAC DATA************************	
     //*************************Tile_228 DAC0  **data********************** 
     .s00_axis_0_0_tdata             (s00_axis_0_0_tdata                  ),
     .s00_axis_0_0_tready            (s00_axis_0_0_tready                 ),
     .s00_axis_0_0_tvalid            (s00_axis_0_0_tvalid                 ),
     //*************************Tile_228 DAC2  **data**********************   
     .s02_axis_0_0_tdata             (s02_axis_0_0_tdata                  ),
     .s02_axis_0_0_tready            (s02_axis_0_0_tready                 ),
     .s02_axis_0_0_tvalid            (s02_axis_0_0_tvalid                 ),
     //*************************Tile_229 DAC0  **data**********************  
     .s10_axis_0_0_tdata             (s10_axis_0_0_tdata                  ),
     .s10_axis_0_0_tready            (s10_axis_0_0_tready                 ),
     .s10_axis_0_0_tvalid            (s10_axis_0_0_tvalid                 ),
     //*************************Tile_229 DAC2  **data**********************   
     .s12_axis_0_0_tdata             (s12_axis_0_0_tdata                  ),
     .s12_axis_0_0_tready            (s12_axis_0_0_tready                 ),
     .s12_axis_0_0_tvalid            (s12_axis_0_0_tvalid                 ),
     //*************************Tile_230 DAC0  **data**********************   
     .s20_axis_0_0_tdata             (s20_axis_0_0_tdata                  ),
     .s20_axis_0_0_tready            (s20_axis_0_0_tready                 ),
     .s20_axis_0_0_tvalid            (s20_axis_0_0_tvalid                 ),
     //*************************Tile_230 DAC2  **data**********************
     .s22_axis_0_0_tdata             (s22_axis_0_0_tdata                  ),
     .s22_axis_0_0_tready            (s22_axis_0_0_tready                 ),
     .s22_axis_0_0_tvalid            (s22_axis_0_0_tvalid                 ),
     //*************************Tile_231 DAC0  **data********************** 
     .s30_axis_0_0_tdata             (s30_axis_0_0_tdata                  ),
     .s30_axis_0_0_tready            (s30_axis_0_0_tready                 ),
     .s30_axis_0_0_tvalid            (s30_axis_0_0_tvalid                 ),
     //*************************Tile_231 DAC2  **data**********************
     .s32_axis_0_0_tdata             (s32_axis_0_0_tdata                  ),
     .s32_axis_0_0_tready            (s32_axis_0_0_tready                 ),
     .s32_axis_0_0_tvalid            (s32_axis_0_0_tvalid                 ),
     //******************************analog sysref*************************
     .sysref_in_0_0_diff_n           (sysref_in_0_diff_n                  ),
     .sysref_in_0_0_diff_p           (sysref_in_0_diff_p                  ),
     //****************************ADC IO INPUT**************************** 
     .vin0_01_0_0_v_n                (vin0_01_0_v_n                       ),
     .vin0_01_0_0_v_p                (vin0_01_0_v_p                       ),
     .vin0_23_0_0_v_n                (vin0_23_0_v_n                       ),
     .vin0_23_0_0_v_p                (vin0_23_0_v_p                       ),
     .vin1_01_0_0_v_n                (vin1_01_0_v_n                       ),
     .vin1_01_0_0_v_p                (vin1_01_0_v_p                       ),
     .vin1_23_0_0_v_n                (vin1_23_0_v_n                       ),
     .vin1_23_0_0_v_p                (vin1_23_0_v_p                       ),
     .vin2_01_0_0_v_n                (vin2_01_0_v_n                       ),
     .vin2_01_0_0_v_p                (vin2_01_0_v_p                       ),
     .vin2_23_0_0_v_n                (vin2_23_0_v_n                       ),
     .vin2_23_0_0_v_p                (vin2_23_0_v_p                       ),
     .vin3_01_0_0_v_n                (vin3_01_0_v_n                       ),
     .vin3_01_0_0_v_p                (vin3_01_0_v_p                       ),
     .vin3_23_0_0_v_n                (vin3_23_0_v_n                       ),
     .vin3_23_0_0_v_p                (vin3_23_0_v_p                       ),
     //***************************DAC IO OUTPUT****************************     
     .vout00_0_0_v_n                 (vout00_0_v_n                        ),
     .vout00_0_0_v_p                 (vout00_0_v_p                        ),
     .vout02_0_0_v_n                 (vout02_0_v_n                        ),
     .vout02_0_0_v_p                 (vout02_0_v_p                        ),
     .vout10_0_0_v_n                 (vout10_0_v_n                        ),
     .vout10_0_0_v_p                 (vout10_0_v_p                        ),
     .vout12_0_0_v_n                 (vout12_0_v_n                        ),
     .vout12_0_0_v_p                 (vout12_0_v_p                        ),
     .vout20_0_0_v_n                 (vout20_0_v_n                        ),
     .vout20_0_0_v_p                 (vout20_0_v_p                        ),
     .vout22_0_0_v_n                 (vout22_0_v_n                        ),
     .vout22_0_0_v_p                 (vout22_0_v_p                        ),
     .vout30_0_0_v_n                 (vout30_0_v_n                        ),
     .vout30_0_0_v_p                 (vout30_0_v_p                        ),
     .vout32_0_0_v_n                 (vout32_0_v_n                        ),
     .vout32_0_0_v_p                 (vout32_0_v_p                        ),
     //*******************************PL_sysref****************************
     .user_sysref_adc_0_0            (user_sysref_adc_0		              ),
     .user_sysref_dac_0_0            (user_sysref_dac_0                   )
     );

//======================================================================//
//----------------------VU9P Configure INTERFACE------------------------//
//======================================================================//
     wire [31:0]                    vu9p_load_sel_cmd                     ;
     wire                           vu9p_load_sel                         ;
     wire [31:0]                    temp_value                            ;
     wire                           rst_04828                             ;
     wire [23:0]                    data_in                               ;
     wire [23:0]                    data_out                              ;
     wire                           data_load                             ;
     wire                           hand_mode                             ;
     wire [31:0]                    r_rst_04828                           ;
     wire [31:0]                    r_data_in                             ;
     wire [31:0]                    r_data_load                           ;
     wire [31:0]                    r_hand_mode                           ;
     wire [31:0]                    r_LMK_SYNC                            ;
     wire [31:0]                    r_LMK_RST                             ;
     wire [31:0]                    r_LMK_CLKSEL0                         ;
     wire [31:0]                    r_LMK_CLKSEL1                         ;
logic [31:0] local_rddat_vu9p_ini;
     local_bus_reg local_bus_reg_inst(
        .rst                        (local_rst_vu9p                       ),
        .clk                        (local_clk_vu9p                       ),
        .local_rst                  (local_rst_vu9p                       ),
        .local_clk                  (local_clk_vu9p                       ),
        .local_wrcs                 (local_wrcs_vu9p[0]                   ),
        .local_wren                 (local_wren_vu9p                      ),
        .local_wradd                (local_wradd_vu9p                     ),
        .local_wrdat                (local_wrdat_vu9p                     ),
        .local_rdcs                 (local_rdcs_vu9p[0]                   ),
        .local_rden                 (local_rden_vu9p                      ),
        .local_rdadd                (local_rdadd_vu9p                     ),
        .local_rddat                (local_rddat_vu9p_ini[31:0]               ),
        .local_rdvad                (local_rdvad_vu9p[0]                  ),
        .write_reg00                (jtag_sel_signal                      ),//00 //PS?ï¿½ï¿½?JTAG???????
        .write_reg01                (vu9p_load_sel_cmd                    ),//04

        .write_reg02                (r_rst_04828                          ),//08
        .write_reg03                (r_data_in                            ),//0C   r_data_in
        .write_reg04                (r_data_load                          ),//10   r_data_load
        .write_reg05                (r_hand_mode                          ),//14   r_hand_mode
        .write_reg06                (r_LMK_SYNC                           ),//18   r_LMK_SYNC
        .write_reg07                (r_LMK_RST                            ),//1C   r_LMK_RST
        .write_reg08                (r_LMK_CLKSEL0                        ),//20
        .write_reg09                (r_LMK_CLKSEL1                        ),//24
        .write_reg10                (                                     ),
        .write_reg11                (                                     ),

        .read_reg00                 (                                     ),//00 
        .read_reg01                 (                                     ),//04 
        .read_reg02                 ({24'd0,VPX_1V8_GA}                   ),//08 
        .read_reg03                 (temp_value                           ),//0c
        .read_reg04                 ({pll_status0,
                                      axi_c2c_link_status_out_vu9p0,
                                      axi_c2c_link_status_out_vu9p1,                      
                                      cfg_done_0,
                                      cfg_done_1,
                                      f1_rfsoc1_channel_up,
                                      f1_rfsoc2_channel_up,
                                      f2_rfsoc1_channel_up,
                                      f2_rfsoc2_channel_up,
                                      23'd0}                              ),//10//?????????
        .read_reg05                 ({current_out,voltage_out}            ) //14
     );

     assign                         JTAG_SEL     = jtag_sel_signal[0]      ; //0:JTAG ????(???)?? 1?????????
     assign                         rst_04828    = r_rst_04828[0]          ; 
    //  assign                         data_in      = r_data_in[23:0]         ; 
    //  assign                         data_load    = r_data_load[0]          ; 
    //  assign                         hand_mode    = r_hand_mode[0]          ; 
    //  assign                         LMK_SYNC     = r_LMK_SYNC[0]           ; 
     //assign                         LMK_RST      = r_LMK_RST[0]            ; 
    //  assign                         LMK_CLKSEL0  = r_LMK_CLKSEL0[0]        ; 
    //  assign                         LMK_CLKSEL1  = r_LMK_CLKSEL1[0]        ; 

     //**********************cmd_trans of local_bus******************//
    local_config_bus local_config_bus_inst
    (
        .rst                        (local_rst_vu9p                      ),
        .clk                        (local_clk_vu9p                      ),
        .local_rst                  (local_rst_vu9p                      ),
        .local_clk                  (local_clk_vu9p                      ),
        .local_wrcs                 (local_wrcs_vu9p[2]                  ),
        .local_wren                 (local_wren_vu9p                     ),
        .local_wradd                (local_wradd_vu9p                    ),
        .local_wrdat                (local_wrdat_vu9p                    ),
        .local_rdcs                 (local_rdcs_vu9p[2]                  ),
        .local_rden                 (local_rden_vu9p                     ),
        .local_rdadd                (local_rdadd_vu9p                    ),
        .local_rddat                (local_rddat_vu9p[32 *2 +: 32]       ),
        .local_rdvad                (local_rdvad_vu9p[2]                 ),
        .vu9p_load_sel              (vu9p_load_sel                       ),
        .host_cfg_ena0              (host_cfg_ena_0                      ),
        .host_cfg_str0              (host_cfg_str_0                      ),
        .host_cfg_rst0              (host_cfg_rst_0                      ),
        .host_cfg_sel0              (host_cfg_sel_0                      ), //useless
        .host_cfg_len0              (host_cfg_len_0                      ), //useless
        .host_cfg_sta0              (host_cfg_sta_0                      ),
        .fpga_cfg_done0             (cfg_done_0                          ),              
        .host_cfg_ena1              (host_cfg_ena_1                      ),
        .host_cfg_str1              (host_cfg_str_1                      ),
        .host_cfg_rst1              (host_cfg_rst_1                      ),
        .host_cfg_sel1              (host_cfg_sel_1                      ), //useless
        .host_cfg_len1              (host_cfg_len_1                      ), //useless
        .host_cfg_sta1              (host_cfg_sta_1                      ),
        .fpga_cfg_done1             (cfg_done_1                          )     
    );    
    assign                          vu9p_load_sel = vu9p_load_sel_cmd[0] ;    
    //0,???????vu9p??1,???????vu9p??
    config_bus_buf config_bus_buf_inst0
    (
        .rst                        (local_rst_vu9p                  ),
        .clk                        (local_clk_vu9p                  ),
        .host_cfg_ena               (host_cfg_ena_0                  ), // 1: Host Configure Ena,0:Host Configure Disable
        .host_cfg_rst               (host_cfg_rst_0                  ), // Host Configure Soft Reset
        .host_cfg_sel               (host_cfg_sel_0                  ), // Host Configure FPGA Select
        .host_cfg_str               (host_cfg_str_0                  ), // Host Configure Start Pluse
        .host_cfg_len               (host_cfg_len_0                  ), // Host Configure FPGA Configure Data Byte Number
        .host_cfg_sta               (host_cfg_sta_0                  ), // Configure StateMachine State
        .host_cfg_dat               (host_cfg_dat_0                  ), // Host Configure FPGA Dat
        .host_cfg_dat_v             (host_cfg_dat_v_0                ), // Host Configure FPGA Dat_v
        .cfg_cclk                   (cfg_cclk_0                      ), // Configure Interface cclk
        .cfg_progb_n                (cfg_progb_n_0                   ), // Configure Interface progb_n
        .cfg_init_n                 (cfg_init_n_0                    ), // Configure Interface init_n
        .cfg_csb_n                  (cfg_csb_n_0                     ), // Configure Interface csb_n
        .cfg_rwb_n                  (cfg_rwb_n_0                     ), // Configure Interface rwb_n
        .cfg_din                    (                                ), // Configure Interface din (serial)
        .cfg_data                   (cfg_data_0                      ), // Configure Interface data(parallel)
        .cfg_done                   (cfg_done_0                      )  // Configure Interface done
    );

    config_bus_buf config_bus_buf_inst1
    (
        .rst                        (local_rst_vu9p                 ),
        .clk                        (local_clk_vu9p                 ),
        .host_cfg_ena               (host_cfg_ena_1                 ), // 1: Host Configure Ena,0:Host Configure Disable
        .host_cfg_rst               (host_cfg_rst_1                 ), // Host Configure Soft Reset
        .host_cfg_sel               (host_cfg_sel_1                 ), // Host Configure FPGA Select
        .host_cfg_str               (host_cfg_str_1                 ), // Host Configure Start Pluse
        .host_cfg_len               (host_cfg_len_1                 ), // Host Configure FPGA Configure Data Byte Number
        .host_cfg_sta               (host_cfg_sta_1                 ), // Configure StateMachine State
        .host_cfg_dat               (host_cfg_dat_1                 ), // Host Configure FPGA Dat
        .host_cfg_dat_v             (host_cfg_dat_v_1               ), // Host Configure FPGA Dat_v
        .cfg_cclk                   (cfg_cclk_1                     ), // Configure Interface cclk
        .cfg_progb_n                (cfg_progb_n_1                  ), // Configure Interface progb_n
        .cfg_init_n                 (cfg_init_n_1                   ), // Configure Interface init_n
        .cfg_csb_n                  (cfg_csb_n_1                    ), // Configure Interface csb_n
        .cfg_rwb_n                  (cfg_rwb_n_1                    ), // Configure Interface rwb_n
        .cfg_din                    (                               ), // Configure Interface din (serial)
        .cfg_data                   (cfg_data_1                     ), // Configure Interface data(parallel)
        .cfg_done                   (cfg_done_1                     )  // Configure Interface done
    );    
    
    always@(posedge local_clk_vu9p) begin
        if(host_cfg_ena_0 == 1'b1)
            begin
                host_cfg_dat_v_0 <= (local_rdcs_vu9p[4] || local_wrcs_vu9p[4]) && local_wren_vu9p ;//
                host_cfg_dat_0 <= local_wrdat_vu9p;
            end
        else
            begin
                host_cfg_dat_v_0 <= 1'b0            ;
                host_cfg_dat_0   <= local_wrdat_vu9p;
            end        
    end

    always@(posedge local_clk_vu9p) begin
        if(host_cfg_ena_1 == 1'b1)
            begin
                host_cfg_dat_v_1 <= (local_rdcs_vu9p[4] || local_wrcs_vu9p[4]) && local_wren_vu9p;
                host_cfg_dat_1 <= local_wrdat_vu9p;
            end
        else
            begin
                host_cfg_dat_v_1 <= 1'b0            ;
                host_cfg_dat_1   <= local_wrdat_vu9p;
            end        
    end
//======================================================================//
//------------------DS18B20  Configure INTERFACE------------------------//
//======================================================================//
    temp_moniter temp_moniter_inst(
        .clk_50m                       (clk_50m                     ),
        .rst_50m                       (rst_50m                     ),
        .temp_value                    (temp_value                  ),
        .ds18b20_dq                    (ds18b20_dq                  )
        );

//======================================================================//
//------------------ltc2945  Configure INTERFACE------------------------//
//======================================================================//
    wire	                         ui_i2c_sda_out                 ;
    wire	                         ui_i2c_dir                     ;    
    assign IIC_0_0_sda_io = ui_i2c_dir ? 1'bz : ui_i2c_sda_out      ;

	 ltc2945 u_ltc2945
	 (
	 .clk                              (clk_50m                     ),//25m or 50m	
	 .rst                              (rst_50m                     ),
	 .ui_i2c_scl                       (IIC_0_0_scl_io              ),
	 .ui_i2c_sda                       (IIC_0_0_sda_io              ),
	 .ui_i2c_sda_out                   (ui_i2c_sda_out              ),
	 .i2c_dir                          (ui_i2c_dir                  ),
	 .current_out                      (current_out                 ),
	 .voltage_out                      (voltage_out                 )
	 );
//======================================================================//
//------------------CDCM6208 Configure INTERFACE------------------------//
//======================================================================//

cdcm6208_cfg_top cdcm6208_cfg_top_inst(
    .rst                               (rst_50m                      ),
    .clk                               (clk_50m                      ), 
    .mdsl                              ('d0                          ),
    .cdcm_pdn                          (cdcm_pdn                     ),
    .cdcm_ref_sel                      (cdcm_ref_sel                 ),
    .cdcm_syncn                        (cdcm_syncn                   ),
    .cdcm_rstn                         (cdcm_rstn                    ),
    .spi_csn                           (spi_csn                      ),
    .spi_sclk                          (spi_sclk                     ),
    .spi_mosi                          (spi_mosi                     ),
    .spi_miso                          (spi_miso                     ),
    .pll_status                        ({2{pll_status0}}             )  
);

//======================================================================//
//------------------CLK04828 Configure INTERFACE------------------------//
//======================================================================//
    wire		[15:0]	               TX_DDS_I0		             ;
    wire		[15:0]	               TX_DDS_Q0		             ;
    wire		[15:0]	               TX_DDS_I1		             ;
    wire		[15:0]	               TX_DDS_Q1		             ;
    wire		[15:0]	               TX_DDS_I2		             ;
    wire		[15:0]	               TX_DDS_Q2		             ;
    wire		[15:0]	               TX_DDS_I3		             ;
    wire		[15:0]	               TX_DDS_Q3		             ;
    wire		[15:0]	               TX_DDS_I4		             ;
    wire		[15:0]	               TX_DDS_Q4		             ;
    wire		[15:0]	               TX_DDS_I5		             ;
    wire		[15:0]	               TX_DDS_Q5		             ;
    wire		[15:0]	               TX_DDS_I6		             ;
    wire		[15:0]	               TX_DDS_Q6		             ;
    wire		[15:0]	               TX_DDS_I7		             ;
    wire		[15:0]	               TX_DDS_Q7		             ;
    wire                                DDS_data_valid               ;
    wire                                DAC_ready                    ;
    wire                                sdo		                     ;
    wire                                sdio	                     ;	
    wire                                link_sda                     ;
    wire                                cfg_down                     ;
    wire                                srdy                         ;
//    wire                                link_sda                     ;
	
    assign	    TRIG_DAT	=	PL_SYSREF	                         ;
    assign	    TRIG_DIR	=	1'b1		                         ;

reg [15:0 ]  lmk04828_rst_delay_cnt  ;
reg          lmk04828_io_rst         ;
reg          lmk04828_cfg_rst        ;
assign       LMK_RST    =  lmk04828_io_rst; 
always@(posedge clk_50m)begin
    if(rst_50m)begin
        lmk04828_rst_delay_cnt<='d0;
        lmk04828_io_rst<=0;
        lmk04828_cfg_rst<=1;
    end
    else begin
        if(lmk04828_rst_delay_cnt==16'hffff)begin
            lmk04828_rst_delay_cnt<=lmk04828_rst_delay_cnt;
            lmk04828_io_rst       <=0     ;
            lmk04828_cfg_rst      <=0     ;
        end
        else if(lmk04828_rst_delay_cnt==16'h0fff)begin
            lmk04828_rst_delay_cnt<=lmk04828_rst_delay_cnt + 'd1;
            lmk04828_io_rst       <=0     ;
            lmk04828_cfg_rst      <=1     ;
        end
        else if(lmk04828_rst_delay_cnt==16'h00ff)begin
            lmk04828_rst_delay_cnt<=lmk04828_rst_delay_cnt + 'd1;
            lmk04828_io_rst       <=1     ;
            lmk04828_cfg_rst      <=1     ;
        end
        else begin
        lmk04828_rst_delay_cnt  <=lmk04828_rst_delay_cnt + 'd1  ;
        lmk04828_io_rst         <=lmk04828_io_rst         ;
        lmk04828_cfg_rst        <=lmk04828_cfg_rst        ;
        end
    end
end

    lmk04828_startup_mdsl_dac inst_lmk04828
    (   
    .rst_in			                  (lmk04828_cfg_rst             ),
    .clk_in			                  (clk_50m		                ),
    .sen			                  (clk04828_spi_cs	            ),
    .sclk			                  (clk04828_spi_sclk	        ),
    .sdo			                  (sdo				            ),
    .sdio			                  (sdio				            ),
    .link_sda		                  (link_sda			            ),
    .cfg_down		                  (cfg_down			            ),
    .mdsl			                  (2'b00				        ),
    .hand_mode		                  (hand_mode			        ),
    .data_load		                  (data_load			        ),
    .data_in		                  (data_in			            ),
    .data_out		                  (data_out			            ),
    .srdy                             (srdy       		            )
    );

     assign                         LMK_CLKSEL0  = 0        ; 
     assign                         LMK_CLKSEL1  = 0        ; 
     assign                         LMK_SYNC     = 0        ; 


vio_lmk04828 inst_ (
  .clk(clk_50m),                // input wire clk
  .probe_in0(data_out),    // input wire [23 : 0] probe_in0
  .probe_in1({LMK_RST,lmk04828_cfg_rst}),    // input wire [23 : 0] probe_in0
  .probe_out0(data_in),  // output wire [23 : 0] probe_out0
  .probe_out1(hand_mode),  // output wire [0 : 0] probe_out1
  .probe_out2(data_load)  // output wire [0 : 0] probe_out2
);


    IOBUF #(
        .DRIVE                        (12                           ), // Specify the output drive strength
        .IBUF_LOW_PWR                 ("TRUE"                       ),  // Low Power - "TRUE", High Performance = "FALSE" 
        .IOSTANDARD                   ("DEFAULT"                    ), // Specify the I/O standard
        .SLEW                         ("SLOW"                       ) // Specify the output slew rate
    ) IOBUF_icscb7043 (
        .O                            (sdo				            ),     // Buffer output
        .IO                           (clk04828_spi_sdio	        ),   // Buffer inout port (connect directly to top-level port)
        .I                            (sdio				            ),     // Buffer input
        .T                            (~link_sda			        )      // 3-state enable input, high=input, low=output
    );
vio_lmk04828_state inst_vio_lmk04828_state (
  .clk(clk_50m),              // input wire clk
  .probe_in0(LMK_STATUS_LD2)  // input wire [0 : 0] probe_in0
);

reg [31:0]  delay_cnt   =0      ;
reg         RFSOC_rst_n =0      ;
always@(posedge PL_CLK)begin
    if(LMK_STATUS_LD2 & cfg_down &ad_locked1)begin//ÐÞ¸Ä
        if(delay_cnt==32'h0000_00ff)begin
            RFSOC_rst_n<=1              ;
            delay_cnt<=delay_cnt+32'd1  ;
        end
        else if(delay_cnt==32'h0000_0fff)begin
            RFSOC_rst_n<=0              ;
            delay_cnt<=delay_cnt+32'd1  ;
        end
        else if(delay_cnt==32'h0000_ffff)begin
            RFSOC_rst_n<=1              ;
            delay_cnt<=delay_cnt        ;
        end
        else begin
            RFSOC_rst_n<=RFSOC_rst_n    ;
            delay_cnt<=delay_cnt+32'd1  ;
        end
    end 
    else begin
            RFSOC_rst_n<=0          ;
            delay_cnt<=0            ;        
    end
end


dds_ip_generate	inst_dds_ip_generate(

	.clk			                  (PL_CLK			            ),
	.rst			                  ('d0				            ),
	.TX_DDS_I0_O		              ( 		            ),
	.TX_DDS_Q0_O		              ( 		            ),	
	.TX_DDS_I1_O		              ( 		            ),
	.TX_DDS_Q1_O		              ( 		            ),	
	.TX_DDS_I2_O		              ( 		            ),
	.TX_DDS_Q2_O		              ( 		            ),	
	.TX_DDS_I3_O		              ( 		            ),
	.TX_DDS_Q3_O		              ( 		            ),	
	.TX_DDS_I4_O		              ( 		            ),
	.TX_DDS_Q4_O		              ( 		            ),		
	.TX_DDS_I5_O		              ( 		            ),
	.TX_DDS_Q5_O		              ( 		            ),
	.TX_DDS_I6_O		              ( 		            ),
	.TX_DDS_Q6_O		              ( 		            ),
	.TX_DDS_I7_O		              ( 		            ),
	.TX_DDS_Q7_O		              ( 		            ),
    .DDS_data_valid	                  (DDS_data_valid               ),
	.DAC_ready		                  (DAC_ready     		        )
    );	

    // ila_adc_data inst_ila_adc6_7_data (
    //     .clk(PL_CLK), // input wire clk
    
    
    //     .probe0	(m30_axis_0_tdata[15:0]		), // input wire [15:0]  probe0  
    //     .probe1	(m30_axis_0_tdata[31:16]	), // input wire [15:0]  probe1 
    //     .probe2	(m30_axis_0_tdata[47:32]	), // input wire [15:0]  probe2 
    //     .probe3	(m30_axis_0_tdata[63:48]	), // input wire [15:0]  probe3 
    //     .probe4	(m30_axis_0_tdata[79:64]	), // input wire [15:0]  probe4 
    //     .probe5	(m30_axis_0_tdata[95:80]	), // input wire [15:0]  probe5 
    //     .probe6	(m30_axis_0_tdata[111:96]	), // input wire [15:0]  probe6 
    //     .probe7	(m30_axis_0_tdata[127:112]	), // input wire [15:0]  probe7 
    //     .probe8	(m31_axis_0_tdata[15:0]		), // input wire [15:0]  probe8 
    //     .probe9	(m31_axis_0_tdata[31:16]	), // input wire [15:0]  probe9 
    //     .probe10(m31_axis_0_tdata[47:32]	), // input wire [15:0]  probe10 
    //     .probe11(m31_axis_0_tdata[63:48]	), // input wire [15:0]  probe11 
    //     .probe12(m31_axis_0_tdata[79:64]	), // input wire [15:0]  probe12 
    //     .probe13(m31_axis_0_tdata[95:80]	), // input wire [15:0]  probe13 
    //     .probe14(m31_axis_0_tdata[111:96]	), // input wire [15:0]  probe14 
    //     .probe15(m31_axis_0_tdata[127:112]	), // input wire [15:0]  probe15 
    //     .probe16(m32_axis_0_tdata[15:0]		), // input wire [15:0]  probe16 
    //     .probe17(m32_axis_0_tdata[31:16]	), // input wire [15:0]  probe17 
    //     .probe18(m32_axis_0_tdata[47:32]	), // input wire [15:0]  probe18 
    //     .probe19(m32_axis_0_tdata[63:48]	), // input wire [15:0]  probe19 
    //     .probe20(m32_axis_0_tdata[79:64]	), // input wire [15:0]  probe20 
    //     .probe21(m32_axis_0_tdata[95:80]	), // input wire [15:0]  probe21 
    //     .probe22(m32_axis_0_tdata[111:96]	), // input wire [15:0]  probe22 
    //     .probe23(m32_axis_0_tdata[127:112]	), // input wire [15:0]  probe23 
    //     .probe24(m33_axis_0_tdata[15:0]		), // input wire [15:0]  probe24 
    //     .probe25(m33_axis_0_tdata[31:16]	), // input wire [15:0]  probe25 
    //     .probe26(m33_axis_0_tdata[47:32]	), // input wire [15:0]  probe26 
    //     .probe27(m33_axis_0_tdata[63:48]	), // input wire [15:0]  probe27 
    //     .probe28(m33_axis_0_tdata[79:64]	), // input wire [15:0]  probe28 
    //     .probe29(m33_axis_0_tdata[95:80]	), // input wire [15:0]  probe29 
    //     .probe30(m33_axis_0_tdata[111:96]	), // input wire [15:0]  probe30 
    //     .probe31(m33_axis_0_tdata[127:112]	), // input wire [15:0]  probe31
	// 	.probe32(PL_SYSREF					)  // input wire [0 :0]  probe32
    // );
    // ila_adc_data inst_ila_adc4_5_data (
    //     .clk(PL_CLK), // input wire clk
    
    
    //     .probe0	(m20_axis_0_tdata[15:0]		), // input wire [15:0]  probe0  
    //     .probe1	(m20_axis_0_tdata[31:16]	), // input wire [15:0]  probe1 
    //     .probe2	(m20_axis_0_tdata[47:32]	), // input wire [15:0]  probe2 
    //     .probe3	(m20_axis_0_tdata[63:48]	), // input wire [15:0]  probe3 
    //     .probe4	(m20_axis_0_tdata[79:64]	), // input wire [15:0]  probe4 
    //     .probe5	(m20_axis_0_tdata[95:80]	), // input wire [15:0]  probe5 
    //     .probe6	(m20_axis_0_tdata[111:96]	), // input wire [15:0]  probe6 
    //     .probe7	(m20_axis_0_tdata[127:112]	), // input wire [15:0]  probe7 
    //     .probe8	(m21_axis_0_tdata[15:0]		), // input wire [15:0]  probe8 
    //     .probe9	(m21_axis_0_tdata[31:16]	), // input wire [15:0]  probe9 
    //     .probe10(m21_axis_0_tdata[47:32]	), // input wire [15:0]  probe10 
    //     .probe11(m21_axis_0_tdata[63:48]	), // input wire [15:0]  probe11 
    //     .probe12(m21_axis_0_tdata[79:64]	), // input wire [15:0]  probe12 
    //     .probe13(m21_axis_0_tdata[95:80]	), // input wire [15:0]  probe13 
    //     .probe14(m21_axis_0_tdata[111:96]	), // input wire [15:0]  probe14 
    //     .probe15(m21_axis_0_tdata[127:112]	), // input wire [15:0]  probe15 
    //     .probe16(m22_axis_0_tdata[15:0]		), // input wire [15:0]  probe16 
    //     .probe17(m22_axis_0_tdata[31:16]	), // input wire [15:0]  probe17 
    //     .probe18(m22_axis_0_tdata[47:32]	), // input wire [15:0]  probe18 
    //     .probe19(m22_axis_0_tdata[63:48]	), // input wire [15:0]  probe19 
    //     .probe20(m22_axis_0_tdata[79:64]	), // input wire [15:0]  probe20 
    //     .probe21(m22_axis_0_tdata[95:80]	), // input wire [15:0]  probe21 
    //     .probe22(m22_axis_0_tdata[111:96]	), // input wire [15:0]  probe22 
    //     .probe23(m22_axis_0_tdata[127:112]	), // input wire [15:0]  probe23 
    //     .probe24(m23_axis_0_tdata[15:0]		), // input wire [15:0]  probe24 
    //     .probe25(m23_axis_0_tdata[31:16]	), // input wire [15:0]  probe25 
    //     .probe26(m23_axis_0_tdata[47:32]	), // input wire [15:0]  probe26 
    //     .probe27(m23_axis_0_tdata[63:48]	), // input wire [15:0]  probe27 
    //     .probe28(m23_axis_0_tdata[79:64]	), // input wire [15:0]  probe28 
    //     .probe29(m23_axis_0_tdata[95:80]	), // input wire [15:0]  probe29 
    //     .probe30(m23_axis_0_tdata[111:96]	), // input wire [15:0]  probe30 
    //     .probe31(m23_axis_0_tdata[127:112]	), // input wire [15:0]  probe31
	// 	.probe32(PL_SYSREF					)  // input wire [0 :0]  probe32
    // );
    // ila_adc_data inst_ila_adc2_3_data (
    //     .clk(PL_CLK), // input wire clk
    
    
    //     .probe0	(m10_axis_0_tdata[15:0]		), // input wire [15:0]  probe0  
    //     .probe1	(m10_axis_0_tdata[31:16]	), // input wire [15:0]  probe1 
    //     .probe2	(m10_axis_0_tdata[47:32]	), // input wire [15:0]  probe2 
    //     .probe3	(m10_axis_0_tdata[63:48]	), // input wire [15:0]  probe3 
    //     .probe4	(m10_axis_0_tdata[79:64]	), // input wire [15:0]  probe4 
    //     .probe5	(m10_axis_0_tdata[95:80]	), // input wire [15:0]  probe5 
    //     .probe6	(m10_axis_0_tdata[111:96]	), // input wire [15:0]  probe6 
    //     .probe7	(m10_axis_0_tdata[127:112]	), // input wire [15:0]  probe7 
    //     .probe8	(m11_axis_0_tdata[15:0]		), // input wire [15:0]  probe8 
    //     .probe9	(m11_axis_0_tdata[31:16]	), // input wire [15:0]  probe9 
    //     .probe10(m11_axis_0_tdata[47:32]	), // input wire [15:0]  probe10 
    //     .probe11(m11_axis_0_tdata[63:48]	), // input wire [15:0]  probe11 
    //     .probe12(m11_axis_0_tdata[79:64]	), // input wire [15:0]  probe12 
    //     .probe13(m11_axis_0_tdata[95:80]	), // input wire [15:0]  probe13 
    //     .probe14(m11_axis_0_tdata[111:96]	), // input wire [15:0]  probe14 
    //     .probe15(m11_axis_0_tdata[127:112]	), // input wire [15:0]  probe15 
    //     .probe16(m12_axis_0_tdata[15:0]		), // input wire [15:0]  probe16 
    //     .probe17(m12_axis_0_tdata[31:16]	), // input wire [15:0]  probe17 
    //     .probe18(m12_axis_0_tdata[47:32]	), // input wire [15:0]  probe18 
    //     .probe19(m12_axis_0_tdata[63:48]	), // input wire [15:0]  probe19 
    //     .probe20(m12_axis_0_tdata[79:64]	), // input wire [15:0]  probe20 
    //     .probe21(m12_axis_0_tdata[95:80]	), // input wire [15:0]  probe21 
    //     .probe22(m12_axis_0_tdata[111:96]	), // input wire [15:0]  probe22 
    //     .probe23(m12_axis_0_tdata[127:112]	), // input wire [15:0]  probe23 
    //     .probe24(m13_axis_0_tdata[15:0]		), // input wire [15:0]  probe24 
    //     .probe25(m13_axis_0_tdata[31:16]	), // input wire [15:0]  probe25 
    //     .probe26(m13_axis_0_tdata[47:32]	), // input wire [15:0]  probe26 
    //     .probe27(m13_axis_0_tdata[63:48]	), // input wire [15:0]  probe27 
    //     .probe28(m13_axis_0_tdata[79:64]	), // input wire [15:0]  probe28 
    //     .probe29(m13_axis_0_tdata[95:80]	), // input wire [15:0]  probe29 
    //     .probe30(m13_axis_0_tdata[111:96]	), // input wire [15:0]  probe30 
    //     .probe31(m13_axis_0_tdata[127:112]	), // input wire [15:0]  probe31
	// 	.probe32(PL_SYSREF					)  // input wire [0 :0]  probe32
    // );
    ila_adc_data inst_ila_adc0_1_data (
        .clk(PL_CLK), // input wire clk
    
    
        .probe0	(m00_axis_0_tdata[15: 0]		), // input wire [15:0]  probe0  
        .probe1	(m00_axis_0_tdata[31:16]	), // input wire [15:0]  probe1 
        .probe2	(m20_axis_0_tdata[15: 0]	), // input wire [15:0]  probe2 
        .probe3	(m20_axis_0_tdata[31:16]	), // input wire [15:0]  probe3

        .probe4	(m10_axis_0_tdata[15: 0]	), // input wire [15:0]  probe4 
        .probe5	(m10_axis_0_tdata[31:16]	), // input wire [15:0]  probe5 
        .probe6	(m12_axis_0_tdata[15: 0]	), // input wire [15:0]  probe6 
        .probe7	(m12_axis_0_tdata[31:16]	), // input wire [15:0]  probe7 

        .probe8	(m21_axis_0_tdata[15:0]		), // input wire [15:0]  probe8 
        .probe9	(m21_axis_0_tdata[31:16]	), // input wire [15:0]  probe9 
        .probe10(m30_axis_0_tdata[15: 0]	), // input wire [15:0]  probe10 
        .probe11(m30_axis_0_tdata[31:16]	), // input wire [15:0]  probe11 

        .probe12(m11_axis_0_tdata[15: 0]	), // input wire [15:0]  probe12 
        .probe13(m11_axis_0_tdata[31:16]	), // input wire [15:0]  probe13 
        .probe14(m13_axis_0_tdata[15: 0]	), // input wire [15:0]  probe14 
        .probe15(m13_axis_0_tdata[31:16]	), // input wire [15:0]  probe15 

        .probe16(m03_axis_0_tdata[15:0]		), // input wire [15:0]  probe16 
        .probe17(m03_axis_0_tdata[31:16]	), // input wire [15:0]  probe17 
        .probe18(m22_axis_0_tdata[15: 0]	), // input wire [15:0]  probe18 
        .probe19(m22_axis_0_tdata[31:16]	), // input wire [15:0]  probe19 

        .probe20(m32_axis_0_tdata[15: 0]	), // input wire [15:0]  probe20 
        .probe21(m32_axis_0_tdata[31:16]	), // input wire [15:0]  probe21 
        .probe22(m31_axis_0_tdata[15: 0]	), // input wire [15:0]  probe22 
        .probe23(m31_axis_0_tdata[31:16]	), // input wire [15:0]  probe23 

        .probe24(m33_axis_0_tdata[15:0]		), // input wire [15:0]  probe24 
        .probe25(m33_axis_0_tdata[31:16]	), // input wire [15:0]  probe25 
        .probe26(m23_axis_0_tdata[15: 0]	), // input wire [15:0]  probe26 
        .probe27(m23_axis_0_tdata[31:16]	), // input wire [15:0]  probe27 

        .probe28(m01_axis_0_tdata[15: 0]	), // input wire [15:0]  probe28 
        .probe29(m01_axis_0_tdata[31:16]	), // input wire [15:0]  probe29 
        .probe30(m02_axis_0_tdata[15: 0]	), // input wire [15:0]  probe30 
        .probe31(m02_axis_0_tdata[31:16]	), // input wire [15:0]  probe31

		.probe32(PL_SYSREF					)  // input wire [0 :0]  probe32
    );  


        ila_adc_data inst_ila_dac0_1_data (
        .clk(PL_CLK), // input wire clk
    
    
        .probe0	(s00_axis_0_0_tdata[15: 0]		), // input wire [15:0]  probe0  
        .probe1	(s00_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe1 
        .probe2	(s00_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe2 
        .probe3	(s00_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe3 
        .probe4	(s02_axis_0_0_tdata[15: 0]), // input wire [15:0]  probe4 
        .probe5	(s02_axis_0_0_tdata[31:16]), // input wire [15:0]  probe5 
        .probe6	(s02_axis_0_0_tdata[47:32]), // input wire [15:0]  probe6 
        .probe7	(s02_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe7 

        .probe8	(s10_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe8 
        .probe9	(s10_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe9 
        .probe10(s10_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe10 
        .probe11(s10_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe11 
        .probe12(s12_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe12 
        .probe13(s12_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe13 
        .probe14(s12_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe14 
        .probe15(s12_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe15 

        .probe16(s20_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe16 
        .probe17(s20_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe17 
        .probe18(s20_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe18 
        .probe19(s20_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe19 
        .probe20(s22_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe20 
        .probe21(s22_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe21 
        .probe22(s22_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe22 
        .probe23(s22_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe23 

        .probe24(s30_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe24 
        .probe25(s30_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe25 
        .probe26(s30_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe26 
        .probe27(s30_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe27 
        .probe28(s32_axis_0_0_tdata[15: 0]	), // input wire [15:0]  probe28 
        .probe29(s32_axis_0_0_tdata[31:16]	), // input wire [15:0]  probe29 
        .probe30(s32_axis_0_0_tdata[47:32]	), // input wire [15:0]  probe30 
        .probe31(s32_axis_0_0_tdata[63:48]	), // input wire [15:0]  probe31
		.probe32(PL_SYSREF					)  // input wire [0 :0]  probe32
    ); 
    wire [255:0]s00_axis_0_0_tdata_2; 
    wire [255:0]s02_axis_0_0_tdata_2; 
//************************tx_data*****************************    
    //assign s00_axis_0_0_tdata_2 ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};
    //assign s02_axis_0_0_tdata_2 ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};
    // assign s10_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};  
    // assign s12_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};  
    // assign s20_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};
    // assign s22_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};
    // assign s30_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};  
    // assign s32_axis_0_0_tdata ={TX_DDS_Q7,TX_DDS_I7,TX_DDS_Q6,TX_DDS_I6,TX_DDS_Q5,TX_DDS_I5,TX_DDS_Q4,TX_DDS_I4,TX_DDS_Q3,TX_DDS_I3,TX_DDS_Q2,TX_DDS_I2,TX_DDS_Q1,TX_DDS_I1,TX_DDS_Q0,TX_DDS_I0};  
       
    assign	s00_axis_0_0_tvalid	=	DDS_data_valid	;  
    assign	s02_axis_0_0_tvalid	=	DDS_data_valid	;  
    assign	s10_axis_0_0_tvalid	=	DDS_data_valid	; 
    assign	s12_axis_0_0_tvalid	=	DDS_data_valid	;
    assign	s20_axis_0_0_tvalid	=	DDS_data_valid	;
    assign	s22_axis_0_0_tvalid	=	DDS_data_valid	;
    assign	s30_axis_0_0_tvalid	=	DDS_data_valid	;
    assign	s32_axis_0_0_tvalid	=	DDS_data_valid	;

    assign	DAC_ready			=	s00_axis_0_0_tready&s02_axis_0_0_tready&s10_axis_0_0_tready&s12_axis_0_0_tready&s20_axis_0_0_tready&s22_axis_0_0_tready&s30_axis_0_0_tready&s32_axis_0_0_tready;
    //************************************************************
  
//======================================================================//
//------------------------------DDR4 INTERFACE--------------------------//
//======================================================================//
    localparam                   FIFO_DATA_WIDTH = 'd128   ;

`ifdef DDR4  

    wire 	           			c0_ddr4_sys_rst  	       ;
    wire 	           			uesr_fifo_clk  	           ;
    wire 	           			uesr_fifo_rst			   ;
    wire 	           			uesr_wr_fifo_req  	       ;
    wire 	[128 - 1:0]		    uesr_wr_fifo_data 	       ;
    wire 	    				uesr_wr_fifo_rdy           ;
    wire 	            		uesr_rd_fifo_req  	       ;
    wire 	[128 - 1:0]		    uesr_rd_fifo_data 	       ;
    wire 	     			    uesr_rd_fifo_rdy           ;
ddr4_user_interface_top ddr4_user_interface_top_inst
(  
    //PHY interface
    .c0_sys_clk_i               (c0_sys_clk_i              ),
    .c0_ddr4_sys_rst            (rst_100m                  ),//high active
    .c0_init_calib_complete     (c0_init_calib_complete    ),
    .c0_ddr4_adr                (c0_ddr4_adr               ),  
    .c0_ddr4_ba                 (c0_ddr4_ba                ), 
    .c0_ddr4_cke                (c0_ddr4_cke               ), 
    .c0_ddr4_cs_n               (c0_ddr4_cs_n              ),     
    .c0_ddr4_dm_dbi_n           (c0_ddr4_dm_dbi_n          ),     
    .c0_ddr4_dq                 (c0_ddr4_dq                ), 
    .c0_ddr4_dqs_c              (c0_ddr4_dqs_c             ),     
    .c0_ddr4_dqs_t              (c0_ddr4_dqs_t             ),     
    .c0_ddr4_odt                (c0_ddr4_odt               ),     
    .c0_ddr4_bg                 (c0_ddr4_bg                ),     
    .c0_ddr4_reset_n            (c0_ddr4_reset_n           ),     
    .c0_ddr4_act_n              (c0_ddr4_act_n             ),     
    .c0_ddr4_ck_c               (c0_ddr4_ck_c              ),     
    .c0_ddr4_ck_t               (c0_ddr4_ck_t              ), 
    //USER interface     
    .uesr_fifo_clk  	        (clk_200m                  ), 
    .uesr_fifo_rst			    (rst_200m	               ),
    .uesr_wr_fifo_req  	        (uesr_wr_fifo_req          ),  
    .uesr_wr_fifo_data 	        (uesr_wr_fifo_data         ),    
    .uesr_wr_fifo_rdy           (uesr_wr_fifo_rdy          ),  	
    .uesr_rd_fifo_req  	        (uesr_rd_fifo_req          ),  
    .uesr_rd_fifo_data 	        (uesr_rd_fifo_data         ),  
    .uesr_rd_fifo_rdy           (uesr_rd_fifo_rdy          ) 	     
    );

ddr4_user_test_top ddr4_user_test_top_inst
    (
     .fifo_clk                  (clk_200m                  ),
     .fifo_rst                  (rst_200m                  ), 
     .init_calib_complete       (c0_init_calib_complete    ), 
     .ddr4_test_start           (ddr4_test_start           ), 
     .wr_fifo_rdy               (uesr_wr_fifo_rdy          ),
     .wr_fifo_req               (uesr_wr_fifo_req          ),
     .wr_fifo_data              (uesr_wr_fifo_data         ),
     .rd_fifo_rdy               (uesr_rd_fifo_rdy          ),
     .rd_fifo_req               (uesr_rd_fifo_req          ),
     .rd_fifo_data              (uesr_rd_fifo_data         ),
     .rd_data_check             (                          )  
     );
`endif  
//======================================================================//
//-----------------F1_RFSOC_AURORA1  Configure INTERFACE----------------//
//======================================================================//
logic [63:0]i_data[7:0];  
`ifdef AURORA4   





      wire  [255 : 0]              f1_rfsoc1_s_axi_tx_tdata         ;
      wire                         f1_rfsoc1_s_axi_tx_tvalid        ;
      wire                         f1_rfsoc1_s_axi_tx_tready        ;
      wire  [255 : 0]              f1_rfsoc1_m_axi_rx_tdata         ;//´óÊ±ÑÓÍêµÄÊý×÷ÆäËû´¦Àí
      wire                         f1_rfsoc1_m_axi_rx_tvalid        ;
      wire                         f1_rfsoc1_reset_pb               ;
      wire                         f1_rfsoc1_pma_init               ;
      wire                         f1_rfsoc1_gt_pll_lock            ;
      wire                         f1_rfsoc1_user_clk_out           ;
      wire  [2 : 0]                f1_rfsoc1_loopback               ;
      wire  [3 : 0]                f1_rfsoc1_lane_up                ;
      wire                         f1_rfsoc1_channel_up             ;
wire i_data_ready;
logic [63:0]test_data;
always @(posedge clk) begin
    if(rst1)
        test_data<=0;

    else 
        test_data<=test_data+1;
end
logic [7:0]v9pC_link[1:0];//ï¿½ï¿½Í¨ï¿½ï¿½

vio_bigdelay vio_bigdelay (
  .clk(clk),                // input wire clk
  .probe_out0(
    {
       
        v9pC_link[1]

    }
  )  // output wire [15 : 0] probe_out0
);
always_comb begin  
    // i_data[0]=test_data     ;
    // i_data[1]=test_data<<1  ;
    case(v9pC_link[0])//Ñ¡µÚ¼¸¸öad?´óÊ±ÑÓ
        8'd1:i_data[0]<=m00_axis_0_tdata_re;//64Î»
        8'd2:i_data[0]<=m01_axis_0_tdata_re;
        8'd3:i_data[0]<=m02_axis_0_tdata_re;
        8'd4:i_data[0]<=m03_axis_0_tdata_re;
        8'd5:i_data[0]<=m10_axis_0_tdata_re;
        8'd6:i_data[0]<=m11_axis_0_tdata_re;
        8'd7:i_data[0]<=m12_axis_0_tdata_re;
        8'd8:i_data[0]<=m13_axis_0_tdata_re;
        default:i_data[0]<=0;
    endcase

    case(v9pC_link[1])
        8'd1:i_data[1]<=m00_axis_0_tdata_re;
        8'd2:i_data[1]<=m01_axis_0_tdata_re;
        8'd3:i_data[1]<=m02_axis_0_tdata_re;
        8'd4:i_data[1]<=m03_axis_0_tdata_re;
        8'd5:i_data[1]<=m10_axis_0_tdata_re;
        8'd6:i_data[1]<=m11_axis_0_tdata_re;
        8'd7:i_data[1]<=m12_axis_0_tdata_re;
        8'd8:i_data[1]<=m13_axis_0_tdata_re;
        default:i_data[1]<=0;
    endcase

end
logic [255:0]  bigdelay_rxdata ;
logic          bigdelay_rxvalid;
//auroraÎ»¿íÖ»µÍÓÃ128Î»
    Aurora_data_top u_Aurora_data_top(
    .clk          ( clk          )   ,  
    .rst          ( rst1          )   ,  
    .channel_up   ( f1_rfsoc1_channel_up   )   ,  
    .aurora_clk   ( f1_rfsoc1_user_clk_out   )   ,  
    .i_data   (  i_data[1:0]  )   , //adÐÅºÅÖ±½ÓÑ¡Íê½øÈë×÷´óÊ±ÑÓ 
     
    .i_data_valid ( 1'b1 )   ,  
    .i_data_ready ( i_data_ready )   ,  
    .o_data       ( f1_rfsoc1_s_axi_tx_tdata       )   ,  
    .o_data_valid ( f1_rfsoc1_s_axi_tx_tvalid )   ,  
    .o_data_ready ( f1_rfsoc1_s_axi_tx_tready ),


    .f1_rfsoc1_m_axi_rx_tdata (f1_rfsoc1_m_axi_rx_tdata ),
    .f1_rfsoc1_m_axi_rx_tvalid(f1_rfsoc1_m_axi_rx_tvalid),

    .bigdelay_rxdata (bigdelay_rxdata ),
    .bigdelay_rxvalid(bigdelay_rxvalid)




);

      aurora_bank130_25G_4x_port_top aurora_bank130_25G_4x_port_top_inst(
      .gt_refclk1_p                (f1_rfsoc1_gt_refclk1_p          ), 
      .gt_refclk1_n                (f1_rfsoc1_gt_refclk1_n          ), 
      .rxp                         (f1_rfsoc1_rxp                   ), 
      .rxn                         (f1_rfsoc1_rxn                   ), 
      .txp                         (f1_rfsoc1_txp                   ), 
      .txn                         (f1_rfsoc1_txn                   ), 
      .s_axi_tx_tdata              (f1_rfsoc1_s_axi_tx_tdata        ), 
      .s_axi_tx_tvalid             (f1_rfsoc1_s_axi_tx_tvalid       ), 
      .s_axi_tx_tready             (f1_rfsoc1_s_axi_tx_tready       ), 
      .m_axi_rx_tdata              (f1_rfsoc1_m_axi_rx_tdata        ), 
      .m_axi_rx_tvalid             (f1_rfsoc1_m_axi_rx_tvalid       ),
      .reset_pb                    (f1_rfsoc1_reset_pb              ), 
      .pma_init                    (f1_rfsoc1_pma_init              ), 
      .init_clk                    (clk_50m                         ), 
      .drp_clk_in                  (clk_50m                         ),
      .user_clk_out                (f1_rfsoc1_user_clk_out          ),    
      .loopback                    (f1_rfsoc1_loopback              ),    
      .gt_pll_lock                 (f1_rfsoc1_gt_pll_lock           ),
      .lane_up                     (f1_rfsoc1_lane_up               ),
      .channel_up                  (f1_rfsoc1_channel_up            )
  );    
    aurora_bank130_25G_4x_initial aurora_bank130_25G_4x_initial_inst(
      .reset1			 		  (rst_50m       		           ),
      .init_clk_in	              (clk_50m          	           ),									
      .aurora_pma_init             (f1_rfsoc1_pma_init              ),
      .reset_pb                    (f1_rfsoc1_reset_pb              )          
  );

 //======================================================================//
 //-----------------F1_RFSOC_AURORA2  Configure INTERFACE----------------//
 //======================================================================//  
        wire  [255 : 0]              f1_rfsoc2_s_axi_tx_tdata         ;
        wire                         f1_rfsoc2_s_axi_tx_tvalid        ;
        wire                         f1_rfsoc2_s_axi_tx_tready        ;
        wire  [255 : 0]              f1_rfsoc2_m_axi_rx_tdata         ;
        wire                         f1_rfsoc2_m_axi_rx_tvalid        ;
        wire                         f1_rfsoc2_reset_pb               ;
        wire                         f1_rfsoc2_pma_init               ;
        wire                         f1_rfsoc2_gt_pll_lock            ;
        wire                         f1_rfsoc2_user_clk_out           ;
        wire  [2 : 0]                f1_rfsoc2_loopback               ;
        wire  [3 : 0]                f1_rfsoc2_lane_up                ;
        wire                         f1_rfsoc2_channel_up             ;     	   

        aurora_bank131_25G_4x_port_top aurora_bank131_25G_4x_port_top_inst(
        .gt_refclk1_p                (f1_rfsoc2_gt_refclk1_p          ), 
        .gt_refclk1_n                (f1_rfsoc2_gt_refclk1_n          ), 
        .rxp                         (f1_rfsoc2_rxp                   ), 
        .rxn                         (f1_rfsoc2_rxn                   ), 
        .txp                         (f1_rfsoc2_txp                   ), 
        .txn                         (f1_rfsoc2_txn                   ), 
        .s_axi_tx_tdata              (f1_rfsoc2_s_axi_tx_tdata        ), 
        .s_axi_tx_tvalid             (f1_rfsoc2_s_axi_tx_tvalid       ), 
        .s_axi_tx_tready             (f1_rfsoc2_s_axi_tx_tready       ), 
        .m_axi_rx_tdata              (f1_rfsoc2_m_axi_rx_tdata        ), 
        .m_axi_rx_tvalid             (f1_rfsoc2_m_axi_rx_tvalid       ),
        .reset_pb                    (f1_rfsoc2_reset_pb              ), 
        .pma_init                    (f1_rfsoc2_pma_init              ), 
        .init_clk                    (clk_50m                         ), 
        .drp_clk_in                  (clk_50m                         ),
        .user_clk_out                (f1_rfsoc2_user_clk_out          ),    
        .loopback                    (f1_rfsoc2_loopback              ),    
        .gt_pll_lock                 (f1_rfsoc2_gt_pll_lock           ),
        .lane_up                     (f1_rfsoc2_lane_up               ),
        .channel_up                  (f1_rfsoc2_channel_up            )
       );    
       aurora_bank131_25G_4x_initial aurora_bank131_25G_4x_initial_inst(
        .reset1			 			(rst_50m       		             ),
        .init_clk_in	                (clk_50m          	             ),									
        .aurora_pma_init             (f1_rfsoc2_pma_init              ),
        .reset_pb                    (f1_rfsoc2_reset_pb              )          
       ); 
     `endif         
 //======================================================================//
 //-----------------F2_RFSOC_AURORA1  Configure INTERFACE Ã»ÓÃµ½----------------//
 //======================================================================//  

 `ifdef AURORA_VU2      
       wire  [255 : 0]              f2_rfsoc1_s_axi_tx_tdata         ;
       wire                         f2_rfsoc1_s_axi_tx_tvalid        ;
       wire                         f2_rfsoc1_s_axi_tx_tready        ;
       wire  [255 : 0]              f2_rfsoc1_m_axi_rx_tdata         ;
       wire                         f2_rfsoc1_m_axi_rx_tvalid        ;
       wire                         f2_rfsoc1_reset_pb               ;
       wire                         f2_rfsoc1_pma_init               ;
       wire                         f2_rfsoc1_gt_pll_lock            ;
       wire                         f2_rfsoc1_user_clk_out           ;
       wire  [2 : 0]                f2_rfsoc1_loopback               ;
       wire  [3 : 0]                f2_rfsoc1_lane_up                ;
       wire                         f2_rfsoc1_channel_up             ;       	   

       aurora_bank128_25G_4x_port_top aurora_bank128_25G_4x_port_top_inst(
       .gt_refclk1_p                (f2_rfsoc1_gt_refclk1_p          ), 
       .gt_refclk1_n                (f2_rfsoc1_gt_refclk1_n          ), 
       .rxp                         (f2_rfsoc1_rxp                   ), 
       .rxn                         (f2_rfsoc1_rxn                   ), 
       .txp                         (f2_rfsoc1_txp                   ), 
       .txn                         (f2_rfsoc1_txn                   ), 
       .s_axi_tx_tdata              (f2_rfsoc1_s_axi_tx_tdata        ), 
       .s_axi_tx_tvalid             (f2_rfsoc1_s_axi_tx_tvalid       ), 
       .s_axi_tx_tready             (f2_rfsoc1_s_axi_tx_tready       ), 
       .m_axi_rx_tdata              (f2_rfsoc1_m_axi_rx_tdata        ), 
       .m_axi_rx_tvalid             (f2_rfsoc1_m_axi_rx_tvalid       ),
       .reset_pb                    (f2_rfsoc1_reset_pb              ), 
       .pma_init                    (f2_rfsoc1_pma_init              ), 
       .init_clk                    (clk_50m                         ), 
       .drp_clk_in                  (clk_50m                         ),
       .user_clk_out                (f2_rfsoc1_user_clk_out          ),    
       .loopback                    (f2_rfsoc1_loopback              ),    
       .gt_pll_lock                 (f2_rfsoc1_gt_pll_lock           ),
       .lane_up                     (f2_rfsoc1_lane_up               ),
       .channel_up                  (f2_rfsoc1_channel_up            )
   );    
     aurora_bank128_25G_4x_initial aurora_bank128_25G_4x_initial_inst(
       .reset1			 		   (rst_50m       		            ),
       .init_clk_in	               (clk_50m          	            ),									
       .aurora_pma_init             (f2_rfsoc1_pma_init              ),
       .reset_pb                    (f2_rfsoc1_reset_pb              )          
   ); 
 //======================================================================//
 //-----------------F2_RFSOC_AURORA2  Configure INTERFACEÃ»ÓÃ----------------//
 //======================================================================//   
   wire  [255 : 0]              f2_rfsoc2_s_axi_tx_tdata         ;
   wire                         f2_rfsoc2_s_axi_tx_tvalid        ;
   wire                         f2_rfsoc2_s_axi_tx_tready        ;
   wire  [255 : 0]              f2_rfsoc2_m_axi_rx_tdata         ;
   wire                         f2_rfsoc2_m_axi_rx_tvalid        ;
   wire                         f2_rfsoc2_reset_pb               ;
   wire                         f2_rfsoc2_pma_init               ;
   wire                         f2_rfsoc2_gt_pll_lock            ;
   wire                         f2_rfsoc2_user_clk_out           ;
   wire  [2 : 0]                f2_rfsoc2_loopback               ;
   wire  [3 : 0]                f2_rfsoc2_lane_up                ;
   wire                         f2_rfsoc2_channel_up             ;       	   

   aurora_bank129_25G_4x_port_top aurora_bank129_25G_4x_port_top_inst(
   .gt_refclk1_p                (f2_rfsoc2_gt_refclk1_p          ), 
   .gt_refclk1_n                (f2_rfsoc2_gt_refclk1_n          ), 
   .rxp                         (f2_rfsoc2_rxp                   ), 
   .rxn                         (f2_rfsoc2_rxn                   ), 
   .txp                         (f2_rfsoc2_txp                   ), 
   .txn                         (f2_rfsoc2_txn                   ), 
   .s_axi_tx_tdata              (f2_rfsoc2_s_axi_tx_tdata        ), 
   .s_axi_tx_tvalid             (f2_rfsoc2_s_axi_tx_tvalid       ), 
   .s_axi_tx_tready             (f2_rfsoc2_s_axi_tx_tready       ), 
   .m_axi_rx_tdata              (f2_rfsoc2_m_axi_rx_tdata        ), 
   .m_axi_rx_tvalid             (f2_rfsoc2_m_axi_rx_tvalid       ),
   .reset_pb                    (f2_rfsoc2_reset_pb              ), 
   .pma_init                    (f2_rfsoc2_pma_init              ), 
   .init_clk                    (clk_50m                         ), 
   .drp_clk_in                  (clk_50m                         ),
   .user_clk_out                (f2_rfsoc2_user_clk_out          ),    
   .loopback                    (f2_rfsoc2_loopback              ),    
   .gt_pll_lock                 (f2_rfsoc2_gt_pll_lock           ),
   .lane_up                     (f2_rfsoc2_lane_up               ),
   .channel_up                  (f2_rfsoc2_channel_up            )
 );    
 aurora_bank129_25G_4x_initial aurora_bank129_25G_4x_initial_inst(
   .reset1			 		   (rst_50m       		            ),
   .init_clk_in	               (clk_50m          	            ),									
   .aurora_pma_init             (f2_rfsoc2_pma_init              ),
   .reset_pb                    (f2_rfsoc2_reset_pb              )          
 ); 
`endif  
//======================================================================//
//-----------------------------OTHER INTERFACE--------------------------//
//======================================================================//

interface_test interface_test_inst (
//rst/clk
    .clk_50m                    (clk_50m                 ),  
    .rst_50m                    (rst_50m                 ),  
//TRIG Interface                      
    .TRIG_DIR                   (                        ),   
    .TRIG_DATA                  (                        ), 
//VU_RESETN     
    .vu0_resetn                 (vu0_resetn              ), 
    .vu1_resetn                 (vu1_resetn              ), 
//LED Interface                       
    .RFSOC_LED0                 (RFSOC_LED0              ),   
    .RFSOC_LED1                 (RFSOC_LED1              ),   
//VPX_1V8_GA Interface                   
    .VPX_1V8_GA                 (VPX_1V8_GA              ),     
//lvds    
    .P6_LVDS_P                  (                ),   
    .P6_LVDS_N                  (                ),  
    .VU9P0IO                    (VU9P0IO                 ),  
    .VU9P1IO                    (VU9P1IO                 )  
    );

//====================================================================//
//--------------------------  TEST AREA  -----------------------------//
//====================================================================//
//¼àÊÓAURORA
ddr4_vio_0 ddr4_vio_0_inst (
    .clk                        (clk_50m                                 ), 
    .probe_in0                  (c0_init_calib_complete                  ), 
    .probe_in1                  (pll_status0                             ), 
    .probe_in2                  (temp_value                              ), 
    .probe_in3                  ({current_out,voltage_out}               ), 
    .probe_in4                  ({f1_rfsoc1_lane_up, f1_rfsoc1_channel_up,
                                  f1_rfsoc2_lane_up, f1_rfsoc2_channel_up,
                                  f2_rfsoc1_lane_up, f2_rfsoc1_channel_up,
                                  f2_rfsoc2_lane_up, f2_rfsoc2_channel_up,  
                                  axi_c2c_link_status_out_vu9p0,
                                  axi_c2c_link_status_out_vu9p1,
                                  14'd0}                                 ), 
    .probe_out0                 (ddr4_test_start                         ), 
    .probe_out1                 (f1_rfsoc1_loopback                      ),  
    .probe_out2                 (f1_rfsoc2_loopback                      ),  
    .probe_out3                 (f2_rfsoc1_loopback                      ),  
    .probe_out4                 (f2_rfsoc2_loopback                      ),  
    .probe_out5                 (                                        ) 
    );


    /*=========================================*/
    wire rst1;
C_para if_logic_port_1();
Multipath_para #(.mult_road(64))wave1( );//ï¿½Ä±ï¿½ï¿½ï¿½ï¿? ï¿½ï¿½ï¿½ï¿½
// general_ch wave2( );
// general_ch wave3( );
// general_ch wave4( );
// general_ch wave5( );
// general_ch wave6( );
// general_ch wave7( );
// general_ch wave8( );











wire ila_port;
wire [255:0]	data_36path_out1			;
wire [255:0]	data_2path_out_2			;
wire [255:0]	data_2path_out_3			;
wire [255:0]	data_2path_out_4			;
wire [255:0]	data_2path_out_5			;
wire [255:0]	data_2path_out_6			;
wire [255:0]	data_2path_out_7			;
wire [255:0]	data_2path_out_8			;

logic [63:0]m00_axis_0_tdata_1;
wire [3:0]vio_adc_ampl0;
wire rst_vio;
vio_adc_ampl vio_adc_ampl (
  .clk(PL_CLK),                // input wire clk
  .probe_out0(vio_adc_ampl0) , // output wire [3 : 0] probe_out0
  .probe_out1(rst_vio)
);

always_comb begin  
    case(vio_adc_ampl0)
        4'd1:begin 
             
            m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<={m00_axis_0_tdata[15],m00_axis_0_tdata[15: 0+1]};
            m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<={m01_axis_0_tdata[15],m01_axis_0_tdata[15: 0+1]};
            m00_axis_0_tdata_1[15+16    :0+16   ]<={m00_axis_0_tdata[31],m00_axis_0_tdata[31:16+1]};
            m00_axis_0_tdata_1[15       :0      ]<={m01_axis_0_tdata[31],m01_axis_0_tdata[31:16+1]};
        end
        4'd2:begin
            m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<={{2{m00_axis_0_tdata[15]}},m00_axis_0_tdata[15: 0+2]};
            m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<={{2{m01_axis_0_tdata[15]}},m01_axis_0_tdata[15: 0+2]};
            m00_axis_0_tdata_1[15+16    :0+16   ]<={{2{m00_axis_0_tdata[31]}},m00_axis_0_tdata[31:16+2]};
            m00_axis_0_tdata_1[15       :0      ]<={{2{m01_axis_0_tdata[31]}},m01_axis_0_tdata[31:16+2]};
        end
        4'd3:begin
            m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<={{3{m00_axis_0_tdata[15]}},m00_axis_0_tdata[15: 0+3]};
            m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<={{3{m01_axis_0_tdata[15]}},m01_axis_0_tdata[15: 0+3]};
            m00_axis_0_tdata_1[15+16    :0+16   ]<={{3{m00_axis_0_tdata[31]}},m00_axis_0_tdata[31:16+3]};
            m00_axis_0_tdata_1[15       :0      ]<={{3{m01_axis_0_tdata[31]}},m01_axis_0_tdata[31:16+3]};
        end
        4'd4:begin
            m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<={{4{m00_axis_0_tdata[15]}},m00_axis_0_tdata[15: 0+4]};
            m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<={{4{m01_axis_0_tdata[15]}},m01_axis_0_tdata[15: 0+4]};
            m00_axis_0_tdata_1[15+16    :0+16   ]<={{4{m00_axis_0_tdata[31]}},m00_axis_0_tdata[31:16+4]};
            m00_axis_0_tdata_1[15       :0      ]<={{4{m01_axis_0_tdata[31]}},m01_axis_0_tdata[31:16+4]};
        end
        default:begin
            // m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<=m00_axis_0_tdata[15:0];//q2
            // m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<=m01_axis_0_tdata[15:0];//i2
            // m00_axis_0_tdata_1[15+16    :0+16   ]<=m00_axis_0_tdata[31:16];//q1
            // m00_axis_0_tdata_1[15       :0      ]<=m01_axis_0_tdata[31:16];//i1

            m00_axis_0_tdata_1[15+16*3  :0+16*3 ]<=m01_axis_0_tdata[31:16] ;//q2
            m00_axis_0_tdata_1[15+16*2  :0+16*2 ]<=m00_axis_0_tdata[31:16];//i2
            m00_axis_0_tdata_1[15+16    :0+16   ]<=m01_axis_0_tdata[15:0];//q1
            m00_axis_0_tdata_1[15       :0      ]<=m00_axis_0_tdata [15:0] ;//i1
        end
    endcase
           
           
end
// assign s00_axis_0_0_tdata[63:0]=
//                     data_36path_out1[63 : 0]; //q2
                      //i2
                      
                      
                    //i1 q1 i2 q2
// always_comb begin  
//     s02_axis_0_0_tdata[63:0]= 
//         data_2path_out_2[63     :     0]; 
       
//     s10_axis_0_0_tdata[63:0]=
//         data_2path_out_3[63     :     0]; 
      
//     s12_axis_0_0_tdata[63:0]=
//         data_2path_out_4[63     :     0];
                   
//     s20_axis_0_0_tdata[63:0]=
//         data_2path_out_5[63     :     0];

//     s22_axis_0_0_tdata[63:0]=
//         data_2path_out_6[63     :     0];

//     s30_axis_0_0_tdata[63:0]=
//         data_2path_out_7[63     :     0];
        
//     s32_axis_0_0_tdata[63:0]=
//         data_2path_out_8[63     :     0];
       
// end
logic [3:0]delay_smallest;//Ñ¡ï¿½ï¿½ï¿½ï¿½Ê±
wire [3 : 0]vio_ADDA_SEL[7:0];//Ñ¡Ö±Í¨ï¿½ï¿½ddsï¿½ï¿½ï¿½ã·¨
vio_addacase vio_addacase (
  .clk(PL_CLK),                // input wire clk
  .probe_out0( ),  // output wire [3 : 0] probe_out0
  .probe_out1(vio_ADDA_SEL[1]),
  .probe_out2(vio_ADDA_SEL[2]),
  .probe_out3(vio_ADDA_SEL[3]),
  .probe_out4(vio_ADDA_SEL[4]),
  .probe_out5(vio_ADDA_SEL[5]),
  .probe_out6(vio_ADDA_SEL[6]),
  .probe_out7(delay_smallest) 
);
logic [63:0]m00_axis_0_tdata_re;// IQÆ´ï¿½ï¿½
logic [63:0]m01_axis_0_tdata_re;
logic [63:0]m02_axis_0_tdata_re;
logic [63:0]m03_axis_0_tdata_re;
logic [63:0]m10_axis_0_tdata_re;
logic [63:0]m11_axis_0_tdata_re;
logic [63:0]m12_axis_0_tdata_re;
logic [63:0]m13_axis_0_tdata_re;
logic [63:0]m20_axis_0_tdata_re;
logic [63:0]m21_axis_0_tdata_re;
logic [63:0]m22_axis_0_tdata_re;
logic [63:0]m23_axis_0_tdata_re;
logic [63:0]m30_axis_0_tdata_re;
logic [63:0]m31_axis_0_tdata_re;
logic [63:0]m32_axis_0_tdata_re;
logic [63:0]m33_axis_0_tdata_re;
logic [63:0]alc_indata[7:0];
logic [3:0]i_userdata_sel2[7:0];
integer id0;
always_ff@(posedge clk) begin  //ï¿½ï¿½Ò»ï¿½ï¿½Öµï¿½ï¿½2 ï¿½ï¿½AD2ï¿½ï¿½Í¨ï¿½ï¿½1
	for(id0=0;id0<8;id0=id0+1)
		case(i_userdata_sel2[id0])//Ñ¡ï¿½ï¿½ï¿½ï¿½Í¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½

			4'd1:alc_indata[id0]<=m00_axis_0_tdata_re;//ï¿½ï¿½Òªï¿½ï¿½ï¿½ï¿½Ñ¡ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½8
			4'd2:alc_indata[id0]<=m01_axis_0_tdata_re;
			4'd3:alc_indata[id0]<=m02_axis_0_tdata_re;
			4'd4:alc_indata[id0]<=m03_axis_0_tdata_re;
			4'd5:alc_indata[id0]<=m10_axis_0_tdata_re;
			4'd6:alc_indata[id0]<=m11_axis_0_tdata_re;
			4'd7:alc_indata[id0]<=m12_axis_0_tdata_re;
			4'd8:alc_indata[id0]<=m13_axis_0_tdata_re;
            4'd9:alc_indata[id0]<=bigdelay_rxdata[0+:64];//´óÊ±ÑÓÍ¨µÀ1
            4'd10:alc_indata[id0]<=bigdelay_rxdata[64+:64];//´óÊ±ÑÓÍ¨µÀ2
			default:alc_indata[id0]<=0;
		endcase
end
//===================================== nco ddc complete ====================================
parameter  PAR_N = 8;
wire [16*PAR_N-1 : 0] m00_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m01_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m02_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m03_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m10_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m11_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m12_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m13_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m20_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m21_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m22_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m23_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m30_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m31_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m32_axis_0_tdata_38;
wire [16*PAR_N-1 : 0] m33_axis_0_tdata_38;

logic  vout;
(*DONT_TOUCH="yes"*)logic   difm_sel='b1;
logic  [4:0]case8sel2;
wire [31 : 0]fr38;
wire [31 : 0]fr38_vio;
wire [4:0]adc_nco2_en;
wire [31:0]rx_nco2_fr;//Èí¼þ¿ØµÚ2¸önco
vio_delay3_8 vio_delay3_8 (
  .clk(PL_CLK),                // input wire clk
  .probe_in0(vout),    // input wire [0 : 0] probe_in0
.probe_in1(rx_nco2_fr),    // input wire [31 : 0] probe_in1
  .probe_in2(fr38),    // input wire [31 : 0] probe_in2
  .probe_in3(adc_nco2_en[0]),    // input wire [0 : 0] probe_in3
  .probe_out0( ),  // output wire [0 : 0] probe_out0
  .probe_out1(fr38_vio),  // output wire [31 : 0] probe_out1
  .probe_out2(adc_nco2_en)
);
assign fr38=adc_nco2_en[0]?fr38_vio: rx_nco2_fr;
ddc_difm_8rd ddc_difm_8rd0 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m00_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m00_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m00_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m00_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m00_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m00_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m00_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m00_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m01_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m01_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m01_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m01_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m01_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m01_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m01_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m01_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m00_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m00_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m00_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m00_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m00_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m00_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m00_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m00_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m01_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m01_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m01_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m01_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m01_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m01_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m01_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m01_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout(vout),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd1 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m02_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m02_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m02_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m02_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m02_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m02_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m02_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m02_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m03_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m03_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m03_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m03_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m03_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m03_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m03_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m03_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m02_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m02_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m02_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m02_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m02_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m02_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m02_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m02_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m03_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m03_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m03_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m03_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m03_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m03_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m03_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m03_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd2 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m10_axis_0_tdata[0      +:16]}),      // input wire [15 : 0] din_i0
  .din_i1({m10_axis_0_tdata[0+16   +:16]}),      // input wire [15 : 0] din_i1
  .din_i2({m10_axis_0_tdata[0+16*2 +:16]}),      // input wire [15 : 0] din_i2
  .din_i3({m10_axis_0_tdata[0+16*3 +:16]}),      // input wire [15 : 0] din_i3
  .din_i4({m10_axis_0_tdata[0+16*4 +:16]}),      // input wire [15 : 0] din_i4
  .din_i5({m10_axis_0_tdata[0+16*5 +:16]}),      // input wire [15 : 0] din_i5
  .din_i6({m10_axis_0_tdata[0+16*6 +:16]}),      // input wire [15 : 0] din_i6
  .din_i7({m10_axis_0_tdata[0+16*7 +:16]}),      // input wire [15 : 0] din_i7
  .din_q0({m11_axis_0_tdata[0      +:16]}),      // input wire [15 : 0] din_q0
  .din_q1({m11_axis_0_tdata[0+16   +:16]}),      // input wire [15 : 0] din_q1
  .din_q2({m11_axis_0_tdata[0+16*2 +:16]}),      // input wire [15 : 0] din_q2
  .din_q3({m11_axis_0_tdata[0+16*3 +:16]}),      // input wire [15 : 0] din_q3
  .din_q4({m11_axis_0_tdata[0+16*4 +:16]}),      // input wire [15 : 0] din_q4
  .din_q5({m11_axis_0_tdata[0+16*5 +:16]}),      // input wire [15 : 0] din_q5
  .din_q6({m11_axis_0_tdata[0+16*6 +:16]}),      // input wire [15 : 0] din_q6
  .din_q7({m11_axis_0_tdata[0+16*7 +:16]}),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m10_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m10_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m10_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m10_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m10_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m10_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m10_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m10_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m11_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m11_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m11_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m11_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m11_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m11_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m11_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m11_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd3 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m12_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m12_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m12_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m12_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m12_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m12_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m12_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m12_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m13_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m13_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m13_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m13_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m13_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m13_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m13_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m13_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m12_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m12_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m12_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m12_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m12_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m12_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m12_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m12_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m13_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m13_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m13_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m13_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m13_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m13_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m13_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m13_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd4 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m20_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m20_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m20_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m20_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m20_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m20_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m20_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m20_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m21_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m21_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m21_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m21_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m21_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m21_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m21_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m21_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m20_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m20_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m20_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m20_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m20_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m20_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m20_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m20_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m21_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m21_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m21_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m21_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m21_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m21_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m21_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m21_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd5 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m22_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m22_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m22_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m22_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m22_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m22_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m22_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m22_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m23_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m23_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m23_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m23_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m23_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m23_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m23_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m23_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m22_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m22_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m22_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m22_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m22_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m22_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m22_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m22_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m23_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m23_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m23_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m23_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m23_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m23_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m23_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m23_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd6 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m30_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m30_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m30_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m30_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m30_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m30_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m30_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m30_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m31_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m31_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m31_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m31_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m31_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m31_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m31_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m31_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m30_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m30_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m30_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m30_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m30_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m30_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m30_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m30_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m31_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m31_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m31_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m31_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m31_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m31_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m31_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m31_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
ddc_difm_8rd ddc_difm_8rd7 (
  .difm_sel(difm_sel),  // input wire [0 : 0] difm_sel
  .din_i0({m32_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_i0
  .din_i1({m32_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_i1
  .din_i2({m32_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_i2
  .din_i3({m32_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_i3
  .din_i4({m32_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_i4
  .din_i5({m32_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_i5
  .din_i6({m32_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_i6
  .din_i7({m32_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_i7
  .din_q0({m33_axis_0_tdata[0      +:16] }),      // input wire [15 : 0] din_q0
  .din_q1({m33_axis_0_tdata[0+16   +:16] }),      // input wire [15 : 0] din_q1
  .din_q2({m33_axis_0_tdata[0+16*2 +:16] }),      // input wire [15 : 0] din_q2
  .din_q3({m33_axis_0_tdata[0+16*3 +:16] }),      // input wire [15 : 0] din_q3
  .din_q4({m33_axis_0_tdata[0+16*4 +:16] }),      // input wire [15 : 0] din_q4
  .din_q5({m33_axis_0_tdata[0+16*5 +:16] }),      // input wire [15 : 0] din_q5
  .din_q6({m33_axis_0_tdata[0+16*6 +:16] }),      // input wire [15 : 0] din_q6
  .din_q7({m33_axis_0_tdata[0+16*7 +:16] }),      // input wire [15 : 0] din_q7
  .fr(fr38),              // input wire [31 : 0] fr
  .vin(1'b1),            // input wire [0 : 0] vin
  .clk(PL_CLK),            // input wire clk
  .clr(rst1),            // input wire clr
  .iout0(m32_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] iout0
  .iout1(m32_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] iout1
  .iout2(m32_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] iout2
  .iout3(m32_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] iout3
  .iout4(m32_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] iout4
  .iout5(m32_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] iout5
  .iout6(m32_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] iout6
  .iout7(m32_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] iout7
  .qout0(m33_axis_0_tdata_38[0      +:16]),        // output wire [15 : 0] qout0
  .qout1(m33_axis_0_tdata_38[0+16   +:16]),        // output wire [15 : 0] qout1
  .qout2(m33_axis_0_tdata_38[0+16*2 +:16]),        // output wire [15 : 0] qout2
  .qout3(m33_axis_0_tdata_38[0+16*3 +:16]),        // output wire [15 : 0] qout3
  .qout4(m33_axis_0_tdata_38[0+16*4 +:16]),        // output wire [15 : 0] qout4
  .qout5(m33_axis_0_tdata_38[0+16*5 +:16]),        // output wire [15 : 0] qout5
  .qout6(m33_axis_0_tdata_38[0+16*6 +:16]),        // output wire [15 : 0] qout6
  .qout7(m33_axis_0_tdata_38[0+16*7 +:16]),        // output wire [15 : 0] qout7
  .vout( ),          // output wire [0 : 0] vout
  .dds_i0( ),      // output wire [15 : 0] dds_i0
  .dds_i1( ),      // output wire [15 : 0] dds_i1
  .dds_i2( ),      // output wire [15 : 0] dds_i2
  .dds_i3( ),      // output wire [15 : 0] dds_i3
  .dds_i4( ),      // output wire [15 : 0] dds_i4
  .dds_i5( ),      // output wire [15 : 0] dds_i5
  .dds_i6( ),      // output wire [15 : 0] dds_i6
  .dds_i7( ),      // output wire [15 : 0] dds_i7
  .dds_q0( ),      // output wire [15 : 0] dds_q0
  .dds_q1( ),      // output wire [15 : 0] dds_q1
  .dds_q2( ),      // output wire [15 : 0] dds_q2
  .dds_q3( ),      // output wire [15 : 0] dds_q3
  .dds_q4( ),      // output wire [15 : 0] dds_q4
  .dds_q5( ),      // output wire [15 : 0] dds_q5
  .dds_q6( ),      // output wire [15 : 0] dds_q6
  .dds_q7( )      // output wire [15 : 0] dds_q7
);
//=================================================================================================
always_ff@(posedge PL_CLK) begin 
    case(case8sel2)
        5'd1:begin
            m00_axis_0_tdata_re<={m01_axis_0_tdata_38[0+16*4 +16 +:16] ,m00_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m01_axis_0_tdata_38[0      +16 +:16] ,m00_axis_0_tdata_38[0      +16 +:16]   };//I2 Q2
            m01_axis_0_tdata_re<={m03_axis_0_tdata_38[0+16*4 +16 +:16] ,m02_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m03_axis_0_tdata_38[0      +16 +:16] ,m02_axis_0_tdata_38[0      +16 +:16]  };
            m02_axis_0_tdata_re<={m11_axis_0_tdata_38[0+16*4 +16 +:16] ,m10_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m11_axis_0_tdata_38[0      +16 +:16] ,m10_axis_0_tdata_38[0      +16 +:16]   };
            m03_axis_0_tdata_re<={m13_axis_0_tdata_38[0+16*4 +16 +:16] ,m12_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m13_axis_0_tdata_38[0      +16 +:16] ,m12_axis_0_tdata_38[0      +16 +:16]   };
            m10_axis_0_tdata_re<={m21_axis_0_tdata_38[0+16*4 +16 +:16] ,m20_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m21_axis_0_tdata_38[0      +16 +:16] ,m20_axis_0_tdata_38[0      +16 +:16]   };
            m11_axis_0_tdata_re<={m23_axis_0_tdata_38[0+16*4 +16 +:16] ,m22_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m23_axis_0_tdata_38[0      +16 +:16] ,m22_axis_0_tdata_38[0      +16 +:16]  };
            m12_axis_0_tdata_re<={m31_axis_0_tdata_38[0+16*4 +16 +:16] ,m30_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m31_axis_0_tdata_38[0      +16 +:16] ,m30_axis_0_tdata_38[0      +16 +:16]  };
            m13_axis_0_tdata_re<={m33_axis_0_tdata_38[0+16*4 +16 +:16] ,m32_axis_0_tdata_38[0+16*4 +16 +:16], 
                                 m33_axis_0_tdata_38[0      +16 +:16] ,m32_axis_0_tdata_38[0      +16 +:16]   };
        end
        5'd2:begin
            m00_axis_0_tdata_re<={m01_axis_0_tdata_38[0+16*4 +16*2 +:16],  m00_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m01_axis_0_tdata_38[0      +16*2 +:16],  m00_axis_0_tdata_38[0      +16*2 +:16]   }; 
            m01_axis_0_tdata_re<={m03_axis_0_tdata_38[0+16*4 +16*2 +:16],  m02_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m03_axis_0_tdata_38[0      +16*2 +:16],  m02_axis_0_tdata_38[0      +16*2 +:16]   };
            m02_axis_0_tdata_re<={m11_axis_0_tdata_38[0+16*4 +16*2 +:16],  m10_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m11_axis_0_tdata_38[0      +16*2 +:16],  m10_axis_0_tdata_38[0      +16*2 +:16]   };
            m03_axis_0_tdata_re<={m13_axis_0_tdata_38[0+16*4 +16*2 +:16],  m12_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m13_axis_0_tdata_38[0      +16*2 +:16],  m12_axis_0_tdata_38[0      +16*2 +:16]   };
            m10_axis_0_tdata_re<={m21_axis_0_tdata_38[0+16*4 +16*2 +:16],  m20_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m21_axis_0_tdata_38[0      +16*2 +:16],  m20_axis_0_tdata_38[0      +16*2 +:16]   };
            m11_axis_0_tdata_re<={m23_axis_0_tdata_38[0+16*4 +16*2 +:16],  m22_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m23_axis_0_tdata_38[0      +16*2 +:16],  m22_axis_0_tdata_38[0      +16*2 +:16]   };
            m12_axis_0_tdata_re<={m31_axis_0_tdata_38[0+16*4 +16*2 +:16],  m30_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m31_axis_0_tdata_38[0      +16*2 +:16],  m30_axis_0_tdata_38[0      +16*2 +:16]   };
            m13_axis_0_tdata_re<={m33_axis_0_tdata_38[0+16*4 +16*2 +:16],  m32_axis_0_tdata_38[0+16*4 +16*2 +:16] ,
                                 m33_axis_0_tdata_38[0      +16*2 +:16],  m32_axis_0_tdata_38[0      +16*2 +:16]   };
        end
        5'd3:begin
            m00_axis_0_tdata_re<={m01_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m00_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m01_axis_0_tdata_38[0      +16*3 +:16] ,m00_axis_0_tdata_38[0      +16*3 +:16]   };// 
            m01_axis_0_tdata_re<={m03_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m02_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m03_axis_0_tdata_38[0      +16*3 +:16] ,m02_axis_0_tdata_38[0      +16*3 +:16]   };
            m02_axis_0_tdata_re<={m11_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m10_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m11_axis_0_tdata_38[0      +16*3 +:16] ,m10_axis_0_tdata_38[0      +16*3 +:16]   };
            m03_axis_0_tdata_re<={m13_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m12_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m13_axis_0_tdata_38[0      +16*3 +:16] ,m12_axis_0_tdata_38[0      +16*3 +:16]   };
            m10_axis_0_tdata_re<={m21_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m20_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m21_axis_0_tdata_38[0      +16*3 +:16] ,m20_axis_0_tdata_38[0      +16*3 +:16]   };
            m11_axis_0_tdata_re<={m23_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m22_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m23_axis_0_tdata_38[0      +16*3 +:16] ,m22_axis_0_tdata_38[0      +16*3 +:16]   };
            m12_axis_0_tdata_re<={m31_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m30_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m31_axis_0_tdata_38[0      +16*3 +:16] ,m30_axis_0_tdata_38[0      +16*3 +:16]   };
            m13_axis_0_tdata_re<={m33_axis_0_tdata_38[0+16*4 +16*3 +:16] ,m32_axis_0_tdata_38[0+16*4 +16*3 +:16] ,
                                 m33_axis_0_tdata_38[0      +16*3 +:16] ,m32_axis_0_tdata_38[0      +16*3 +:16]   };
        end

        default:begin
            m00_axis_0_tdata_re<={m01_axis_0_tdata_38[0+16*4 +:16] ,    m00_axis_0_tdata_38[0+16*4 +:16] ,//ï¿½ï¿½Ê±ï¿½ï¿½ï¿½ï¿½
                                 m01_axis_0_tdata_38[0      +:16]     ,m00_axis_0_tdata_38[0      +:16]   };//I1 Q1
            m01_axis_0_tdata_re<={m03_axis_0_tdata_38[0+16*4 +:16] ,    m02_axis_0_tdata_38[0+16*4 +:16] ,
                                 m03_axis_0_tdata_38[0      +:16]     ,m02_axis_0_tdata_38[0      +:16]   };
            m02_axis_0_tdata_re<={m11_axis_0_tdata_38[0+16*4 +:16] ,    m10_axis_0_tdata_38[0+16*4 +:16] ,
                                 m11_axis_0_tdata_38[0      +:16]     ,m10_axis_0_tdata_38[0      +:16]   };
            m03_axis_0_tdata_re<={m13_axis_0_tdata_38[0+16*4 +:16] ,    m12_axis_0_tdata_38[0+16*4 +:16] ,
                                 m13_axis_0_tdata_38[0      +:16]     ,m12_axis_0_tdata_38[0      +:16]   };
            m10_axis_0_tdata_re<={m21_axis_0_tdata_38[0+16*4 +:16] ,    m20_axis_0_tdata_38[0+16*4 +:16] ,
                                 m21_axis_0_tdata_38[0      +:16]     ,m20_axis_0_tdata_38[0      +:16]   };
            m11_axis_0_tdata_re<={m23_axis_0_tdata_38[0+16*4 +:16] ,    m22_axis_0_tdata_38[0+16*4 +:16] ,
                                 m23_axis_0_tdata_38[0      +:16]     ,m22_axis_0_tdata_38[0      +:16]   };
            m12_axis_0_tdata_re<={m31_axis_0_tdata_38[0+16*4 +:16] ,    m30_axis_0_tdata_38[0+16*4 +:16] ,
                                 m31_axis_0_tdata_38[0      +:16]     ,m30_axis_0_tdata_38[0      +:16]   };
            m13_axis_0_tdata_re<={m33_axis_0_tdata_38[0+16*4 +:16] ,    m32_axis_0_tdata_38[0+16*4 +:16] ,
                                 m33_axis_0_tdata_38[0      +:16]     ,m32_axis_0_tdata_38[0      +:16]   };
        end
    endcase
    
end


// assign bd_i1_add={bd_i1[15],bd_i1} +{data_2path_out_4[15],data_2path_out_4[0     +:16]};
// assign bd_q1_add={bd_q1[15],bd_q1} +{data_2path_out_4[31],data_2path_out_4[0+16*1+:16]};
// assign bd_i2_add={bd_i2[15],bd_i2} +{data_2path_out_4[47],data_2path_out_4[0+16*2+:16]};
// assign bd_q2_add={bd_q2[15],bd_q2} +{data_2path_out_4[63],data_2path_out_4[0+16*3+:16]};

logic [63:0]data_out1;
logic [63:0]data_out2;
logic [63:0]data_out3;
genvar ca8;
generate
    for(ca8=0;ca8<1;ca8=ca8+1)
        always_ff@(posedge PL_CLK) begin  
    case(vio_ADDA_SEL[ca8])
    4'd7:begin
    //4'd2:begin//ï¿½ã·¨ ddsï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
        s00_axis_0_0_tdata[63:0]<=
                    data_36path_out1[63 : 0];
        s02_axis_0_0_tdata[63:0]<= data_2path_out_2[63     :     0]; 

        s10_axis_0_0_tdata[63:0]<=data_2path_out_3[63     :     0]; 

        s12_axis_0_0_tdata[63:0]<=data_2path_out_4[63     :     0];

        s20_axis_0_0_tdata[63:0]<=data_2path_out_5[63     :     0];

        s22_axis_0_0_tdata[63:0]<=data_2path_out_6[63     :     0];

        s30_axis_0_0_tdata[63:0]<=data_2path_out_7[63     :     0];

        s32_axis_0_0_tdata[63:0]<=data_2path_out_8[63     :     0];
    end
    4'd6:begin
     //4'd1:begin //DAï¿½ï¿½ q+i Ö±Í¨
        //case()
            s00_axis_0_0_tdata[63:0]<=  alc_indata[0];    
            s02_axis_0_0_tdata[63:0]<=  alc_indata[1];
            s10_axis_0_0_tdata[63:0]<=  alc_indata[2];
            s12_axis_0_0_tdata[63:0]<=  alc_indata[3];
            s20_axis_0_0_tdata[63:0]<=  alc_indata[4];
            s22_axis_0_0_tdata[63:0]<=  alc_indata[5];
            s30_axis_0_0_tdata[63:0]<=  alc_indata[6];
            s32_axis_0_0_tdata[63:0]<=  alc_indata[7];
        //endcase
    end
    // 4'd3:begin
    //     s12_axis_0_0_tdata[0     +:16]<=bd_i1_add[16:1];
    //     s12_axis_0_0_tdata[0+16*1+:16]<=bd_q1_add[16:1];
    //     s12_axis_0_0_tdata[0+16*2+:16]<=bd_i2_add[16:1];
    //     s12_axis_0_0_tdata[0+16*3+:16]<=bd_q2_add[16:1];




    // end
    4'd5:begin
    //default:begin//0ï¿½ï¿½Ñ¡ddsï¿½ï¿½ï¿½ï¿½Òªï¿½ï¿½Ò»ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿? logic top
        s00_axis_0_0_tdata[63:0]<=
                    data_36path_out1[63 : 0];
        s02_axis_0_0_tdata[63:0]<= data_2path_out_2[63     :     0]; 

        s10_axis_0_0_tdata[63:0]<=data_2path_out_3[63     :     0]; 

        s12_axis_0_0_tdata[63:0]<=data_2path_out_4[63     :     0];

        s20_axis_0_0_tdata[63:0]<=data_2path_out_5[63     :     0];

        s22_axis_0_0_tdata[63:0]<=data_2path_out_6[63     :     0];

        s30_axis_0_0_tdata[63:0]<=data_2path_out_7[63     :     0];

        s32_axis_0_0_tdata[63:0]<=data_2path_out_8[63     :     0];
    end
    4'd8:begin
    //4'd3:begin//ÐÂÔö²âÊÔ¹¦ÄÜ
        s00_axis_0_0_tdata[63:0]<=data_36path_out1[63 : 0];
        s02_axis_0_0_tdata[63:0]<= data_2path_out_2[63     :     0]; 
        s10_axis_0_0_tdata[63:0]<=data_2path_out_3[63     :     0]; 
        s12_axis_0_0_tdata[63:0]<=data_2path_out_4[63     :     0];
        s20_axis_0_0_tdata[63:0]<=data_2path_out_5[63     :     0];

        s22_axis_0_0_tdata[63:0]<= data_out1;
        s30_axis_0_0_tdata[63:0]<= data_out2;
        s32_axis_0_0_tdata[63:0]<= data_out3;
    end
    4'd1:begin// 
        s00_axis_0_0_tdata[63:0]<=  {alc_indata[0][16*2+:16],alc_indata[0][16*3+:16],alc_indata[0][0+:16],alc_indata[0][16+:16]};
        s02_axis_0_0_tdata[63:0]<=  {alc_indata[1][16*2+:16],alc_indata[1][16*3+:16],alc_indata[1][0+:16],alc_indata[1][16+:16]};
        s10_axis_0_0_tdata[63:0]<=  {alc_indata[2][16*2+:16],alc_indata[2][16*3+:16],alc_indata[2][0+:16],alc_indata[2][16+:16]};
        s12_axis_0_0_tdata[63:0]<=  {alc_indata[3][16*2+:16],alc_indata[3][16*3+:16],alc_indata[3][0+:16],alc_indata[3][16+:16]};
        s20_axis_0_0_tdata[63:0]<=  {alc_indata[4][16*2+:16],alc_indata[4][16*3+:16],alc_indata[4][0+:16],alc_indata[4][16+:16]};
        s22_axis_0_0_tdata[63:0]<=  {alc_indata[5][16*2+:16],alc_indata[5][16*3+:16],alc_indata[5][0+:16],alc_indata[5][16+:16]};
        s30_axis_0_0_tdata[63:0]<=  {alc_indata[6][16*2+:16],alc_indata[6][16*3+:16],alc_indata[6][0+:16],alc_indata[6][16+:16]};
        s32_axis_0_0_tdata[63:0]<=  {alc_indata[7][16*2+:16],alc_indata[7][16*3+:16],alc_indata[7][0+:16],alc_indata[7][16+:16]};
    end
    4'd2:begin//Ô­À´µÄ2
        s00_axis_0_0_tdata[63:0]<={data_36path_out1[16*2+:16],data_36path_out1[16*3+:16],data_36path_out1[0+:16],data_36path_out1[16+:16]} ;
        s02_axis_0_0_tdata[63:0]<={data_2path_out_2[16*2+:16],data_2path_out_2[16*3+:16],data_2path_out_2[0+:16],data_2path_out_2[16+:16]} ; 
        s10_axis_0_0_tdata[63:0]<={data_2path_out_3[16*2+:16],data_2path_out_3[16*3+:16],data_2path_out_3[0+:16],data_2path_out_3[16+:16]} ; 
        s12_axis_0_0_tdata[63:0]<={data_2path_out_4[16*2+:16],data_2path_out_4[16*3+:16],data_2path_out_4[0+:16],data_2path_out_4[16+:16]} ;
        s20_axis_0_0_tdata[63:0]<={data_2path_out_5[16*2+:16],data_2path_out_5[16*3+:16],data_2path_out_5[0+:16],data_2path_out_5[16+:16]} ;
        s22_axis_0_0_tdata[63:0]<={data_2path_out_6[16*2+:16],data_2path_out_6[16*3+:16],data_2path_out_6[0+:16],data_2path_out_6[16+:16]} ;
        s30_axis_0_0_tdata[63:0]<={data_2path_out_7[16*2+:16],data_2path_out_7[16*3+:16],data_2path_out_7[0+:16],data_2path_out_7[16+:16]} ;
        s32_axis_0_0_tdata[63:0]<={data_2path_out_8[16*2+:16],data_2path_out_8[16*3+:16],data_2path_out_8[0+:16],data_2path_out_8[16+:16]} ;
    end
  
    default:begin//Ô­À´µÄ default
        s00_axis_0_0_tdata[63:0]<={data_36path_out1[16*2+:16],data_36path_out1[16*3+:16],data_36path_out1[0+:16],data_36path_out1[16+:16]} ;
        s02_axis_0_0_tdata[63:0]<={data_2path_out_2[16*2+:16],data_2path_out_2[16*3+:16],data_2path_out_2[0+:16],data_2path_out_2[16+:16]} ;
        s10_axis_0_0_tdata[63:0]<={data_2path_out_3[16*2+:16],data_2path_out_3[16*3+:16],data_2path_out_3[0+:16],data_2path_out_3[16+:16]} ;
        s12_axis_0_0_tdata[63:0]<={data_2path_out_4[16*2+:16],data_2path_out_4[16*3+:16],data_2path_out_4[0+:16],data_2path_out_4[16+:16]} ;
        s20_axis_0_0_tdata[63:0]<={data_2path_out_5[16*2+:16],data_2path_out_5[16*3+:16],data_2path_out_5[0+:16],data_2path_out_5[16+:16]} ;
        s22_axis_0_0_tdata[63:0]<={data_2path_out_6[16*2+:16],data_2path_out_6[16*3+:16],data_2path_out_6[0+:16],data_2path_out_6[16+:16]} ;
        s30_axis_0_0_tdata[63:0]<={data_2path_out_7[16*2+:16],data_2path_out_7[16*3+:16],data_2path_out_7[0+:16],data_2path_out_7[16+:16]} ;
        s32_axis_0_0_tdata[63:0]<={data_2path_out_8[16*2+:16],data_2path_out_8[16*3+:16],data_2path_out_8[0+:16],data_2path_out_8[16+:16]} ;
    end

        

    endcase
end



endgenerate
logic [11:0]amp_path1;//184
logic [11:0]amp_path2;//185
logic [11:0]amp_path3;//186

logic [11:0]amp_path4;//187
aj23_top u_aj23_top(
.clk         (PL_CLK       )  ,
.rst         (rst1       )  ,
.data_in1    (m12_axis_0_tdata_re  )  ,//7
.data_in2    (m13_axis_0_tdata_re  )  ,//8
.data_out1   (data_out1 )  ,
.data_out2   (data_out2 )  ,
.data_out3   (data_out3 )  ,
.amp_path1   (amp_path1 )  ,
.amp_path2   (amp_path2 )  ,
.amp_path3   (amp_path3 )  ,
.amp_path4 (amp_path4)

);



wire   [16:0]bd_i1_add;
wire   [16:0]bd_q1_add;
wire   [16:0]bd_i2_add;
wire   [16:0]bd_q2_add;

wire   [15:0]bd_i1;
wire   [15:0]bd_q1;
wire   [15:0]bd_i2;
wire   [15:0]bd_q2;
assign bd_i1=bigdelay_rxdata[0     +:16];
assign bd_q1=bigdelay_rxdata[0+16   +:16];
assign bd_i2=bigdelay_rxdata[0+16*2 +:16];
assign bd_q2=bigdelay_rxdata[0+16*3 +:16];

 
wire clk;
wire rst;
wire rst_global_reg;
assign rst_global_reg=(!RFSOC_rst_n) |rst_vio;
alias clk=PL_CLK;
logic [2:0]rst_gl;
always @(posedge clk or posedge rst_global_reg) begin
    if(rst_global_reg)
        rst_gl<='b111;
    else
        rst_gl<={rst_gl, rst_global_reg};
end
   alias  rst=rst1;

    BUFG BUFG_inst8 (
      .O(rst1), // 1-bit output: Clock output
      .I(rst_gl[2])  // 1-bit input: Clock input
   );

Multipath_para Multipath_para1();
C_para C_para1();
//assign s02_axis_0_0_tdata =data_2path_out_2;
`ifdef ALC_8
naka_param naka_p[7:0]();
logic [31:0]dds_fr;
multipath_select multipath_select_0();
logic write_param_wrcs;
logic write_param_wren;
logic [19:0] write_param_wradd;
logic [31:0]write_param_wrdat;
always_ff @( posedge  local_clk_vu9p) begin  
    write_param_wrcs<=local_wrcs_vu9p[0]|local_wrcs_vu9p[1]|local_wrcs_vu9p[3]|( |local_wrcs_vu9p[15:5]);
    write_param_wren<=local_wren_vu9p;
    write_param_wradd<=local_wradd_vu9p;
    write_param_wrdat<=local_wrdat_vu9p;
end
logic [31:0]local_rddat_regALG;//csÎª0Ê±validÒ»Ö±ÓÐ£¬Ö»Çø·Ödata
logic local_rdvad_regALG;
logic local_bus_rd_sel;
always @(posedge local_clk_vu9p) 
    if(local_rdadd_vu9p[19:2]>=4096 & local_rden_vu9p& local_rdcs_vu9p[0] )
        local_bus_rd_sel<=1 ; 
    else 
        local_bus_rd_sel<=0;
 

assign local_rddat_vu9p[31:0]= (~local_bus_rd_sel)?local_rddat_vu9p_ini :local_rddat_regALG;

RF_board_reg rf_reg1();
RF_board_reg rf_reg2();
RF_board_reg rf_reg3();

RF_board_reg real_rfSPI[3:0]();

wire [19 : 0]code_delay  ;
wire [31 : 0]code_simtime;
wire [0 : 0] code_en     ;
wire [0 : 0] code_polar  ;
wire [3 : 0] o_userdata_sel1[7:0] ;

RegSwitch_3 u_RegSwitch(
    .clk(PL_CLK),
    .rst1(rst1),
    .local_rst(local_rst_vu9p),
    .local_clk      (local_clk_vu9p),
    .local_wrcs     (write_param_wrcs)  ,
    //.local_wrcs     (local_wrcs_vu9p[15])  ,
    .local_wren     (write_param_wren    ) ,
    .local_wradd    (write_param_wradd[19:2]   ) ,
    .local_wrdat    (write_param_wrdat   ) ,

    .local_rddat ( local_rddat_regALG) ,
    .local_rdvad ( local_rdvad_regALG) ,
    .local_rdcs  (local_rdcs_vu9p[0] ) ,
    .local_rden  (local_rden_vu9p ) ,
    .local_rdadd (local_rdadd_vu9p[19:2]) ,



    .sp_para (if_logic_port_1),
    .wave1(wave1) ,
    .naka_p(naka_p),
    //.rst1(rst1)


    .top_data_sel(vio_ADDA_SEL[0]),//Ñ¡ï¿½ï¿½DAï¿½ï¿½ï¿½ï¿½
    .dds_fr(dds_fr),//dds Æµï¿½ï¿½
    .case8sel2(case8sel2),
    .v9pC_link0(v9pC_link[0]),
    .code_delay   (code_delay   ),
    .code_simtime (code_simtime ),
    .code_en      (code_en      ),
    .code_polar   (code_polar   ) ,
    .i_userdata_sel2(i_userdata_sel2),
    .o_userdata_sel1(o_userdata_sel1),


    .multipath_select_0(multipath_select_0), //Ñ¡ï¿½à¾¶
    .rf_reg1( real_rfSPI ),

    .rx_nco2_fr(rx_nco2_fr),

    .amp_path1  (amp_path1),
    .amp_path2  (amp_path2),
    .amp_path3  (amp_path3),
.amp_path4  (amp_path4) 

);

User_Logic_Top_3 u_User_Logic_Top_3(
    .dds_fr(dds_fr),
    .userclk				(clk				)		,
    .userrst				(rst1				)		,
    .data_36path_in1		(   alc_indata[0]		)		,
    .data_2path_in_2		(   alc_indata[1]		)		,
    .data_2path_in_3		(   alc_indata[2]		)		,
    .data_2path_in_4		(   alc_indata[3]		)		,
    .data_2path_in_5		(   alc_indata[4]		)		,
    .data_2path_in_6		(   alc_indata[5]		)		,
    .data_2path_in_7		(   alc_indata[6]		)		,
    .data_2path_in_8		(   alc_indata[7]		)		,
    .data_36path_out1		(data_36path_out1	)		,
    .data_2path_out_2		(data_2path_out_2	)		,
    .data_2path_out_3		(data_2path_out_3	)		,
    .data_2path_out_4		(data_2path_out_4	)		,
    .data_2path_out_5		(data_2path_out_5	)		,
    .data_2path_out_6		(data_2path_out_6	)		,
    .data_2path_out_7		(data_2path_out_7	)		,
    .data_2path_out_8		(data_2path_out_8	)		,
    .Multipath_para1(wave1),
    .C_para1(if_logic_port_1),
    .naka_p(naka_p),
    .ila_port(),
    //.i_userdata_sel2(i_userdata_sel2),
    .vio_ADDA_SEL(vio_ADDA_SEL[0]),
    .multipath_select_0(multipath_select_0),

    .code_delay   (code_delay   ),
    .code_simtime (code_simtime ),
    .code_en      (code_en      ),
    .code_polar   (code_polar   ) ,
    .o_userdata_sel1(o_userdata_sel1)

);

`endif  
assign  local_clk_vu9p=local_clk_vu9p_0;



    fs_ctrl2 u_fs_ctrl(//4cao
        .clk                (local_clk_vu9p     ),
        .rst(local_rst_vu9p   ),
        .addr           (        ),
        .t1_atten           (  ),
  
        .fs_ctrl       (  ),
        .fs_ctrl_vlid       (    ),//ÉÏÉýÑØ´¦·£Ð´
        .spi_cs             (spi_cs6         ),
        .spi_clk            (spi_clk6        ),
        .spi_mosi           (spi_mosi6       ),
        .spi_miso           (spi_miso6       ),
        .rf_reg1(real_rfSPI[2])
        //.rf_reg1(rf_reg1)
        
    );  

/*
5²Ü»úÏ» ¼æÈÝ6²Û 3/4²Û
Í¨µÀË³Ðò£º´Ó»úÏä×î¸ß1²Ü¿ªÊ¼ÎªµÍµØÖ·
S1== 3C
spi_cs6 E2-AT7
spi_clk6 B2- AT5
spi_mosi6 D1-AU4
spi_miso6 A1-AV6

B1=S2 MISO AV5 
E1=S2 MOSI AU3
F2=S2 CS AT6
C2=S2 CLK AU5


*/

/*
S3=5CAO
SPI_6C_CLK_S3   -B4-AR7
SPI_6C_CS_S3    -E4-AP6
SPI_6C_MISO_S3  -A3-AU8
SPI_6C_MOSI_S3  -D3-AU7

S4=6CAO
SPI_6C_CLK_S4   -C4-AR6
SPI_6C_CS_S4    -F4-AP5
SPI_6C_MISO_S4  -B3-AV8
SPI_6C_MOSI_S4  -E3-AV7

*/


vio_RFspi_tt vio_RFspi_tt (
  .clk(local_clk_vu9p),                // input wire clk
  .probe_out0(
        {
        rf_reg1.wr_ena    ,
        rf_reg1.fr_1      ,
        rf_reg1.fr_2      ,
        // rf_reg1.wk_ste    ,
        // rf_reg1.trx_ste   ,
        // rf_reg1.tx_atten  ,
        // rf_reg1.rx_atten  ,

        reg1_ch2_wk,
        reg1_ch1_wk,
        reg1_ch2_TRX,
        reg1_ch1_TRX,
        reg1_tx2_atten,
        reg1_tx1_atten,
        reg1_rx2_atten,
        reg1_rx1_atten,


        rf_reg1.rx_agc    ,
        rf_reg1.addr_rf ,
        rf_reg1.ref_switch 
          
    }
  )  // output wire [170 : 0] probe_out0
);









    fs_ctrl2 u_fs_ctrl2(//3cao
        .clk                (local_clk_vu9p     ),
        .rst(local_rst_vu9p   ),
        .addr           (        ),
        .t1_atten           (  ),
  
        .fs_ctrl       (  ),
        .fs_ctrl_vlid       (    ),//ÉÏÉýÑØ´¦·£Ð´
        .spi_cs             (spi_cs7         ),
        .spi_clk            (spi_clk7        ),
        .spi_mosi           (spi_mosi7       ),
        .spi_miso           (spi_miso7       ),
        .rf_reg1(real_rfSPI[3])
        //.rf_reg1(rf_reg3)
        
    ); 



(*DONT_TOUCH="yes"*)logic [7:0]reg3_tx1_atten,reg1_tx1_atten;
(*DONT_TOUCH="yes"*)logic [7:0]reg3_tx2_atten,reg1_tx2_atten;

(*DONT_TOUCH="yes"*)logic [7:0]reg3_rx1_atten,reg1_rx1_atten;
(*DONT_TOUCH="yes"*)logic [7:0]reg3_rx2_atten,reg1_rx2_atten;

(*DONT_TOUCH="yes"*)logic [7:0]reg3_ch1_wk,reg1_ch1_wk;
(*DONT_TOUCH="yes"*)logic [7:0]reg3_ch2_wk,reg1_ch2_wk;

(*DONT_TOUCH="yes"*)logic[3:0]reg3_ch1_TRX,reg1_ch1_TRX;
(*DONT_TOUCH="yes"*)logic[3:0]reg3_ch2_TRX,reg1_ch2_TRX;

always_comb begin//²âÊÔÓÃ  
    rf_reg3.wk_ste  ={reg3_ch2_wk   ,reg3_ch1_wk    };
    rf_reg3.trx_ste ={reg3_ch2_TRX  ,reg3_ch1_TRX   };
    rf_reg3.tx_atten={reg3_tx2_atten,reg3_tx1_atten };
    rf_reg3.rx_atten={reg3_rx2_atten,reg3_rx1_atten };
end

always_comb begin//²âÊÔÓÃ2  2
    rf_reg1.wk_ste  ={reg1_ch2_wk   ,reg1_ch1_wk    };
    rf_reg1.trx_ste ={reg1_ch2_TRX  ,reg1_ch1_TRX   };
    rf_reg1.tx_atten={reg1_tx2_atten,reg1_tx1_atten };
    rf_reg1.rx_atten={reg1_rx2_atten,reg1_rx1_atten };
end

vio_RFspi_tt vio_RFspi_tt2 (
  .clk(local_clk_vu9p),                // input wire clk
  .probe_out0(
        {
        rf_reg3.wr_ena    ,
        rf_reg3.fr_1      ,
        rf_reg3.fr_2      ,
        // rf_reg3.wk_ste    ,
        // rf_reg3.trx_ste   ,
        // rf_reg3.tx_atten  ,
        // rf_reg3.rx_atten  ,

        reg3_ch2_wk,
        reg3_ch1_wk,
        reg3_ch2_TRX,
        reg3_ch1_TRX,
        reg3_tx2_atten,
        reg3_tx1_atten,
        reg3_rx2_atten,
        reg3_rx1_atten,


        rf_reg3.rx_agc    ,
        rf_reg3.addr_rf ,
        rf_reg3.ref_switch 
          
    }
  )  // output wire [170 : 0] probe_out0
);

    fs_ctrl2 u_fs_ctrl_S3(
        .clk                (local_clk_vu9p     ),
        .rst(local_rst_vu9p   ),
        //.addr           (        ),
        //.t1_atten           (  ),
  
        //.fs_ctrl       (  ),
        //.fs_ctrl_vlid       (    ),//ÉÏÉýÑØ´¦·£Ð´
        .spi_cs             ( SPI_6C_CS_S3      ),
        .spi_clk            ( SPI_6C_CLK_S3        ),
        .spi_mosi           ( SPI_6C_MOSI_S3       ),
        .spi_miso           ( SPI_6C_MISO_S3     ),
        .rf_reg1(real_rfSPI[1])
        //.rf_reg1(rf_reg1)
        
    );  

        fs_ctrl2 u_fs_ctrl_S4(
        .clk                (local_clk_vu9p     ),
        .rst(local_rst_vu9p   ),
        //.addr           (        ),
        //.t1_atten           (  ),
  
        //.fs_ctrl       (  ),
        //.fs_ctrl_vlid       (    ),//ÉÏÉýÑØ´¦·£Ð´
        .spi_cs             (SPI_6C_CS_S4        ),
        .spi_clk            (SPI_6C_CLK_S4       ),
        .spi_mosi           (SPI_6C_MOSI_S4      ),
        .spi_miso           (SPI_6C_MISO_S4      ),
        .rf_reg1(real_rfSPI[0])
        //.rf_reg1(rf_reg1)
        
    ); 

endmodule
