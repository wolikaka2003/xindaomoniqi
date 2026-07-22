`timescale 1ns / 1ps

module config_bus_buf#(
    parameter CLK_DIV_NUM = 4'd2,
//    parameter BIN_NUM     = 32'd18931750, //属性，大小，注意不是占用空间，是大小
    parameter SERIAL_MODE = 1'b0  // 1: serial  0: selectmap
)
(
    rst                         ,
    clk                         ,

    host_cfg_ena                ,      // 1: Host Configure Ena,0:Host Configure Disable
    host_cfg_rst                ,      // Host Configure Soft Reset
    host_cfg_sel                ,      // Host Configure FPGA Select
    host_cfg_str                ,      // Host Configure Start Pluse
    host_cfg_len                ,      // Host Configure FPGA Configure Data Byte Number
    host_cfg_sta                ,      // Configure StateMachine State
    host_cfg_dat                ,      // Host Configure FPGA Dat
    host_cfg_dat_v              ,      // Host Configure FPGA Dat_v

    cfg_cclk                    ,      // Configure Interface cclk
    cfg_progb_n                 ,      // Configure Interface progb_n
    cfg_init_n                  ,      // Configure Interface init_n
    cfg_csb_n                   ,      // Configure Interface csb_n
    cfg_rwb_n                   ,      // Configure Interface rwb_n
    cfg_din                     ,      // Configure Interface din (serial)
    cfg_data                    ,      // Configure Interface data(parallel)
    cfg_done                           // Configure Interface done
);
    
// Global reset and clock signal
input                   rst                 ;
input                   clk                 ;

input                   host_cfg_ena        ;
input                   host_cfg_rst        ;
input                   host_cfg_sel        ;
input                   host_cfg_str        ;
input                   host_cfg_dat_v      ;
input [31:0]            host_cfg_dat        ;
input [31:0]            host_cfg_len        ;
output[31:0]            host_cfg_sta        ;

// Config Interface
output                  cfg_cclk            ;
output                  cfg_progb_n         ;
input                   cfg_init_n          ;
output                  cfg_csb_n           ;
output                  cfg_rwb_n           ;
output                  cfg_din             ;
output[7:0]             cfg_data            ;
input                   cfg_done            ;


wire                    fifo_wrena          ;
wire  [31:0]            fifo_wrdat          ;
wire                    fifo_rdena          ;
wire  [7:0]             fifo_rddat          ;
wire                    fifo_empty          ;
wire                    prog_full           ;
(* keep = "true" *)
wire  [ 3:0]            cfg_sm              ;

wire                    cfg_end             ;
wire                    cfg_dry             ;
(* keep = "true" *)
wire                    cfg_rst             ; 
wire                    cfg_ena             ;
wire                    cfg_sel             ; 
(* keep = "true" *)
wire                    cfg_str             ; 
wire  [31:0]            cfg_len             ; 
wire  [31:0]            cfg_sta             ;

wire                    cclk                ;
wire                    prog_b              ;
wire                    cs_b                ;
wire                    rdwr_b              ;
wire                    din                 ;
wire  [15:0]            data                ;
wire                    init_b              ;
wire                    done                ;

(* DONT_TOUCH = "yes" *)    assign cfg_dry = ~prog_full; //FIFO Write Port Write Ready Signal
//assign cfg_sta = {21'b0,cfg_sm,auto_cfg_sm,1'b0,cfg_done,cfg_dry};

(* DONT_TOUCH = "yes" *)    assign cfg_sta = {21'b0,cfg_sm,4'b0000,1'b0,cfg_done,cfg_dry};

(* DONT_TOUCH = "yes" *)    assign host_cfg_sta = cfg_sta;

//cfg_fifo_8w8rx2048 u_cfg_fifo_8w8rx2048(
//    .rst                ( rst | cfg_rst         ),  
//    .clk                ( clk                   ),  
//    .wr_en              ( fifo_wrena            ),  
//    .din                ( fifo_wrdat            ),  
                                                      
//    .rd_en              ( fifo_rdena            ),  
//    .dout               ( fifo_rddat            ),  
//    .prog_full_thresh   ( 16'd65504            ),  
//    .prog_full          ( prog_full             ),  
//    .full               (                       ),
//    .valid              (                       ),    
//    .empty              ( fifo_empty            )   
//); 
    
//afifo_32w8rx512 u_afifo_32w8r512(
//    .rst                ( rst | cfg_rst         ),
//    .wr_clk             ( clk                   ),
//    .wr_en              ( fifo_wrena            ),
//    .din                ( fifo_wrdat            ),

//    .rd_clk             ( clk                   ),
//    .rd_en              ( fifo_rdena            ),
//    .dout               ( fifo_rddat            ),
//    .prog_full_thresh   ( 9'd256                ),
//    .prog_full          ( prog_full             ),
//    .full               (                       ),
//    .empty              ( fifo_empty            )
//);                                             
afifo_32w16r512d afifo_32w16r512d_inst (          //change to 32w8r
  .rst                  (rst | cfg_rst          ), 
  .wr_clk               (clk                    ), 
  .wr_en                (fifo_wrena             ), 
  .din                  (fifo_wrdat             ), 
  .rd_clk               (clk                    ), 
  .rd_en                (fifo_rdena             ), 
  .dout                 (fifo_rddat             ), 
  .full                 (                       ), 
  .empty                (fifo_empty             ),
  .prog_full_thresh     ( 10'd256               ),
  .prog_full            (prog_full              )
);
//////////////////////////////////////////////////
// FPGA Master Serial Configure Ctrl Module     //
//////////////////////////////////////////////////
config_interface #(
    .CLK_DIV_NUM        ( CLK_DIV_NUM           ),
    .SERIAL_MODE        ( SERIAL_MODE           )
)
u_config_interface(
    .rst                ( rst | cfg_rst         ),
    .clk                ( clk                   ),
    .cfg_str            ( cfg_str               ), //Configure Start Pluse
    .cfg_len            ( cfg_len               ), //Configure Frame Number    //useless
    .cfg_sry            ( ~fifo_empty           ), //Configure Source Ready Signal Input
    .cfg_dry            ( fifo_rdena            ), //Configure Destination Ready Signal Output
    .cfg_dat            ( fifo_rddat            ), //Configure Data Bus
    .cfg_end            ( cfg_end               ), //Configure End Pluse
    // configure Interface
    .cclk               ( cclk                  ),
    .prog_b             ( prog_b                ),//prog_b                ),
    .init_b             ( init_b                ),
    .cs_b               ( cs_b                  ),
    .rdwr_b             ( rdwr_b                ),
    .din                ( din                   ),
    .data               ( data                  ),
    .done               ( done                  ),
    // Configure State Machine
    .cfg_sm             ( cfg_sm                )
);

(* DONT_TOUCH = "yes" *)    assign fifo_wrena = host_cfg_dat_v;
//assign fifo_wrdat = host_cfg_dat;
(* DONT_TOUCH = "yes" *)    assign fifo_wrdat = {host_cfg_dat[7:0],host_cfg_dat[15:8],host_cfg_dat[23:16],host_cfg_dat[31:24]};// FIFO Write Data

(* DONT_TOUCH = "yes" *)    assign cfg_rst    = host_cfg_rst;
(* DONT_TOUCH = "yes" *)    assign cfg_sel    = host_cfg_sel;
(* DONT_TOUCH = "yes" *)    assign cfg_str    = host_cfg_str;
(* DONT_TOUCH = "yes" *)    assign cfg_len    = host_cfg_len;
(* DONT_TOUCH = "yes" *)    assign cfg_ena    = host_cfg_ena;

(* DONT_TOUCH = "yes" *)    assign cfg_cclk    = cfg_ena ? cclk : 0;
(* DONT_TOUCH = "yes" *)    assign cfg_progb_n = prog_b;
(* DONT_TOUCH = "yes" *)    assign cfg_csb_n   = cs_b;
(* DONT_TOUCH = "yes" *)    assign cfg_rwb_n   = rdwr_b;
(* DONT_TOUCH = "yes" *)    assign cfg_din     = din;
(* DONT_TOUCH = "yes" *)    assign cfg_data    = data;
(* DONT_TOUCH = "yes" *)    assign init_b      = cfg_init_n;
(* DONT_TOUCH = "yes" *)    assign done        = cfg_done;

//ila_0 ila_0_inst (
//	.clk(clk), // input wire clk
//	.probe0(cfg_cclk   ), // input wire [0:0]  probe0  
//	.probe1(cfg_progb_n), // input wire [0:0]  probe1 
//	.probe2(cfg_init_n ), // input wire [0:0]  probe2 
//	.probe3(cfg_csb_n  ), // input wire [0:0]  probe3 
//	.probe4(cfg_rwb_n  ), // input wire [0:0]  probe4 
//	.probe5(cfg_din    ), // input wire [0:0]  probe5 
//	.probe6(cfg_data   ), // input wire [15:0]  probe6 
//	.probe7(cfg_done   ), // input wire [0:0]  probe7
//	.probe8(cfg_sm   ) // input wire [0:0]  probe7
//);
endmodule
