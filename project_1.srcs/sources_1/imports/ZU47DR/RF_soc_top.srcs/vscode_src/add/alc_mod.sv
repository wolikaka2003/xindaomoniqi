`timescale 1ns/1ps

module alc_mod 
#(
  parameter ILA_CTRL =  1
)
(
    input               clk             ,
    input               rst             ,
    input [15:0]        data_i0         ,
    input [15:0]        data_i1         ,
    input [15:0]        data_q0         ,
    input [15:0]        data_q1         ,
    //input [3:0]         naka_data_sel   ,
    //input               fade_choose     ,
    naka_param.i1       naka_p          ,
    output logic [15:0] data_naka_i0    ,
    output logic [15:0] data_naka_q0    ,
    output logic [15:0] data_naka_i1    , 
    output logic [15:0] data_naka_q1     

);
wire [15 : 0] racian_i0;
wire [15 : 0] racian_i1;
wire [15 : 0] racian_q0;
wire [15 : 0] racian_q1;
wire [15 : 0] ray_i0;
wire [15 : 0] ray_i1;
wire [15 : 0] ray_q0;
wire [15 : 0] ray_q1;
wire [15 : 0] dds_amp2;
wire [15 : 0] dds_amp1;
wire [15 : 0] dds_amp3;
wire [15 : 0] dds_amp4;
wire [15 : 0] dds_amp5;
wire [15 : 0] dds_amp6;
wire [15 : 0] dds_amp7;
wire [15 : 0] dds_amp8;
wire [15 : 0] dds_amp9;
ddc_difm_naka_s2_12d31 u_ddc_difm_naka_0 (
  //.clr(rst),
    .amp1                              (naka_p.amp1                      ),// input wire [15 : 0] amp1
    .amp10                             (naka_p.amp10                     ),// input wire [15 : 0] amp10
    .amp11                             (naka_p.amp11                     ),// input wire [15 : 0] amp11
    .amp12                             (naka_p.amp12                     ),// input wire [15 : 0] amp12
    .amp13                             (naka_p.amp13                     ),// input wire [15 : 0] amp13
    .amp14                             (naka_p.amp14                     ),// input wire [15 : 0] amp14
    .amp15                             (naka_p.amp15                     ),// input wire [15 : 0] amp15
    .amp16                             (naka_p.amp16                     ),// input wire [15 : 0] amp16
    .amp17                             (naka_p.amp17                     ),// input wire [15 : 0] amp17
    .amp18                             (naka_p.amp18                     ),// input wire [15 : 0] amp18
    .amp2                              (naka_p.amp2                      ),// input wire [15 : 0] amp2
    .amp3                              (naka_p.amp3                      ),// input wire [15 : 0] amp3
    .amp4                              (naka_p.amp4                      ),// input wire [15 : 0] amp4
    .amp5                              (naka_p.amp5                      ),// input wire [15 : 0] amp5
    .amp6                              (naka_p.amp6                      ),// input wire [15 : 0] amp6
    .amp7                              (naka_p.amp7                      ),// input wire [15 : 0] amp7
    .amp8                              (naka_p.amp8                      ),// input wire [15 : 0] amp8
    .amp9                              (naka_p.amp9                      ),// input wire [15 : 0] amp9
    .fr1                               (naka_p.fr1                       ),// input wire [31 : 0] fr1
    .fr10                              (naka_p.fr10                      ),// input wire [31 : 0] fr10
    .fr2                               (naka_p.fr2                       ),// input wire [31 : 0] fr2
    .fr3                               (naka_p.fr3                       ),// input wire [31 : 0] fr3
    .fr4                               (naka_p.fr4                       ),// input wire [31 : 0] fr4
    .fr5                               (naka_p.fr5                       ),// input wire [31 : 0] fr5
    .fr6                               (naka_p.fr6                       ),// input wire [31 : 0] fr6
    .fr7                               (naka_p.fr7                       ),// input wire [31 : 0] fr7
    .fr8                               (naka_p.fr8                       ),// input wire [31 : 0] fr8
    .fr9                               (naka_p.fr9                       ),// input wire [31 : 0] fr9
    .los_k                             (naka_p.los_k                     ),// input wire [15 : 0] los_k
    .clk                               ( clk                       ),// input wire clk
    .racian_i0                         ( racian_i0                 ),// output wire [15 : 0] racian_i0
    .racian_i1                         ( racian_i1                 ),// output wire [15 : 0] racian_i1
    .racian_q0                         ( racian_q0                 ),// output wire [15 : 0] racian_q0
    .racian_q1                         ( racian_q1                 ),// output wire [15 : 0] racian_q1
    .ray_i0                            ( ray_i0                    ),// output wire [15 : 0] ray_i0
    .ray_i1                            ( ray_i1                    ),// output wire [15 : 0] ray_i1
    .ray_q0                            ( ray_q0                    ),// output wire [15 : 0] ray_q0
    .ray_q1                            ( ray_q1                    ),// output wire [15 : 0] ray_q1
    .racian_ii2                         ( dds_amp2                  ),// output wire [15 : 0] dds_amp2
    .racian_ii1                         ( dds_amp1                  ),// output wire [15 : 0] dds_amp1
    .racian_ii3                          ( dds_amp3                  ),// output wire [15 : 0] dds_amp3
    .racian_ii4                          ( dds_amp4                  ),// output wire [15 : 0] dds_amp4
    .racian_ii5                          ( dds_amp5                  ),// output wire [15 : 0] dds_amp5
    .racian_ii6                          ( dds_amp6                  ),// output wire [15 : 0] dds_amp6
    .racian_ii7                          ( dds_amp7                  ),// output wire [15 : 0] dds_amp7
    .racian_ii8                          ( dds_amp8                  ),// output wire [15 : 0] dds_amp8
    .racian_ii9                          ( dds_amp9                  ) ,// output wire [15 : 0] dds_amp9

    .los_k_data(los_k_data),  // output wire [31 : 0] los_k_data
    .los_k_out(los_k_out),    // output wire [15 : 0] los_k_out
    .dds_los(dds_los)  
);
wire [31 : 0] los_k_data;
wire [15 : 0] los_k_out;
wire [15 : 0] dds_los;



logic [15:0]los_dout_i0,los_dout_q0,los_dout_i1,los_dout_q1;
always @(posedge clk ) 
	begin
		if (rst)begin
			los_dout_i0 <= 16'd0;
			los_dout_q0 <= 16'd0;
			los_dout_i1 <= 16'd0;
			los_dout_q1 <= 16'd0;
			 
		end
		else begin
			case(naka_p.naka_data_sel)
				4'd0:begin
					 los_dout_i0 	<= 16'h7FFF;
					 los_dout_q0 	<= 16'h0;
					 los_dout_i1 	<= 16'h7FFF;      
					 los_dout_q1 	<= 16'h0;     
					             
				end
				4'd1:begin
					 los_dout_i0 	<=  ray_i0;      
					 los_dout_q0 	<=  ray_q0;   
					 los_dout_i1 	<=  ray_i1;   
					 los_dout_q1 	<=  ray_q1;   
					  
				end
				4'd2:begin
					 los_dout_i0 	<=  racian_i0;      
					 los_dout_q0 	<=  racian_q0;   
					 los_dout_i1 	<=  racian_i1;   
					 los_dout_q1 	<=  racian_q1;   
					 	
				end
				default:begin
					 los_dout_i0 	<= 16'h7FFF;
					 los_dout_q0 	<= 16'h0;
					 los_dout_i1 	<= 16'h7FFF;      
					 los_dout_q1 	<= 16'h0;     
					    	
				end
			endcase
		end
	end  
wire [39:0]   mult_fade_i0;
wire [39:0]   mult_fade_q0;
wire [39:0]   mult_fade_i1;
wire [39:0]   mult_fade_q1;
complex_mult u_mul_complex_fade1 (
  .aclk(clk),                              // input wire aclk
  .s_axis_a_tvalid(1'b1),        // input wire s_axis_a_tvalid
  .s_axis_a_tdata({los_dout_i0,los_dout_q0}),          // input wire [31 : 0] s_axis_a_tdata  
  
  .s_axis_b_tvalid(1'b1),        // input wire s_axis_b_tvalid
  .s_axis_b_tdata({data_q0 ,data_i0}),          // input wire [31 : 0] s_axis_b_tdata
  
  .m_axis_dout_tvalid(),  // output wire m_axis_dout_tvalid
  .m_axis_dout_tdata({mult_fade_q0,mult_fade_i0})    // output wire [79 : 0] m_axis_dout_tdata
);

complex_mult u_mul_complex_fade2 (
  .aclk(clk),                              // input wire aclk
  .s_axis_a_tvalid(1'b1),        // input wire s_axis_a_tvalid
  .s_axis_a_tdata({los_dout_i1,los_dout_q1}),          // input wire [31 : 0] s_axis_a_tdata  
  
  .s_axis_b_tvalid(1'b1),        // input wire s_axis_b_tvalid
  .s_axis_b_tdata({data_q1 ,data_i1}),          // input wire [31 : 0] s_axis_b_tdata
  
  .m_axis_dout_tvalid(),  // output wire m_axis_dout_tvalid
  .m_axis_dout_tdata({mult_fade_q1,mult_fade_i1})    // output wire [79 : 0] m_axis_dout_tdata
);

generate
  if (ILA_CTRL==0) begin : ILA_DATA
    


// ila_nka ila_nka (
// 	.clk(clk), // input wire clk


// 	.probe0(
//     {
//       ray_i0,
//       ray_q0,
//       ray_i1,
//       ray_q1,
//       los_dout_i0,
//       los_dout_q0 ,
//       los_dout_i1 ,
//       los_dout_q1 

//     }
//   ) // input wire [127:0] probe0
// );


// ila_los ila_los (
// 	.clk(clk), // input wire clk


// 	.probe0(
//     {
//       los_k_data,
//       los_k_out,
//       dds_los
//     }
//   ) // input wire [63:0] probe0
// );

  end
endgenerate
vio_naka vio_naka (
  .clk(clk),              // input wire clk
  .probe_in0( {
    naka_p.amp1,
    naka_p.amp2,
    naka_p.amp3,
    naka_p.amp4,
    naka_p.amp5,
    naka_p.amp6,
    naka_p.amp7,
    naka_p.amp8
  }),  // input wire [127 : 0] probe_in0
  .probe_in1( 
    {
      naka_p.fr1,
      naka_p.fr2,
      naka_p.fr3,
      naka_p.fr4,
      naka_p.fr5,
      naka_p.fade_choose,
      naka_p.naka_data_sel,
      naka_p.los_k
    }
  )  // input wire [164 : 0] probe_in1
);



always @(posedge clk) begin
    data_naka_i0<=naka_p.fade_choose? mult_fade_i0[30:15]:data_i0;
    data_naka_q0<=naka_p.fade_choose? mult_fade_q0[30:15]:data_q0;
    data_naka_i1<=naka_p.fade_choose? mult_fade_i1[30:15]:data_i1;
    data_naka_q1<=naka_p.fade_choose? mult_fade_q1[30:15]:data_q1;

end


    
endmodule