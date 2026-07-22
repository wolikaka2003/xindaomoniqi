`timescale 1ns/1ps
module config_interface #(
    parameter CLK_DIV_NUM = 4'd8,
//    parameter BIN_NUM     = 32'd18931750, //属性，大小，注意不是占用空间，是大小
    parameter SERIAL_MODE = 1'b0  // 1: serial  0: selectmap
)
(
    rst                                 ,
    clk                                 ,
//PS                    
    cfg_str                             ,    // Configure Start Pluse
    cfg_len                             ,    // Configure Frame Number
    cfg_sry                             ,    // Configure Source Ready Signal Input         ~fifo_empty
    cfg_dry                             ,    // Configure Destination Ready Signal Output   fifo_rd_ena
    cfg_dat                             ,    // Configure Data Bus                          fifo_rd_dat
    cfg_end                             ,    // Configure End Pluse
//PL            
    cclk                                ,
    prog_b                              ,
    init_b                              ,
    cs_b                                ,
    rdwr_b                              ,
    din                                 ,
    data                                ,
    done                                ,
    
    cfg_sm                              
);

    // Global rst and clock signal
    input               rst             ;
    input               clk             ;
    // CFG ctrl and state reg
    input               cfg_str         ;
    input [31:0]        cfg_len         ;
    input               cfg_sry         ;
    output              cfg_dry         ;
    input [7:0]         cfg_dat         ;
    output              cfg_end         ;
    // Slave Serial Interface
    output              cclk            ;
    output              prog_b          ;
    input               init_b          ;
    output              cs_b            ;
    output              rdwr_b          ;
    output              din             ;
    output[ 7:0]        data            ;
    input               done            ;
    output[ 3:0]        cfg_sm          ;


    reg                 cs_b            ;
    reg                 din             ;
    wire  [ 7:0]        data            ;
    reg                 cfg_dry         ;
    wire                cfg_ena         ;
    reg                 cfg_str_d1      ;
    reg                 cfg_str_d2      ;
    reg   [ 3:0]        cfg_sm          ;
    reg   [15:0]        cfg_cnt         ;
    reg   [31:0]        num_cnt         ;
    reg   [15:0]        clk_div_cnt     ;
    reg                 clk_div         ;
    wire                clk_div_r       ;
    reg                 cclk_s          ;//serial
    reg                 cclk_m          ;//selectMap
    reg   [31:0]        bit_cnt = 'd0   ;

    assign cclk = SERIAL_MODE ? cclk_s : cclk_m;

    //// Configure Serial Clock divide generate
    //always@(posedge clk or posedge rst)
    //begin
    //    if(rst)
    //        clk_div_cnt <= 0;
    //    else if(clk_div_cnt == (CLK_DIV_NUM -1))
    //        clk_div_cnt <= 0;
    //    else
    //        clk_div_cnt <= clk_div_cnt + 1'b1;
    //end

    //always@(posedge clk or posedge rst)
    //begin
    //    if(rst)
    //        clk_div <= 0;
    //    else if(clk_div_cnt <= (CLK_DIV_NUM/2 -1))
    //        clk_div <= 1;
    //    else
    //        clk_div <= 0;
    //end

    //assign clk_div_r = (clk_div_cnt == 0);


    localparam   IDLE        = 4'h1;
    localparam   DET_CFG     = 4'h2;
    localparam   PROG_ENA    = 4'h3;
    localparam   PROG_WAIT   = 4'h4;
    localparam   DET_INIT_H  = 4'h5;
    localparam   CFG_START   = 4'h6;
    localparam   CFG_STA     = 4'h7;
    localparam   CFG_FIN     = 4'h8;
    localparam   WAIT_STA    = 4'h9;
    localparam   CFG_COMP    = 4'hA;
    localparam   CFG_ERR     = 4'hB;

    //Flip-Latch Configure Start Signal
    always@(posedge rst or posedge clk)
    begin
        if(rst)
        begin
            cfg_str_d1 <= 1'b0;
            cfg_str_d2 <= 1'b0;
        end
        else
        begin
            cfg_str_d1 <= cfg_str;
            cfg_str_d2 <= cfg_str_d1;
        end
    end

    // Configure cclk_m Signal Generate
    // when selectmap mode cclk_m can consecutive, because only when cs_b asserts it can valid 
    // whne serial mode csb is not usefull, son the cclk_m cannot consecutive between two byte
    //always@(posedge rst or posedge clk)
    //begin
    //    if(rst)
    //        cclk_m <= 0;
    //    else if(SERIAL_MODE == 1'b0)
    //        cclk_m <= ~clk_div;
    //    else if(cfg_ena == 1'b1)
    //        cclk_m <= ~clk_div;
    //    else
    //        cclk_m <= 0;
    //end

    // Configure cs_b Signal Generate, only used for selectmap mode
    //always@(posedge rst or posedge clk)
    //begin
    //    if(rst)
    //        cs_b <= 1'b1;
    //    else if(cfg_sm == CFG_STA)
    //        cs_b <= 1'b0;
    //    else
    //        cs_b <= 1'b1;
    //end
    // serial configure data out
    //always@(posedge rst or posedge clk)
    //begin
    //    if(rst)
    //        din <= 0;
    //    else if((cfg_ena == 1'b1) && (SERIAL_MODE == 1'b1))
    //    begin
    //        case(cfg_cnt[2:0])
    //            4'h0:din <= cfg_dat[ 7];
    //            4'h1:din <= cfg_dat[ 6];
    //            4'h2:din <= cfg_dat[ 5];
    //            4'h3:din <= cfg_dat[ 4];
    //            4'h4:din <= cfg_dat[ 3];
    //            4'h5:din <= cfg_dat[ 2];
    //            4'h6:din <= cfg_dat[ 1];
    //            4'h7:din <= cfg_dat[ 0];
    //        endcase
    //    end
    //    else
    //        din <= 0;
    //end

    always@(posedge rst or posedge clk)
    if(rst)
    begin
        din <= 0;
        cclk_s <= 0;
    end
    else
    begin
        if(clk_div_cnt <= (CLK_DIV_NUM/2 -1))
            cclk_s <= 0;
        else
            cclk_s <= 1;
        
        case(cfg_cnt[2:0])
            4'h0:din <= cfg_dat[ 7];
            4'h1:din <= cfg_dat[ 6];
            4'h2:din <= cfg_dat[ 5];
            4'h3:din <= cfg_dat[ 4];
            4'h4:din <= cfg_dat[ 3];
            4'h5:din <= cfg_dat[ 2];
            4'h6:din <= cfg_dat[ 1];
            4'h7:din <= cfg_dat[ 0];
            default : din <= 0;
        endcase
    end

    // parallel Configuretion Dat Ctrl(Select Map Mode)
    //always@(posedge rst or posedge clk)
    //begin
    //    if(rst)
    //        data <= 0;
    //    else if((cfg_ena == 1'b1) && (SERIAL_MODE == 1'b0))
    //        data <= {cfg_dat[0],cfg_dat[1],cfg_dat[2],cfg_dat[3],cfg_dat[4],cfg_dat[5],cfg_dat[6],cfg_dat[7]};
    //    else
    //        data <= data;
    //end

    //*******************************************************************************//
    //**************************************FF logic*********************************//
    //*******************************************************************************//
    reg    [31:0]   cfg_len_r           ;
    wire   [31:0]   BIN_NUM             ;
    reg             FFFF_flag = 'd0     ;
    
    always @(posedge clk) begin
        cfg_len_r <= cfg_len; 
    end
    
//    assign BIN_NUM = cfg_len_r/2;
    assign BIN_NUM = cfg_len_r;

    always @(posedge rst or posedge clk) begin
        if(rst) begin
            FFFF_flag <= 'd0 ;
        end
        else if(bit_cnt == BIN_NUM - 'd1) begin
            FFFF_flag <= 'd1 ; 
        end
        else begin
            FFFF_flag <= FFFF_flag ; 
        end
    end

    assign data = (FFFF_flag == 'd1)? 8'hFF : {cfg_dat[0],cfg_dat[1],cfg_dat[2],cfg_dat[3],cfg_dat[4],cfg_dat[5],cfg_dat[6],cfg_dat[7]};
//    assign data = (FFFF_flag == 'd1)? 16'hFFFF : {cfg_dat[0],cfg_dat[1],cfg_dat[2],cfg_dat[3],cfg_dat[4],cfg_dat[5],cfg_dat[6],cfg_dat[7],
//             cfg_dat[8],cfg_dat[9],cfg_dat[10],cfg_dat[11],cfg_dat[12],cfg_dat[13],cfg_dat[14],cfg_dat[15]};
    //*******************************************************************************//
    //**************************************FF logic*********************************//
    //*******************************************************************************//
             
// Configuretion MainState Machine
always@(posedge rst or posedge clk)
begin
    if(rst)
    begin
        cfg_sm      <=      IDLE  ;
        cfg_cnt     <=      'd0   ;
        num_cnt     <=      'd0   ;
        cfg_dry     <=      'd0   ;
        cclk_m      <=      'd0   ;
        clk_div_cnt <=      'd0   ;
        cs_b        <=      'd1   ;
    end
    else
    begin
        case(cfg_sm)
            IDLE:
            begin
                cfg_sm      <= DET_CFG  ;
                cfg_cnt     <= 8'h0     ;
                num_cnt     <= 0        ;
                cfg_dry     <= 0        ;
                cclk_m      <= 0        ;
                clk_div_cnt <= 0        ;  
                cs_b        <= 1        ;              
            end
            DET_CFG: // Detect Configure Start Pluse, from auto_cfg_ctrl  
            begin    // If cfg_str_d2 Remains High,FGPA May Be Configured All The Time
                num_cnt <= 0;
                if(cfg_str_d2 == 1'b1)
                    cfg_sm <= PROG_ENA;
                else
                    cfg_sm <= DET_CFG;
            end
            PROG_ENA: //Drive Prog_b Low, Initialize, Reconfigure FPGA
            begin
                num_cnt <= 0;
                if(cfg_cnt == 16'h200)
                begin
                    cfg_sm  <= DET_INIT_H;
                    cfg_cnt <= 0;
                end
                else
                begin
                    cfg_sm  <= PROG_ENA;
                    cfg_cnt <= cfg_cnt + 1'b1;
                end
            end
            DET_INIT_H: //Wait For Clearing Configuration-RAM Done( while init_b pullup)
            begin
                cfg_cnt <= 16'h0;
                num_cnt <= 0;
                if(init_b == 1'b1)
                begin
                    if(cfg_sry == 1'b1)
                    begin
                        //cfg_sm  <= CFG_START;
                        cfg_sm  <= CFG_STA;//Fifo is Fisrt Word Fall Through  don't need read first Dout
                        cs_b <= 0;
                    end
                    else
                    begin
                        cfg_sm <= cfg_sm;
                        cs_b <= 1;
                    end
                end
                else
                begin
                    cfg_sm  <= DET_INIT_H;
                    cs_b <= 1;
                end
            end
            CFG_START: //Detect Fifo State,Read Fifo
            begin
                cs_b <= 0;
                cfg_cnt <= 0;               
                if(done == 1'b1)
                begin
                    cfg_sm  <= CFG_COMP;
                    cfg_dry <= 0;
                end
                else
                if(cfg_sry == 1'b1) //source ready
                begin
                    cfg_sm <= CFG_STA;
                    cfg_dry <= 1;             
                end
                else
                begin
                    cfg_sm <= cfg_sm;
                    cfg_dry <= 0;                
                end
            end
            CFG_STA: //Detect Congiguration End State
            begin
                cs_b <= 0;
                if(done == 1'b1)
                    begin
                        cfg_sm  <= CFG_COMP;
                        cfg_dry <= 0;
                    end
                else

                if(SERIAL_MODE == 1'b0)//0 : selectMap
                    begin
                        if(clk_div_cnt <= (CLK_DIV_NUM/2 -1))begin
                            cclk_m <= 0; 
                        end  
                        else if (bit_cnt < (BIN_NUM - 'd1)) begin
                            cclk_m <= cfg_sry;
                        end
                        else begin
                            cclk_m <= 'd1; 
                        end
                                 
                        if(clk_div_cnt == CLK_DIV_NUM-1)
                        begin
                            clk_div_cnt <= 0;                    
                            if(cfg_sry == 1'b1)
                            begin
                                cfg_dry <= 'd1;
                                bit_cnt <=  bit_cnt + 'd1  ;
                                cfg_sm <= cfg_sm;
                            end
                            else
                             begin
                                cfg_dry <= 0;
                                cfg_sm <= cfg_sm;
                            end                       
                        end

                        else if((cfg_sry == 1'b0) && (bit_cnt < (BIN_NUM - 'd1))) begin
                                cfg_sm <= cfg_sm;
                                clk_div_cnt <= 'd0;
                                cfg_dry <= 0;
                            end                    
                            else begin
                                clk_div_cnt <= clk_div_cnt + 1;
                                cfg_dry <= 0;
                                cfg_sm <= cfg_sm;
                            end                   
                    end

                else    // serial, 8bit serial transmit        
                    begin
                        cfg_dry <= 0;
                        if(cfg_sry == 1'b0)
                        begin
                            clk_div_cnt <= 0;    
                            cfg_sm <= DET_INIT_H;  
                            cfg_cnt <= 0;
                        end
                        else
                        if(clk_div_cnt == CLK_DIV_NUM-1)
                        begin
                            clk_div_cnt <= 0;    
                            if(cfg_cnt == 16'd15)
                            begin
                                cfg_cnt <= 0;
                                cfg_sm <= CFG_START;                     
                            end
                            else
                            begin
                                cfg_cnt <= cfg_cnt + 1;
                                cfg_sm <= cfg_sm;
                            end                        
                        end
                        else   
                        if(cfg_dry == 1'b1)
                        begin
                            cfg_cnt     <= cfg_cnt  ;
                            cfg_sm      <= cfg_sm   ;
                            clk_div_cnt <= 0        ;                 
                        end
                        else               
                        begin
                            cfg_cnt     <= cfg_cnt          ;
                            cfg_sm      <= cfg_sm           ;
                            clk_div_cnt <= clk_div_cnt + 1  ;
                        end  
                    end            
            end
            CFG_FIN: //Wait for configure done (while done pull up)
            begin
                num_cnt <= 0;
                if(cfg_cnt == 16'hFFFF)
                begin
                    cfg_sm  <= CFG_ERR;  // 
                    cfg_cnt <= 0;
                end
                else if(done == 1'b1)
                begin
                    cfg_sm  <= CFG_COMP;
                    cfg_cnt <= 0;
                end
                else
                begin
                    cfg_sm <= CFG_FIN;
                    cfg_cnt <= cfg_cnt + 1'b1;
                end
            end
            CFG_COMP: //Cfg End,
            begin
                cs_b <= 1;
                bit_cnt <=  bit_cnt + 'd1  ;
                if(clk_div_cnt <= (CLK_DIV_NUM/2 -1))
                    cclk_m <= 0;
                else
                    cclk_m <= 1;     
                               
                if(clk_div_cnt == CLK_DIV_NUM-1)
                begin
                    cfg_sm <= cfg_sm;
                    clk_div_cnt <= 0;
                end
                else
                begin
                    cfg_sm <= cfg_sm;
                    clk_div_cnt <= clk_div_cnt + 1;
                end 
            end
            CFG_ERR: //Cfg Err State 
            begin
                cfg_sm  <= IDLE;
                cfg_cnt <= 0;
                num_cnt <= 0;
            end
            default:
            begin
                cfg_sm  <= CFG_STA;
                cfg_cnt <= 8'h0;
                num_cnt <= 0;
            end
        endcase
    end
end

assign rdwr_b  = 1'b0;
assign cfg_ena =  (cfg_sm == CFG_STA) | (cfg_sm == CFG_FIN);
assign prog_b  = ~(cfg_sm == PROG_ENA);

assign cfg_end = (cfg_sm == CFG_COMP) | (cfg_sm == CFG_FIN); //Configure End Pluse Generate


//always@(posedge rst or posedge clk)
//begin
//    if(rst)
//        cfg_dry <= 1'b0;
//    else if((cfg_sm == CFG_START) & (cfg_sry == 1'b1) & (clk_div_r == 1'b1))
//        cfg_dry <= 1'b1;
//    else
//        cfg_dry <= 1'b0;
//end
//ila_0 ila_0_inst (
//	.clk        (clk       ),          // input wire clk
//	.probe0     (cclk      ),          // input wire [0:0]  probe0  
//	.probe1     (prog_b    ),          // input wire [0:0]  probe1 
//	.probe2     (init_b    ),          // input wire [0:0]  probe2 
//	.probe3     (cs_b      ),          // input wire [0:0]  probe3 
//	.probe4     (rdwr_b    ),          // input wire [0:0]  probe4 
//	.probe5     (din       ),          // input wire [0:0]  probe5 
//	.probe6     (data      ),          // input wire [15:0]  probe6 
//	.probe7     (done      ),          // input wire [0:0]  probe7
//	.probe8     (cfg_sm    ),           // input wire [0:0]  probe7
//	.probe9     (bit_cnt   ),           // input wire [0:0]  probe7
//	.probe10    (FFFF_flag )           // input wire [0:0]  probe7
//);

//ila_vu9p_cfg ila_vu9p_cfg_inst (
//	.clk    (clk    ), // input wire clk
//	.probe0 (cfg_str ), // input wire [0:0]  probe0  
//	.probe1 (cfg_len ), // input wire [31:0]  probe1 
//	.probe2 (cfg_sry ), // input wire [0:0]  probe2 
//	.probe3 (cfg_dry ), // input wire [0:0]  probe3 
//	.probe4 (cfg_dat ), // input wire [15:0]  probe4 
//	.probe5 (cfg_end ) // input wire [0:0]  probe5
//);

endmodule
