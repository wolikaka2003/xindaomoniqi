`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/01/16 09:42:21
// Design Name: 
// Module Name: Code_doppler_top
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


module Code_doppler_top(
        input               clk,
        input               rst,
        
        input       [19:0]  code_delay,   
        input       [31:0]  code_simtime, 
        input       [0 :0]  code_en,      
        input       [0 :0]  code_polar,   
            
        input       [15:0]  din_i0,
        input       [15:0]  din_i1,
        
        input       [15:0]  din_q0,
        input       [15:0]  din_q1,


        output      reg     [15:0]  Code_dout_i0,
        output      reg     [15:0]  Code_dout_i1,
    
        output      reg     [15:0]  Code_dout_q0,
        output      reg     [15:0]  Code_dout_q1
 
    );
    

//wire    [31:0]  u_d0;
//wire    [31:0]  u_d1;
//wire    [31:0]  u_d2;
//wire    [31:0]  u_d3; 
//wire    [31:0]  Code_i_d0;
//wire    [31:0]  Code_i_d1;
//wire    [31:0]  Code_i_d2;
//wire    [31:0]  Code_i_d3;


//wire    [31 : 0]    u;
//wire    [19 : 0]    code_delay;
//wire    [31 : 0]    code_simtime;
//wire    [0  : 0]    code_en;
//wire    [0  : 0]    code_polar;

//vio_code u_vio_code (
//  .clk(clk),                // input wire clk
//  .probe_out0(u),  // output wire [31 : 0] probe_out0
//  .probe_out1(code_delay),  // output wire [19 : 0] probe_out1
//  .probe_out2(code_simtime),  // output wire [31 : 0] probe_out2
//  .probe_out3(code_en),  // output wire [0 : 0] probe_out3
//  .probe_out4(code_polar)   // output wire [0 : 0] probe_out4
  
//);

//reg     [12 : 0]addr;

//reg     [15:0]  Code_din_i;
//reg     [15:0]  Code_din_q;

//wire    [15:0]  din_i1;
//wire    [15:0]  din_q1;

//always@(posedge clk )begin
//    if(rst)begin
//        addr  <=  'd0;
//    end
//    else if(code_en)begin
//        addr  <=  addr + 1'd1;
//    end
//    else begin
//        addr  <=  0;
//    end
//end

//rom_cd_din_i u_rom_cd_din_i (
//  .clka(clk),    // input wire clka
//  .ena(code_en),      // input wire ena
//  .addra(addr),  // input wire [12 : 0] addra
//  .douta(din_i1)  // output wire [15 : 0] douta
//);
    
//rom_cd_din_q u_rom_cd_din_q (
//  .clka(clk),    // input wire clka
//  .ena(code_en),      // input wire ena
//  .addra(addr),  // input wire [12 : 0] addra
//  .douta(din_q1)  // output wire [15 : 0] douta
//);    


reg     code_en_d1;
wire    code_start;
reg     code_keep;

localparam      INIT = 3'b001;
localparam      DETER  = 3'b010;
localparam      POSI  = 3'b100;
localparam      PEND  = 3'b101;
localparam      NEGA  = 3'b110;
localparam      NEND  = 3'b111;

reg     [2:0]       wr_state;
reg     [31:0]      cnt_sum;
reg     [19:0]      cnt_delay;
reg     [15:0]      cnt_wr;
reg                 wr_en;
reg                 rd_en;
wire                empty;

always@(posedge clk)begin
    if(rst)begin
        code_en_d1  <=  'd0;
    end
    else begin
        code_en_d1  <=  code_en;
    end
end

assign code_start = code_en & (!code_en_d1);

always@(posedge clk)begin
    if(rst)begin
        wr_state            <=  INIT;
        cnt_sum             <=  'b0;
        cnt_delay           <=  'b0;
        cnt_wr              <=  'b0;
        rd_en               <=  'b0;
        wr_en               <=  'b0;     
        code_keep           <=  'b0;  
    end
    else begin
        case(wr_state) 
            INIT:begin
                cnt_sum             <=  'b0;
                cnt_delay           <=  'b0;
                cnt_wr              <=  'b0;
                rd_en               <=  'b0;
                wr_en               <=  'b0; 
                code_keep           <=  'b0;    
                if(code_start)
                begin  
                    wr_state        <=  DETER;        
                end
                else begin
                    wr_state        <=  INIT; 
                end  
            end
            
            DETER:begin
                cnt_sum             <=  'b0;
                cnt_delay           <=  'b0;
                cnt_wr              <=  'b0;
                rd_en               <=  'b0;
                wr_en               <=  'b0;
                code_keep           <=  1'b1;               
                if(code_polar == 1)
                begin
                    wr_state            <= NEGA;  
                end
                else begin
                    wr_state            <= POSI;  
                end
            end
            
            POSI:begin
                cnt_wr      <=  'b0;
                cnt_sum     <=  cnt_sum + 1;
                wr_en       <=  1'b1;
                code_keep   <=  1'b1; 
                if(cnt_sum < code_simtime)
                begin
                    wr_state            <= POSI;  
                end
                else begin
                    wr_state            <= PEND;  
                end                
                if(cnt_delay < code_delay - 1'b1)
                begin
                    rd_en       <=  !empty;
                    cnt_delay   <=  cnt_delay + 1'b1;
                end
                else begin
                    cnt_delay   <=  0;
                    rd_en       <=  0;                
                end
            end
            
            PEND:begin
                cnt_sum     <=  0;
                cnt_delay   <=  0;
                cnt_wr      <=  'b0;
                rd_en       <=  !empty; 
                code_keep   <=  1'b0;                
                if(empty == 1'b1)
                begin
                    wr_state    <=  INIT;  
                end
                else begin
                    wr_state    <=  PEND;  
                end
                wr_en       <=  0; 
            end
            
            NEGA:begin
                code_keep   <=  1'b1; 
                if(cnt_wr   <=  16'd1000)
                begin
                    cnt_wr  <=  cnt_wr + 1;
                    wr_en   <=  1'b1;
                    rd_en   <=  0;
                end
                else begin
                    cnt_wr  <= 16'd1025 ;
                    rd_en   <=  !empty;
                    if(cnt_delay < code_delay - 1'b1)
                    begin
                        wr_en       <=  1'b1;
                        cnt_delay   <=  cnt_delay + 1'b1;
                    end
                    else begin
                        cnt_delay   <=  0;
                        wr_en       <=  0;                
                    end
                end
                if(cnt_sum < code_simtime)
                begin
                    wr_state    <=  NEGA;  
                    cnt_sum     <=  cnt_sum + 1;
                end
                else begin
                    wr_state    <=  NEND;  
                    cnt_sum     <=  0;
                end     
                           
            end
            
            NEND:begin
                code_keep   <=  1'b0; 
                cnt_sum     <=  0;
                cnt_delay   <=  0;
                cnt_wr      <=  0;
                rd_en       <=  !empty;                
                if(empty == 1'b1)
                begin
                    wr_state    <=  INIT;  
                end
                else begin
                    wr_state    <=  NEND;  
                end
                wr_en       <=  0; 
            end
        endcase
    end
end

reg     [31 : 0] din_i;
reg     [31 : 0] din_q;
wire    [63 : 0] dout;

always@(posedge clk)begin
    if(rst)begin
        din_i  <=  'd0;
        din_q  <=  'd0;
    end
    else begin
        din_i <=  {din_i0,din_i1};
        din_q <=  {din_q0,din_q1};
    end
end

always@(posedge clk)begin
    if(rst)begin
        Code_dout_i0  <=  'd0;
        Code_dout_q0  <=  'd0;
        Code_dout_i1  <=  'd0;
        Code_dout_q1  <=  'd0;

    end
    else begin
    if(code_keep == 1'b1)begin
        if( rd_en   ==  1'b1)    
        begin       
            Code_dout_i0  <=  dout[63 : 48];
            Code_dout_i1  <=  dout[47 : 32];
            Code_dout_q0  <=  dout[31 : 16];
            Code_dout_q1  <=  dout[15 : 0 ];

        end
        else begin
            Code_dout_i0  <=  Code_dout_i0;
            Code_dout_q0  <=  Code_dout_q0;
            Code_dout_i1  <=  Code_dout_i1;
            Code_dout_q1  <=  Code_dout_q1;
        end
    end
    else begin
            Code_dout_i0  <=  din_i0 ;
            Code_dout_q0  <=  din_q0 ;
            Code_dout_i1  <=  din_i1 ;
            Code_dout_q1  <=  din_q1 ;
    end
    
    end
end



fifo_code_doppler_2 u_fifo_code_doppler (
  .clk(clk),      // input wire clk
  .din({din_i,din_q}),      // input wire [63 : 0] din
  .wr_en(wr_en),  // input wire wr_en
  .rd_en(rd_en),  // input wire rd_en
  .dout(dout),    // output wire [63 : 0] dout
  .full(),    // output wire full
  .empty(empty),  // output wire empty
  .rst(rst)
);

//Code_doppler_8 u_Code_doppler_8 (
//  .rst          (rst            ),        // input wire [0 : 0] rst
//  .clk          (clk            ),        // input wire clk

//  .u            (u_reg           ),            // input wire [31 : 0] u
  
//  .i            (Code_din_i         ),            // input wire [15 : 0] i
//  .q            (Code_din_q         ),            // input wire [15 : 0] q

//  .dout_i       (Code_dout_i         ),  // output wire [15 : 0] dout_i
//  .dout_q       (Code_dout_q         ),  // output wire [15 : 0] dout_q
//  .din_d0       (Code_i_d0      ),  // output wire [31 : 0] din_d0
//  .u_d0         (u_d0           ),      // output wire [63 : 0] u_d0
//  .din_d1       (Code_i_d1      ),  // output wire [31 : 0] din_d1
//  .u_d1         (u_d1           ),      // output wire [31 : 0] u_d1
//  .din_d2       (Code_i_d2      ),  // output wire [31 : 0] din_d2
//  .u_d2         (u_d2           ),      // output wire [31 : 0] u_d2
//  .din_d3       (Code_i_d3      ),  // output wire [31 : 0] din_d3
//  .u_d3         (u_d3           )      // output wire [31 : 0] u_d3
//);

       

ila_encode_doppler u_ila_encode_doppler (
	.clk(clk), // input wire clk

	.probe0 (wr_state          ), // input wire [2:0]  probe0  
	.probe1 (cnt_sum           ), // input wire [31:0]  probe1 
	.probe2 (cnt_delay         ), // input wire [19:0]  probe2 
	.probe3 (cnt_wr            ), // input wire [15:0]  probe3 
	.probe4 (wr_en             ), // input wire [0:0]  probe4 
	.probe5 (rd_en             ), // input wire [0:0]  probe5 
	.probe6 (empty             ), // input wire [0:0]  probe6 
	.probe7 (din_i0            ), // input wire [15:0]  probe7 
	.probe8 (Code_dout_i0      ), // input wire [15:0]  probe8 
	.probe9 (code_start        ) // input wire [0:0]  probe9 

);



//ila_code_doppler u_ila_code_doppler (
//	.clk(clk), // input wire clk


//	.probe0 (u_reg), // input wire [31:0]  probe0  
//	.probe1 (Code_din_i), // input wire [15:0]  probe1 
//	.probe2 (Code_din_q), // input wire [15:0]  probe2 
//	.probe3 (Code_dout_i    ), // input wire [15:0]  probe3 
//	.probe4 (Code_dout_q    ), // input wire [15:0]  probe4 
//	.probe5 (Code_i_d0 ), // input wire [31:0]  probe5 
//	.probe6 (u_d0      ), // input wire [31:0]  probe6 
//	.probe7 (Code_i_d1 ), // input wire [31:0]  probe7 
//	.probe8 (u_d1      ), // input wire [31:0]  probe8 
//	.probe9 (Code_i_d2 ), // input wire [31:0]  probe9 
//	.probe10(u_d2      ), // input wire [31:0]  probe10 
//	.probe11(Code_i_d3 ), // input wire [31:0]  probe11 
//	.probe12(u_d3      ) // input wire [31:0]  probe12
//);
    
    
    
endmodule
