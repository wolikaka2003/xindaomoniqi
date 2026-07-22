`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/11 15:03:09
// Design Name: 
// Module Name: hour_delay_channel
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


module hour_delay_channel(
    input   wire            userclk         ,
    input   wire            userrst         ,
    //信号输入端口
    input   wire   [15:0]   din_i1          ,
    input   wire   [15:0]   din_q1          ,
    input   wire   [15:0]   din_i2          ,
    input   wire   [15:0]   din_q2          ,
    //参数输入口
    input   wire [31:0] fade_freq_1         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_2         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_3         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_4         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_5         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_6         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_7         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_8         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_9         ,//信道谱的频率参数
    input   wire [31:0] fade_freq_10        ,//信道谱的频率参数
    input   wire [2 :0] sel_fade            ,//选择是否衰落
    input   wire        sel_fade_etc        ,//选择衰落类型
    input   wire        sel_fade_guss       ,//选择谱类型
    input   wire [15:0] los_k_param         ,//k因子配置  
    input   wire [13:0] delay_param         ,//小时延的延迟参数
    input   wire [11:0] amp_path            ,//过完高斯和Jake后的信号幅度值调整参数
    //信号输出口
    output  wire    [15:0]   dout_i1         ,
    output  wire    [15:0]   dout_q1         ,
    output  wire    [15:0]   dout_i2         ,
    output  wire    [15:0]   dout_q2
);
//小时延部分
parameter       RAM_DEEPTH = 4096           ;
wire    [63:0]  ram_in              ;
wire    [63:0]  ram_out             ;
reg     [11 :0]  addr_wr             ;
reg     [11 :0]  addr_rd             ;
reg     [13:0]  addrb_t             ;
wire    [15:0]  delay_i1            ;
wire    [15:0]  delay_q1            ;
wire    [15:0]  delay_i2            ;
wire    [15:0]  delay_q2            ;
//信道衰落部分
wire    [15:0]  jake_data_i1         ;
wire    [15:0]  jake_data_q1         ;
wire    [15:0]  jake_data_i2         ;
wire    [15:0]  jake_data_q2         ;
wire    [31:0]  cumtSign_din_1       ;
wire    [31:0]  cumtFade_din_1       ;
wire    [31:0]  cumtSign_din_2       ;
wire    [31:0]  cumtFade_din_2       ;
wire    [79:0]  cmut_dout_1          ;
wire    [79:0]  cmut_dout_2          ;

reg    [15:0]  fade_sign_i1         ;
reg    [15:0]  fade_sign_q1         ;
reg    [15:0]  fade_sign_i2         ;
reg    [15:0]  fade_sign_q2         ;

reg		       sel_fade_en			;//多径这个为0别动
reg            sel_channel          ;
reg            sel_sim_data         ;

//ila_cumt_fuhaowei ila_cumt_fuhaowei (
//	.clk(userclk), // input wire clk


//	.probe0(cmut_dout_1), // input wire [79:0]  probe0  
//	.probe1(cmut_dout_2) // input wire [79:0]  probe1
//);

//***********************************************
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        sel_fade_en <= 0;
    end
    else if(sel_fade == 0) begin//0:不衰落
        sel_fade_en <= 0;
    end
    else begin
        sel_fade_en <= 1;
    end
end
always @ (posedge userclk,posedge userrst) begin//选择谱类型
    if(userrst == 1'b1) begin
        sel_channel <= 0;
    end
    else if(sel_fade_guss == 0) begin//
        sel_channel <= 0;
    end
    else if(sel_fade_guss == 1) begin//
        sel_channel <= 1;
    end
    else begin
        sel_channel <= sel_channel;
    end
end
always @ (posedge userclk,posedge userrst) begin//选择衰落类型
    if(userrst == 1'b1) begin
        sel_sim_data <= 0;
    end
    else if(sel_fade == 1) begin//
        sel_sim_data <= 1;
    end
    else if(sel_fade == 2) begin//
        sel_sim_data <= 0;
    end
    else if(sel_fade == 4) begin
        sel_sim_data <= 0;
    end
    else begin
        sel_sim_data <= sel_sim_data;
    end
end
//*************************************************
//小时延部分
assign ram_in   = {din_i1,din_i2,din_q1,din_q2};
assign delay_i1 = ram_out[63:48];
assign delay_i2 = ram_out[47:32];
assign delay_q1 = ram_out[31:16];
assign delay_q2 = ram_out[15:0 ];

always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        addr_wr <= 0;
    end
    else if(addr_wr == RAM_DEEPTH - 1'b1) begin
        addr_wr <= 0;
    end
    else begin
        addr_wr <= addr_wr + 1'b1;
    end
end
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        addrb_t <= 0;
    end
    else begin
        addrb_t <= {2'b0,addr_wr} - delay_param;//这个是为了保证减法的时候不会变成负数的补码
    end
end
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        addr_rd <= 0;
    end
    else begin
        case(addrb_t[13])
            1'b1: begin
               addr_rd <=  addrb_t + RAM_DEEPTH;
            end
            1'b0 : begin
                addr_rd <= addrb_t;
            end
        endcase
    end
end
//depth 4096,300M的clk，1个delay对应3ns
// hour_delay_ram hour_delay_ram_inst (
//   .clka     (userclk    ),// input wire clka
//   .ena      (~userrst   ),// input wire ena
//   .wea      (1'b1       ),// input wire [0 : 0] wea
//   .addra    (addr_wr    ),// input wire [9 : 0] addra
//   .dina     (ram_in     ),// input wire [31 : 0] dina
//   .clkb     (userclk    ),// input wire clkb
//   .enb      (~userrst   ),// input wire enb
//   .addrb    (addr_rd    ),// input wire [9 : 0] addrb
//   .doutb    (ram_out    ) // output wire [31 : 0] doutb
// );

design_uram_wrapper u_design_uram_wrapper(
.BRAM_PORTA_0_addr   (addr_wr),
.BRAM_PORTA_0_clk    (userclk), 
.BRAM_PORTA_0_din    (ram_in), 
.BRAM_PORTA_0_en     (~userrst),  
.BRAM_PORTA_0_we     (1'b1),  
.bp2_addr            (addr_rd),         
.bp2_clk             (userclk),          
.bp2_dout            (ram_out),         
.bp2_en              (~userrst)   
 );          




 
//   input [11:0]BRAM_PORTA_0_addr;
//   input BRAM_PORTA_0_clk;
//   input [63:0]BRAM_PORTA_0_din;
//   input BRAM_PORTA_0_en;
//   input [0:0]BRAM_PORTA_0_we;
//   input [11:0]bp2_addr;
//   input bp2_clk;
//   output [63:0]bp2_dout;
//   input bp2_en;


//*************************************************
//小尺度衰落统计模型，高斯和jake谱
/*
rayleign_rician_declined jale_gussie_declined(
    .userclk             (userclk        ),
    .userrst             (userrst        ),
    
    .los_k_param         (los_k_param    ),
    .sel_channel         (sel_channel    ),
    .sel_sim_data        (sel_sim_data   ),
    
    .fade_freq_1         (fade_freq_1    ),
    .fade_freq_2         (fade_freq_2    ),
    .fade_freq_3         (fade_freq_3    ),
    .fade_freq_4         (fade_freq_4    ),
    .fade_freq_5         (fade_freq_5    ),
    .fade_freq_6         (fade_freq_6    ),
    .fade_freq_7         (fade_freq_7    ),
    .fade_freq_8         (fade_freq_8    ),
    .fade_freq_9         (fade_freq_9    ),
    .fade_freq_10        (fade_freq_10   ),
    .jake_dout_i1         (jake_data_i1  ),
    .jake_dout_q1         (jake_data_q1  ),         
    .jake_dout_i2         (jake_data_i2  ),
    .jake_dout_q2         (jake_data_q2  )
);
*/
//调制信号和系统信号相乘
assign cumtSign_din_1 = {delay_q1,delay_i1};
assign cumtSign_din_2 = {delay_q2,delay_i2};
assign cumtFade_din_1 = {jake_data_q1,jake_data_i1};
assign cumtFade_din_2 = {jake_data_q2,jake_data_i2};
/*
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin
		fade_sign_i1   <= 0  ;
		fade_sign_q1   <= 0  ;
		fade_sign_i2   <= 0  ;
		fade_sign_q2   <= 0  ;
	end
	else if(sel_fade_en == 1'b0) begin
		fade_sign_i1   <= delay_i1  ;
		fade_sign_q1   <= delay_q1  ;
		fade_sign_i2   <= delay_i2  ;
		fade_sign_q2   <= delay_q2  ;
	end
	else if(sel_fade_en == 1'b1) begin
//		fade_sign_i1   <= cmut_dout_1[30:15]  ;
//		fade_sign_q1   <= cmut_dout_1[70:55]  ;
//		fade_sign_i2   <= cmut_dout_2[30:15]  ;
//		fade_sign_q2   <= cmut_dout_2[70:55]  ;
//        fade_sign_i1   <= cmut_dout_1[29:14]  ;
//		fade_sign_q1   <= cmut_dout_1[69:54]  ;
//		fade_sign_i2   <= cmut_dout_2[29:14]  ;
//		fade_sign_q2   <= cmut_dout_2[69:54]  ;
		fade_sign_i1   <= cmut_dout_1[28:13]  ;
		fade_sign_q1   <= cmut_dout_1[68:53]  ;
		fade_sign_i2   <= cmut_dout_2[28:13]  ;
		fade_sign_q2   <= cmut_dout_2[68:53]  ;
	end
	else begin
	    fade_sign_i1   <= 0  ;
		fade_sign_q1   <= 0  ;
		fade_sign_i2   <= 0  ;
		fade_sign_q2   <= 0  ;
	end
end

cmult_16X16 cmult_16X16_inst_1 (
  .aclk                     (userclk        ),// input wire aclk
  .aresetn                  (~userrst       ),// input wire aresetn
  .s_axis_a_tvalid          (1'b1           ),// input wire s_axis_a_tvalid
  .s_axis_a_tdata           (cumtSign_din_1 ),// input wire [31 : 0] s_axis_a_tdata
  .s_axis_b_tvalid          (1'b1           ),// input wire s_axis_b_tvalid
  .s_axis_b_tdata           (cumtFade_din_1 ),// input wire [31 : 0] s_axis_b_tdata
  .m_axis_dout_tvalid       (               ),// output wire m_axis_dout_tvalid
  .m_axis_dout_tdata        (cmut_dout_1    ) // output wire [79 : 0] m_axis_dout_tdata
);
cmult_16X16 cmult_16X16_inst_2 (
  .aclk                     (userclk        ),// input wire aclk
  .aresetn                  (~userrst       ),// input wire aresetn
  .s_axis_a_tvalid          (1'b1           ),// input wire s_axis_a_tvalid
  .s_axis_a_tdata           (cumtSign_din_2 ),// input wire [31 : 0] s_axis_a_tdata
  .s_axis_b_tvalid          (1'b1           ),// input wire s_axis_b_tvalid
  .s_axis_b_tdata           (cumtFade_din_2 ),// input wire [31 : 0] s_axis_b_tdata
  .m_axis_dout_tvalid       (               ),// output wire m_axis_dout_tvalid
  .m_axis_dout_tdata        (cmut_dout_2    ) // output wire [79 : 0] m_axis_dout_tdata
);

*/
amp_2ch_v01 amp_2ch_v01_inst (
  .a0           (amp_path       ),// input wire [11 : 0] a0
  .din_i0       (delay_i1   ),// input wire [15 : 0] din_i0
  .din_q0       (delay_q1   ),// input wire [15 : 0] din_q0
  .clk          (userclk        ),// input wire clk
  .dout_i0      (dout_i1        ),// output wire [15 : 0] dout_i0
  .dout_q0      (dout_q1        ) // output wire [15 : 0] dout_q0
);
amp_2ch_v01 amp_2ch_v01_inst_2 (
  .a0           (amp_path       ),// input wire [11 : 0] a0
  .din_i0       (delay_i2   ),// input wire [15 : 0] din_i0
  .din_q0       (delay_q2   ),// input wire [15 : 0] din_q0
  .clk          (userclk        ),// input wire clk
  .dout_i0      (dout_i2        ),// output wire [15 : 0] dout_i0
  .dout_q0      (dout_q2        ) // output wire [15 : 0] dout_q0
);
endmodule