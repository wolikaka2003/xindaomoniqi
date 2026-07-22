module single_C 
#(
  parameter LIMIT_DOPP=0
)
(
    input logic         clk                 ,
    input logic         rst                 ,
    input logic [15:0]  inter1_dini         ,
    input logic [15:0]  inter2_dini         ,
    input logic [15:0]  inter1_dinq         ,
    input logic [15:0]  inter2_dinq         ,

    input  wire		    noise_en		               ,
    input  wire  [15:0]	noise_data_i1   	           ,
	input  wire  [15:0]	noise_data_q1               ,
	input  wire  [15:0]	noise_data_i2   	           ,
	input  wire  [15:0]	noise_data_q2               ,
  input wire [11:0]noise_amp_freq,

    input	wire [31:0] fr_word				  ,//频偏部分的频率控制字
	input	wire [15:0]	amp_freq			 ,  //频偏部分的幅度控制字

  //Multipath_para.i1 Multipath_para1,
    output logic [63:0] C_odata,

    input wire [19 : 0]code_delay   ,
    input wire [31 : 0]code_simtime ,
    input wire [0 : 0] code_en      ,
    input wire [0 : 0] code_polar    
);

wire    [15:0]      amp_dout_i1         ;
wire    [15:0]      amp_dout_q1         ;
wire    [15:0]      amp_dout_i2         ;
wire    [15:0]      amp_dout_q2         ;

wire    [15:0]      freqoffest_i1       ;
wire    [15:0]      freqoffest_i2       ;
wire    [15:0]      freqoffest_q1       ;
wire    [15:0]      freqoffest_q2       ;

wire    [16:0]      add_data_i1          ;
wire    [16:0]      add_data_q1          ;
wire    [16:0]      add_data_i2          ;
wire    [16:0]      add_data_q2          ;


reg     [15:0]      all_data_i1          ;
reg     [15:0]      all_data_q1          ;
reg     [15:0]      all_data_i2          ;
reg     [15:0]      all_data_q2          ;

reg    [15:0]      all_data_i1_full      ;
reg    [15:0]      all_data_q1_full      ;
reg    [15:0]      all_data_i2_full      ;
reg    [15:0]      all_data_q2_full      ;

amp_2ch_v01 amp_2ch_v01_inst_ch1 (//控幅度
  .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (inter1_dini        ),// input wire [15 : 0] din_i0
  .din_q0       (inter1_dinq        ),// input wire [15 : 0] din_q0
  .clk          (clk            ),// input wire clk
  .dout_i0      (amp_dout_i1        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q1        ) // output wire [15 : 0] dout_q0
);
amp_2ch_v01 amp_2ch_v01_inst_ch2 (
  .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (inter2_dini        ),// input wire [15 : 0] din_i0
  .din_q0       (inter2_dinq       ),// input wire [15 : 0] din_q0
  .clk          (clk            ),// input wire clk
  .dout_i0      (amp_dout_i2        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q2        ) // output wire [15 : 0] dout_q0
);
ila_err_2 ila_err_2 (
	.clk(clk), // input wire clk


	.probe0(
    {inter1_dini,
    amp_dout_i1}
  ) // input wire [15:0] probe0
);
//******************************************************************
Freqoffest_2ch_v01 Freqoffest_2ch_v01_inst (//多普勒
  .difm_sel         (1'b1           ),// input wire [0 : 0] difm_sel
  .din_i0           (amp_dout_i1    ),// input wire [15 : 0] din_i0
  .din_i1           (amp_dout_i2    ),// input wire [15 : 0] din_i1
  .din_q0           (amp_dout_q1    ),// input wire [15 : 0] din_q0
  .din_q1           (amp_dout_q2    ),// input wire [15 : 0] din_q1
  .fr               (fr_word        ),// input wire [31 : 0] fr
  .vin              (1'b1           ),// input wire [0 : 0] vin
  .clk              (clk        ),// input wire clk
  .iout0            (freqoffest_i1  ),// output wire [15 : 0] iout0
  .iout1            (freqoffest_i2  ),// output wire [15 : 0] iout1
  .qout0            (freqoffest_q1  ),// output wire [15 : 0] qout0
  .qout1            (freqoffest_q2  ),// output wire [15 : 0] qout1
  .vout             (               ),// output wire [0 : 0] vout
  .dds_i0           (               ),// output wire [15 : 0] dds_i0
  .dds_i1           (               ),// output wire [15 : 0] dds_i1
  .dds_q0           (               ),// output wire [15 : 0] dds_q0
  .dds_q1           (               ) // output wire [15 : 0] dds_q1
);
//******************************************************************

wire [15:0]dout_cd_i0 ;
wire [15:0]dout_cd_i1 ;
wire [15:0]dout_cd_q0 ;
wire [15:0]dout_cd_q1 ;


logic  [15:0]dout_cd_i0_1;
logic  [15:0]dout_cd_q0_1;
logic  [15:0]dout_cd_i1_1;
logic  [15:0]dout_cd_q1_1;


generate
  if(LIMIT_DOPP==0)begin
//================== 多普勒伪码=================================    

Code_doppler_top u_Code_doppler_top (
  .rst          (rst            ),        // input wire [0 : 0] rst
  .clk          (clk            ),        // input wire clk

  .code_delay   (code_delay     ),
  .code_simtime (code_simtime   ),
  .code_en      (code_en        ),
  .code_polar   (code_polar     ),

  .din_i0       (freqoffest_i1   ),
  .din_i1       (freqoffest_i2   ),
  .din_q0       (freqoffest_q1   ),
  .din_q1       (freqoffest_q2   ),

  .Code_dout_i0 (dout_cd_i0     ),
  .Code_dout_i1 (dout_cd_i1     ),
  .Code_dout_q0 (dout_cd_q0     ),
  .Code_dout_q1 (dout_cd_q1     )

);
// vio_doppp vio_doppp (
//   .clk(clk),                // input wire clk
//   .probe_out0(code_delay   ),  // output wire [19 : 0] probe_out0
//   .probe_out1(code_simtime ),  // output wire [31 : 0] probe_out1
//   .probe_out2(code_en      ),  // output wire [0 : 0] probe_out2
//   .probe_out3(code_polar   )   // output wire [0 : 0] probe_out3
// );

always_comb begin  
  dout_cd_i0_1=dout_cd_i0;
  dout_cd_q0_1=dout_cd_q0;
  dout_cd_i1_1=dout_cd_i1;
  dout_cd_q1_1=dout_cd_q1;
end
  end




  else begin
    assign     
      dout_cd_i0_1=freqoffest_i1,
      dout_cd_q0_1=freqoffest_q1 ,
      dout_cd_i1_1=freqoffest_i2,
      dout_cd_q1_1=freqoffest_q2;
     





  end


endgenerate

//===============================================================

wire [15 : 0] amp_dout_i1_no;
wire [15 : 0] amp_dout_q1_no;
wire [15 : 0] amp_dout_i2_no;
wire [15 : 0] amp_dout_q2_no;

amp_2ch_v01 amp_2ch_v01_noise1 (
  .a0           (noise_amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (noise_data_i1        ),// input wire [15 : 0] din_i0
  .din_q0       (noise_data_q1        ),// input wire [15 : 0] din_q0
  .clk          (clk            ),// input wire clk
  .dout_i0      (amp_dout_i1_no        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q1_no        ) // output wire [15 : 0] dout_q0
);
amp_2ch_v01 amp_2ch_v01_noise2 (
  .a0           (noise_amp_freq[11:0]     ),// input wire [11 : 0] a0
  .din_i0       (noise_data_i2        ),// input wire [15 : 0] din_i0
  .din_q0       (noise_data_q2       ),// input wire [15 : 0] din_q0
  .clk          (clk            ),// input wire clk
  .dout_i0      (amp_dout_i2_no        ),// output wire [15 : 0] dout_i0
  .dout_q0      (amp_dout_q2_no        ) // output wire [15 : 0] dout_q0
);

add_noise add_noise_inst_i1 (
  .A            (dout_cd_i0_1           ),// input wire [15 : 0] A
  .B            (amp_dout_i1_no           ),// input wire [15 : 0] B
  .CLK          (clk                 ),// input wire CLK
  .S            (add_data_i1             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_q1 (
  .A            (dout_cd_q0_1           ),// input wire [15 : 0] A
  .B            (amp_dout_q1_no           ),// input wire [15 : 0] B
  .CLK          (clk                 ),// input wire CLK
  .S            (add_data_q1             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_i2 (
  .A            (dout_cd_i1_1           ),// input wire [15 : 0] A
  .B            (amp_dout_i2_no           ),// input wire [15 : 0] B
  .CLK          (clk                 ),// input wire CLK
  .S            (add_data_i2             ) // output wire [16 : 0] S
);
add_noise add_noise_inst_q2 (
  .A            (dout_cd_q1_1           ),// input wire [15 : 0] A
  .B            (amp_dout_q2_no           ),// input wire [15 : 0] B
  .CLK          (clk                 ),// input wire CLK
  .S            (add_data_q2             ) // output wire [16 : 0] S
);
//******************************************************************
always @ (posedge clk,posedge rst) begin
    if(rst == 1'b1) begin
        all_data_i1   <= 0       ;
        all_data_q1   <= 0       ;
        all_data_i2   <= 0       ;
        all_data_q2   <= 0       ;
    end
    else if(noise_en == 1'b1) begin
        all_data_i1   <= add_data_i1[16:1]       ;
        all_data_q1   <= add_data_q1[16:1]       ;
        all_data_i2   <= add_data_i2[16:1]       ;
        all_data_q2   <= add_data_q2[16:1]       ;
    end
    else begin
        all_data_i1   <= freqoffest_i1;
        all_data_q1   <= freqoffest_q1;
        all_data_i2   <= freqoffest_i2;
        all_data_q2   <= freqoffest_q2;
    end
end
//******************************************************************
always @ (posedge clk) begin
    all_data_i1_full <= {all_data_i1[13:0],2'b0};//这个根据功率定
    all_data_q1_full <= {all_data_q1[13:0],2'b0};//这个根据功率定
    all_data_i2_full <= {all_data_i2[13:0],2'b0};//这个根据功率定
    all_data_q2_full <= {all_data_q2[13:0],2'b0};//这个根据功率定
end
//******************************************************************
// always @ (posedge clk,posedge rst) begin
// 	if(rst == 1'b1) begin
// 		data_out_i 	<= 0;
// 		data_out_q 	<= 0;
// 	end
// 	else begin
// 		data_out_i		<= {all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full,all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full};
// 		data_out_q		<= {all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full,all_data_i1_full,all_data_q1_full,all_data_i2_full,all_data_q2_full};
// 	end
// end
always @(posedge clk) begin
    C_odata<={all_data_q2_full,all_data_i2_full,all_data_q1_full,all_data_i1_full};
end












    
endmodule