`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/11 16:28:36
// Design Name: 
// Module Name: rayleign_rician_declined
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


module rayleign_rician_declined(
    input   wire        userclk             ,
    input   wire        userrst             ,
    
    input   wire        sel_channel         ,//选择谱类型
    input   wire        sel_sim_data        ,//选择衰落类型
    input   wire [15:0] los_k_param         ,
    
    input   wire [31:0] fade_freq_1         ,
    input   wire [31:0] fade_freq_2         ,
    input   wire [31:0] fade_freq_3         ,
    input   wire [31:0] fade_freq_4         ,
    input   wire [31:0] fade_freq_5         ,
    input   wire [31:0] fade_freq_6         ,
    input   wire [31:0] fade_freq_7         ,
    input   wire [31:0] fade_freq_8         ,
    input   wire [31:0] fade_freq_9         ,
    input   wire [31:0] fade_freq_10        ,
    
    output  reg [15:0] jake_dout_i1          ,
    output  reg [15:0] jake_dout_q1          ,
    output  reg [15:0] jake_dout_i2          ,
    output  reg [15:0] jake_dout_q2      
);
wire [15 : 0]           outcos_i0             ;
wire [15 : 0]           outsin_q0             ;
wire [15 : 0]           rician_cos_i0         ;
wire [15 : 0]           rician_sin_q0         ;

wire [31:0]             inter_data_i1         ;
wire [31:0]             inter_data_i2         ;
wire [31:0]             inter_data_q1         ;
wire [31:0]             inter_data_q2         ;  

reg [15:0]              jake_dout_i           ;
reg [15:0]              jake_dout_q           ;  

//ila_fuhao_duojingfuhao_duojing ila_fuhao_duojingfuhao_duojing (
//	.clk(userclk), // input wire clk


//	.probe0(inter_data_i1), // input wire [31:0]  probe0  
//	.probe1(inter_data_i2), // input wire [31:0]  probe1 
//	.probe2(inter_data_q1), // input wire [31:0]  probe2 
//	.probe3(inter_data_q2) // input wire [31:0]  probe3
//);


always @ (posedge userclk) begin
//    jake_dout_i1<= inter_data_i1[28:13];
//    jake_dout_q1<= inter_data_q1[28:13];
//    jake_dout_i2<= inter_data_i2[28:13];
//    jake_dout_q2<= inter_data_q2[28:13];
    jake_dout_i1<= inter_data_i1[30:15];
    jake_dout_q1<= inter_data_q1[30:15];
    jake_dout_i2<= inter_data_i2[30:15];
    jake_dout_q2<= inter_data_q2[30:15];
end
always @ (posedge userclk,posedge userrst) begin
    if(userrst == 1'b1) begin
        jake_dout_i <= 0;
        jake_dout_q <= 0;  
    end
    else if(sel_sim_data == 1'b1) begin
         jake_dout_i <= outcos_i0;
         jake_dout_q <= outsin_q0;  
    end
    else if(sel_sim_data == 1'b0) begin
         jake_dout_i <= rician_cos_i0;
         jake_dout_q <= rician_sin_q0; 
    end
    else begin
         jake_dout_i <= jake_dout_i;
         jake_dout_q <= jake_dout_q;  
    end
end
//多相滤波插值，1路插两路
fir_inter1to2_a fir_inter1to2_a_inst_i1 (
  .aresetn              (~userrst           ),// input wire aresetn
  .aclk                 (userclk            ),// input wire aclk
  .s_axis_data_tvalid   (1'b1               ),// input wire s_axis_data_tvalid
  .s_axis_data_tready   (                   ),// output wire s_axis_data_tready
  .s_axis_data_tdata    (jake_dout_i        ),// input wire [15 : 0] s_axis_data_tdata
  .m_axis_data_tvalid   (                   ),// output wire m_axis_data_tvalid
  .m_axis_data_tdata    (inter_data_i1      ) // output wire [31 : 0] m_axis_data_tdata
);
fir_inter1to2_b fir_inter1to2_b_inst_i2 (
  .aresetn              (~userrst           ),// input wire aresetn
  .aclk                 (userclk            ),// input wire aclk
  .s_axis_data_tvalid   (1'b1               ),// input wire s_axis_data_tvalid
  .s_axis_data_tready   (                   ),// output wire s_axis_data_tready
  .s_axis_data_tdata    (jake_dout_i        ),// input wire [15 : 0] s_axis_data_tdata
  .m_axis_data_tvalid   (                   ),// output wire m_axis_data_tvalid
  .m_axis_data_tdata    (inter_data_i2      ) // output wire [31 : 0] m_axis_data_tdata
);

fir_inter1to2_a fir_inter1to2_a_inst_q1 (
  .aresetn              (~userrst           ),// input wire aresetn
  .aclk                 (userclk            ),// input wire aclk
  .s_axis_data_tvalid   (1'b1               ),// input wire s_axis_data_tvalid
  .s_axis_data_tready   (                   ),// output wire s_axis_data_tready
  .s_axis_data_tdata    (jake_dout_q        ),// input wire [15 : 0] s_axis_data_tdata
  .m_axis_data_tvalid   (                   ),// output wire m_axis_data_tvalid
  .m_axis_data_tdata    (inter_data_q1      ) // output wire [31 : 0] m_axis_data_tdata
);
fir_inter1to2_b fir_inter1to2_b_inst_q2 (
  .aresetn              (~userrst           ),// input wire aresetn
  .aclk                 (userclk            ),// input wire aclk
  .s_axis_data_tvalid   (1'b1               ),// input wire s_axis_data_tvalid
  .s_axis_data_tready   (                   ),// output wire s_axis_data_tready
  .s_axis_data_tdata    (jake_dout_q        ),// input wire [15 : 0] s_axis_data_tdata
  .m_axis_data_tvalid   (                   ),// output wire m_axis_data_tvalid
  .m_axis_data_tdata    (inter_data_q2      ) // output wire [31 : 0] m_axis_data_tdata
);
channel_model_v1x2 channel_model_v1x2_inst (
  .fr1          (fade_freq_1    ),// input wire [31 : 0] fr1
  .fr10         (fade_freq_10   ),// input wire [31 : 0] fr10
  .fr2          (fade_freq_2    ),// input wire [31 : 0] fr2
  .fr3          (fade_freq_3    ),// input wire [31 : 0] fr3
  .fr4          (fade_freq_4    ),// input wire [31 : 0] fr4
  .fr5          (fade_freq_5    ),// input wire [31 : 0] fr5
  .fr6          (fade_freq_6    ),// input wire [31 : 0] fr6
  .fr7          (fade_freq_7    ),// input wire [31 : 0] fr7
  .fr8          (fade_freq_8    ),// input wire [31 : 0] fr8
  .fr9          (fade_freq_9    ),// input wire [31 : 0] fr9
  .los_k        (los_k_param    ),// input wire [15 : 0] los_k
  .sel1         (sel_channel    ),// input wire [0 : 0] sel1
  .sel2         (sel_channel    ),// input wire [0 : 0] sel2
  .clk          (userclk        ),// input wire clk
  .outcos_i0    (outcos_i0      ),// output wire [15 : 0] outcos_i0
  .outsin_q0    (outsin_q0      ),// output wire [15 : 0] outsin_q0
  .rician_cos_i0(rician_cos_i0  ),// output wire [15 : 0] rician_cos_i0
  .rician_sin_q0(rician_sin_q0  ) // output wire [15 : 0] rician_sin_q0
);




// ila_ch1 ila_fade (
// 	.clk(userclk), // input wire clk


// 	.probe0({
//         rician_cos_i0,
//         rician_sin_q0,
//         outcos_i0,
//         outsin_q0 
        
//         }
    

//     ) // input wire [63:0] probe0
// );
endmodule