`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/21 19:13:11
// Design Name: 
// Module Name: aurora_fiber_3125G_4x_port_top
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
module aurora_bank130_25G_4x_port_top(
    input            gt_refclk1_p               , 
    input            gt_refclk1_n               , 
    input   [3 : 0]  rxp                        , 
    input   [3 : 0]  rxn                        , 
    output  [3 : 0]  txp                        , 
    output  [3 : 0]  txn                        , 
    input            reset_pb                   , 
    input            pma_init                   , 
    input            init_clk                   , 
    input            drp_clk_in                 , 
    output           user_clk_out               , 
    input  [255 : 0] s_axi_tx_tdata             , 
    input            s_axi_tx_tvalid            , 
    output           s_axi_tx_tready            , 
    output [255 : 0] m_axi_rx_tdata             , 
    output           m_axi_rx_tvalid            ,
    input  [2 : 0]   loopback                   ,
    output           gt_pll_lock                ,
    output [3 : 0]   lane_up                    ,
    output           channel_up                 
);

    wire            link_reset_out              ;
    wire            sync_clk_out                ;
    wire            gt_qpllclk_quad4_out        ;
    wire            gt_qpllrefclk_quad4_out     ;
    wire            gt_qpllrefclklost_out       ;
    wire            gt_qplllock_out             ;
    wire            hard_err                    ;
    wire            soft_err                    ;
    wire            tx_out_clk                  ;
    wire            mmcm_not_locked_out         ;
    wire            sys_reset_out               ;
    wire            gt_reset_out                ;
    wire            gt_refclk1_out              ;

aurora_64b66b_25G2 aurora_64b66b_25G2_inst2 (
    .rxp                        (rxp                            ), // input wire [0 : 3] rxp
    .rxn                        (rxn                            ), // input wire [0 : 3] rxn
    .reset_pb                   (reset_pb                       ), // input wire reset_pb
    .power_down                 ('d0                            ), // input wire power_down
    .pma_init                   (pma_init                       ), // input wire pma_init
    .loopback                   (loopback                       ), // input wire [2 : 0] loopback
    .txp                        (txp                            ), // output wire [0 : 3] txp
    .txn                        (txn                            ), // output wire [0 : 3] txn
    .hard_err                   (hard_err                       ), // output wire hard_err
    .soft_err                   (soft_err                       ), // output wire soft_err
    .channel_up                 (channel_up                     ), // output wire channel_up
    .lane_up                    (lane_up                        ), // output wire [0 : 3] lane_up
    .tx_out_clk                 (tx_out_clk                     ), // output wire tx_out_clk
    .gt_pll_lock                (gt_pll_lock                    ), // output wire gt_pll_lock
    .s_axi_tx_tdata             (s_axi_tx_tdata                 ), // input wire [0 : 255] s_axi_tx_tdata
    .s_axi_tx_tvalid            (s_axi_tx_tvalid                ), // input wire s_axi_tx_tvalid
    .s_axi_tx_tready            (s_axi_tx_tready                ), // output wire s_axi_tx_tready
    .m_axi_rx_tdata             (m_axi_rx_tdata                 ), // output wire [0 : 255] m_axi_rx_tdata
    .m_axi_rx_tvalid            (m_axi_rx_tvalid                ), // output wire m_axi_rx_tvalid
    .mmcm_not_locked_out        (mmcm_not_locked_out            ), // output wire mmcm_not_locked_out
    .gt0_drpaddr                ('d0                            ), // input wire [9 : 0] gt0_drpaddr
    .gt1_drpaddr                ('d0                            ), // input wire [9 : 0] gt1_drpaddr
    .gt2_drpaddr                ('d0                            ), // input wire [9 : 0] gt2_drpaddr
    .gt3_drpaddr                ('d0                            ), // input wire [9 : 0] gt3_drpaddr
    .gt0_drpdi                  ('d0                            ), // input wire [15 : 0] gt0_drpdi
    .gt1_drpdi                  ('d0                            ), // input wire [15 : 0] gt1_drpdi
    .gt2_drpdi                  ('d0                            ), // input wire [15 : 0] gt2_drpdi
    .gt3_drpdi                  ('d0                            ), // input wire [15 : 0] gt3_drpdi
    .gt0_drprdy                 (                               ), // output wire gt0_drprdy
    .gt1_drprdy                 (                               ), // output wire gt1_drprdy
    .gt2_drprdy                 (                               ), // output wire gt2_drprdy
    .gt3_drprdy                 (                               ), // output wire gt3_drprdy
    .gt0_drpwe                  ('d0                            ), // input wire gt0_drpwe
    .gt1_drpwe                  ('d0                            ), // input wire gt1_drpwe
    .gt2_drpwe                  ('d0                            ), // input wire gt2_drpwe
    .gt3_drpwe                  ('d0                            ), // input wire gt3_drpwe
    .gt0_drpen                  ('d0                            ), // input wire gt0_drpen
    .gt1_drpen                  ('d0                            ), // input wire gt1_drpen
    .gt2_drpen                  ('d0                            ), // input wire gt2_drpen
    .gt3_drpen                  ('d0                            ), // input wire gt3_drpen
    .gt0_drpdo                  (                               ), // output wire [15 : 0] gt0_drpdo
    .gt1_drpdo                  (                               ), // output wire [15 : 0] gt1_drpdo
    .gt2_drpdo                  (                               ), // output wire [15 : 0] gt2_drpdo
    .gt3_drpdo                  (                               ), // output wire [15 : 0] gt3_drpdo
    .init_clk                   (init_clk                       ), // input wire init_clk
    .link_reset_out             (link_reset_out                 ), // output wire link_reset_out
    .gt_refclk1_p               (gt_refclk1_p                   ), // input wire gt_refclk1_p
    .gt_refclk1_n               (gt_refclk1_n                   ), // input wire gt_refclk1_n
    .user_clk_out               (user_clk_out                   ), // output wire user_clk_out
    .sync_clk_out               (sync_clk_out                   ), // output wire sync_clk_out
    .gt_qpllclk_quad1_out       (                               ), // output wire gt_qpllclk_quad1_out
    .gt_qpllrefclk_quad1_out    (                               ), // output wire gt_qpllrefclk_quad1_out
    .gt_qpllrefclklost_quad1_out(                               ), // output wire gt_qpllrefclklost_quad1_out
    .gt_qplllock_quad1_out      (                               ), // output wire gt_qplllock_quad1_out
    .gt_rxcdrovrden_in          ('d0                            ), // input wire gt_rxcdrovrden_in
    .sys_reset_out              (sys_reset_out                  ), // output wire sys_reset_out
    .gt_reset_out               (gt_reset_out                   ), // output wire gt_reset_out
    .gt_refclk1_out             (gt_refclk1_out                 ), // output wire gt_refclk1_out
    .gt_powergood               (                               )  // output wire [3 : 0] gt_powergood
  );
endmodule
