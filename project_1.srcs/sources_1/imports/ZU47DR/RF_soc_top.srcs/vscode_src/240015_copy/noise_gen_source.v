`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/01 16:27:12
// Design Name: 
// Module Name: noise_gen_source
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


module noise_gen_source(
	input	wire		userclk			,
	input	wire		userrst			,
	
	input	wire [31:0]	fr_word			,
	input	wire		noise_choose	,
	input	wire		noise_en		,
	input   wire [1:0]  choose_bw       ,
	input   wire [11:0] amp_freq        ,

	input   wire 		pect_sel  ,
	input   wire [4:0]	jam_sel   ,
	
	
	
    output	reg	 [15:0]	noise_dout_i1	,
	output	reg	 [15:0]	noise_dout_q1	,
	output	reg	 [15:0]	noise_dout_i2	,
	output	reg	 [15:0]	noise_dout_q2	
);
//wire    [29:0]          dout_fir_ch1    ;
//wire    [29:0]          dout_fir_ch2    ;
wire    [23:0]          dout_fir_ch1    ;
wire    [23:0]          dout_fir_ch2    ;

wire [24 : 0] dout_fir2_ch1             ;
wire [24 : 0] dout_fir2_ch2             ;

reg     [15:0]      noise_fir_ch1       ;
reg     [15:0]      noise_fir_ch2       ;

wire    [15:0]          dds_i0          ; 
wire    [15:0]          dds_i1          ; 
wire    [15:0]          dds_q0          ; 
wire    [15:0]          dds_q1          ; 
reg  					coef_we			;
wire 	[15:0] 			fir_coef		;
reg		[5 :0]			addra_rd		;

reg     [31:0]      	cnt_start		;



reg	 [15:0]	noise_dout_i1_r	;
reg	 [15:0]	noise_dout_q1_r	;
reg	 [15:0]	noise_dout_i2_r	;
reg	 [15:0]	noise_dout_q2_r	;


reg    [15:0]      amp_dout_i1         ;
reg    [15:0]      amp_dout_q1         ;
reg    [15:0]      amp_dout_i2         ;
reg    [15:0]      amp_dout_q2         ;


always @ (posedge userclk) begin
    	noise_dout_i1 <=amp_dout_i1;
		noise_dout_q1 <=amp_dout_q1;
		noise_dout_i2 <=amp_dout_i2;
		noise_dout_q2 <=amp_dout_q2;
end



always @ (posedge userclk,posedge userrst) begin//FIR的coe系数产生
	if(userrst == 1'b1) begin
		addra_rd <= 0;
	end
	else if(coef_we == 1'b1) begin//噪声开始产生
		if(addra_rd == 63) begin
			addra_rd <= addra_rd ;
		end
		else begin
			addra_rd <= addra_rd + 1'b1;
		end
	end
end
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin
		cnt_start <= 0;
	end
	else begin
		if(cnt_start == 32'd400000000) begin//初始化计数
			cnt_start <= cnt_start;
		end		
		else begin
			cnt_start <= cnt_start + 1'b1;
		end
	end
end
always @ (posedge userclk,posedge userrst) begin//什么时候产生噪声，上电经过一段时间的初始化，产生噪声
	if(userrst == 1'b1) begin
		coef_we <= 0;
	end
	else if(noise_en == 1'b1) begin
		if((cnt_start == 32'd400000000) && (addra_rd != 63)) begin
			coef_we <= 1;
		end
		else begin
			coef_we <= 0;
		end
	end
	else begin
		coef_we <= 0;
	end
end
wire [15:0]jam_data_i1;
wire [15:0]jam_data_q1;
wire [15:0]jam_data_i2;
wire [15:0]jam_data_q2;
Jam u_Jam(
.clk        (userclk        ),
.rst        (userrst        ),
.pect_sel   (pect_sel   ),
.jam_sel    (jam_sel    ),
.data_i1    ( dds_i0    ),
.data_q1    ( dds_q0    ),
.data_i2    ( dds_i1    ),
.data_q2    ( dds_q1    ),
.jam_data_i1(jam_data_i1),
.jam_data_q1(jam_data_q1),
.jam_data_i2(jam_data_i2),
.jam_data_q2(jam_data_q2)





);





wire [15:0]noise_6dds_i1;
wire [15:0]noise_6dds_q1;
wire [15:0]noise_6dds_i2;
wire [15:0]noise_6dds_q2;
 


always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin
		noise_dout_i1_r <= 0;
		noise_dout_q1_r <= 0;
		noise_dout_i2_r <= 0;
		noise_dout_q2_r <= 0;
	end
	else if(jam_sel != 1'b0) begin
		noise_dout_i1_r <= { {2{jam_data_i1[15]}} ,jam_data_i1[15:2]};
		noise_dout_q1_r <= { {2{jam_data_q1[15]}} ,jam_data_q1[15:2]};
		noise_dout_i2_r <= { {2{jam_data_i2[15]}} ,jam_data_i2[15:2]};
		noise_dout_q2_r <= { {2{jam_data_q2[15]}} ,jam_data_q2[15:2]};
	end
	else begin
//		noise_dout_i1 <= dout_fir_ch1[18:3];//【17:2】才是满幅，为了不让噪声的能量掩盖信号，所以用次位宽
//		noise_dout_q1 <= dout_fir_ch1[18:3];//
//		noise_dout_i2 <= dout_fir_ch2[18:3];//
//		noise_dout_q2 <= dout_fir_ch2[18:3];//
        noise_dout_i1_r <= noise_fir_ch1;//【17:2】才是满幅，为了不让噪声的能量掩盖信号，所以用次位宽
		noise_dout_q1_r <= noise_fir_ch1;//
		noise_dout_i2_r <= noise_fir_ch2;//
		noise_dout_q2_r <= noise_fir_ch2;//
	end
end
always @ (posedge userclk,posedge userrst) begin//1是100M，2是300M
    if(userrst == 1'b1) begin
        noise_fir_ch1   <= 0    ;
        noise_fir_ch2   <= 0    ;
    end
    else if(choose_bw == 2'b1) begin
         noise_fir_ch1   <= dout_fir_ch1[18:3];
         noise_fir_ch2   <= dout_fir_ch2[18:3];
    end
    else if(choose_bw == 2'd2) begin
         noise_fir_ch1   <= dout_fir2_ch1[18:3];
         noise_fir_ch2   <= dout_fir2_ch2[18:3];
    end
    else begin
        noise_fir_ch1   <= 0    ;
        noise_fir_ch2   <= 0    ;
    end
end
//noise_data_source_v02 noise_data_source_v02_inst (
//  .coef_we              (coef_we        ),// input wire [0 : 0] coef_we
//  .fir_coef             (fir_coef       ), // input wire [15 : 0] fir_coef
//  .clk                  (userclk        ),// input wire clk
//  .out1                 (dout_fir_ch1   ),// output wire [29 : 0] out1
//  .out2                 (dout_fir_ch2   ),// output wire [29 : 0] out2
//  .vout                 (               ) // output wire [0 : 0] vout
//);
//rom_coe_of_noise rom_coe_of_noise_inst (
//  .clka				(userclk		),// input wire clka
//  .addra			(addra_rd		),// input wire [5 : 0] addra
//  .douta			(fir_coef		) // output wire [15 : 0] douta
//);




fir_2ch_100m fir_2ch_100m_inst (
  .clk(userclk),    // input wire clk
  .out1(dout_fir_ch1),  // output wire [23 : 0] out1
  .out2(dout_fir_ch2)  // output wire [23 : 0] out2
);
fir_2ch_300m fir_2ch_300m_inst (
  .clk          (userclk),    // input wire clk
  .out1         (dout_fir2_ch1),  // output wire [24 : 0] out1
  .out2         (dout_fir2_ch2)  // output wire [24 : 0] out2
);
dds_2ch_v01 dds_2ch_v01_inst (
  .fr               (fr_word        ),// input wire [31 : 0] fr
  .rst              (userrst        ),// input wire [0 : 0] rst
  .clk              (userclk        ),// input wire clk
  .iout0            (               ),// output wire [15 : 0] iout0
  .iout1            (               ),// output wire [15 : 0] iout1
  .qout0            (               ),// output wire [15 : 0] qout0
  .qout1            (               ),// output wire [15 : 0] qout1
  .dds_i0           (dds_i0         ),// output wire [15 : 0] dds_i0
  .dds_i1           (dds_i1         ),// output wire [15 : 0] dds_i1
  .dds_q0           (dds_q0         ),// output wire [15 : 0] dds_q0
  .dds_q1           (dds_q1         ) // output wire [15 : 0] dds_q1
);

always @(*) begin//控能量前直出
	amp_dout_i1=noise_dout_i1_r;
	amp_dout_q1=noise_dout_q1_r;
	amp_dout_i2=noise_dout_i2_r;
	amp_dout_q2=noise_dout_q2_r;
end
// amp_2ch_v01 amp_2ch_v01_inst_ch1 (
//   .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
//   .din_i0       (noise_dout_i1_r        ),// input wire [15 : 0] din_i0
//   .din_q0       (noise_dout_q1_r        ),// input wire [15 : 0] din_q0
//   .clk          (userclk            ),// input wire clk
//   .dout_i0      (amp_dout_i1        ),// output wire [15 : 0] dout_i0
//   .dout_q0      (amp_dout_q1        ) // output wire [15 : 0] dout_q0
// );
// amp_2ch_v01 amp_2ch_v01_inst_ch2 (
//   .a0           (amp_freq[11:0]     ),// input wire [11 : 0] a0
//   .din_i0       (noise_dout_i2_r        ),// input wire [15 : 0] din_i0
//   .din_q0       (noise_dout_q2_r       ),// input wire [15 : 0] din_q0
//   .clk          (userclk            ),// input wire clk
//   .dout_i0      (amp_dout_i2        ),// output wire [15 : 0] dout_i0
//   .dout_q0      (amp_dout_q2        ) // output wire [15 : 0] dout_q0
// );



endmodule
