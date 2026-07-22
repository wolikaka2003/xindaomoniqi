module ALG_8C (
    input logic clk         ,
    input       rst         ,
    input [63:0]in_data_1C,
    input [63:0]in_data_2C,
    input [63:0]in_data_3C,
    input [63:0]in_data_4C,
    input [63:0]in_data_5C,
    input [63:0]in_data_6C,
    input [63:0]in_data_7C,
    input [63:0]in_data_8C ,
    Multipath_para.i1 Multipath_para1,
    C_para.i1 C_para1,
    output logic [63:0]C_odata[7:0],
      naka_param.i1 naka_p[7:0],

    (*DONT_TOUCH="yes"*)input logic[7:0] i_path_ct_en,//配置参数
    (*DONT_TOUCH="yes"*)input logic [7:0]i_path_enum[7:0], //配置参数
    (*DONT_TOUCH="yes"*)input logic  i_mult_valid_user,

    input wire [19 : 0]code_delay   ,
    input wire [31 : 0]code_simtime ,
    input wire [0 : 0] code_en      ,
    input wire [0 : 0] code_polar    
);

ADC8 All_data1();
ADC8 All_data2();
always @(posedge clk) begin//AD1
    All_data1.data_i[0]<=in_data_1C[0       +:16];
    All_data1.data_q[0]<=in_data_1C[0+16    +:16];
    All_data2.data_i[0]<=in_data_1C[0+16*2  +:16];
    All_data2.data_q[0]<=in_data_1C[0+16*3  +:16];
end

always @(posedge clk) begin 
    All_data1.data_i[1]<=in_data_2C[0       +:16];
    All_data1.data_q[1]<=in_data_2C[0+16    +:16];
    All_data2.data_i[1]<=in_data_2C[0+16*2  +:16];
    All_data2.data_q[1]<=in_data_2C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[2]<=in_data_3C[0       +:16];
    All_data1.data_q[2]<=in_data_3C[0+16    +:16];
    All_data2.data_i[2]<=in_data_3C[0+16*2  +:16];
    All_data2.data_q[2]<=in_data_3C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[3]<=in_data_4C[0       +:16];
    All_data1.data_q[3]<=in_data_4C[0+16    +:16];
    All_data2.data_i[3]<=in_data_4C[0+16*2  +:16];
    All_data2.data_q[3]<=in_data_4C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[4]<=in_data_5C[0       +:16];
    All_data1.data_q[4]<=in_data_5C[0+16    +:16];
    All_data2.data_i[4]<=in_data_5C[0+16*2  +:16];
    All_data2.data_q[4]<=in_data_5C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[5]<=in_data_6C[0       +:16];
    All_data1.data_q[5]<=in_data_6C[0+16    +:16];
    All_data2.data_i[5]<=in_data_6C[0+16*2  +:16];
    All_data2.data_q[5]<=in_data_6C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[6]<=in_data_7C[0       +:16];
    All_data1.data_q[6]<=in_data_7C[0+16    +:16];
    All_data2.data_i[6]<=in_data_7C[0+16*2  +:16];
    All_data2.data_q[6]<=in_data_7C[0+16*3  +:16];
end
always @(posedge clk) begin 
    All_data1.data_i[7]<=in_data_8C[0       +:16];
    All_data1.data_q[7]<=in_data_8C[0+16    +:16];
    All_data2.data_i[7]<=in_data_8C[0+16*2  +:16];
    All_data2.data_q[7]<=in_data_8C[0+16*3  +:16];
end
logic  signed [21:0] add1_data_i_div64_i1[7:0]  ;
logic  signed [21:0] add1_data_i_div64_i2[7:0]  ;
logic  signed [21:0] add1_data_i_div64_q1[7:0]  ;
logic  signed [21:0] add1_data_i_div64_q2[7:0]  ;

multipath_fading_ch u_multipath_fading_ch(

    clk,
    rst,
    All_data1,
    All_data2,
    Multipath_para1,
    add1_data_i_div64_i1,
    add1_data_i_div64_i2,
    add1_data_i_div64_q1,
    add1_data_i_div64_q2,
    i_path_ct_en,
    i_path_enum,
    i_mult_valid_user




);


wire    [15:0]          noise_data_i1        ;
wire    [15:0]          noise_data_q1        ;
wire    [15:0]          noise_data_i2        ;
wire    [15:0]          noise_data_q2        ;

noise_gen_source noise_gen_source_isnt(
	.userclk			 (clk       ),
	.userrst			 (rst       ),
	.fr_word			 (C_para1.noise_fr_word ),
	.noise_choose	     (C_para1.noise_choose  ),
	.noise_en		     (C_para1.noise_en      ),
	.choose_bw           (C_para1.choose_bw     ),
	.amp_freq            (),

    .pect_sel (C_para1.pect_sel) ,
    .jam_sel  (C_para1.jam_sel) ,
	.noise_dout_i1	     (noise_data_i1 ),
	.noise_dout_q1	     (noise_data_q1 ),
	.noise_dout_i2	     (noise_data_i2 ),
	.noise_dout_q2	     (noise_data_q2 )
);

//******************************************************************
ila_ch1 ila_noise (
	.clk(clk), // input wire clk


	.probe0({
        noise_data_i1,
        noise_data_q1,
        noise_data_i2,
        noise_data_q2 
        
        }
    

    ) // input wire [63:0] probe0
);



//单通道处理
logic [15:0]inter1_dini[7:0];
logic [15:0]inter2_dini[7:0];
logic [15:0]inter1_dinq[7:0];
logic [15:0]inter2_dinq[7:0];
 
logic [7:0]div_case[7:0];
genvar e3;
generate
    for(e3=0;e3<8;e3=e3+1)begin
        always_ff@(posedge clk) begin  
        
             
                if(i_path_enum[e3][5])
                    div_case[e3]<=32;
                else if(i_path_enum[e3][4])
                    div_case[e3]<=16;
                else if(i_path_enum[e3][3])
                    div_case[e3]<=8;
                else if(i_path_enum[e3][2])
                    div_case[e3]<=4;
                else if(i_path_enum[e3][1])
                    div_case[e3]<=2;
            end
    end
endgenerate
genvar e1;
generate
    for(e1=0;e1<8;e1=e1+1)begin

        always_ff@(posedge clk) begin  

                //always_ff @( posedge clk ) begin  
                    // if(i_path_enum[e1][5])
                    //     div_case[e1]<=32;
                    // else if(i_path_enum[e1][4])
                    //     div_case[e1]<=16;
                    // else if(i_path_enum[e1][3])
                    //     div_case[e1]<=8;
                    // else if(i_path_enum[e1][2])
                    //     div_case[e1]<=4;
                    // else if(i_path_enum[e1][1])
                    //     div_case[e1]<=2;
                //end
                case(div_case[e1])
                    'd32:begin
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15+5:0+5]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15+5:0+5]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15+5:0+5]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15+5:0+5]
                                        :All_data2.data_q[e1];
                    end
                    'd16:begin
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15+4:0+4]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15+4:0+4]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15+4:0+4]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15+4:0+4]
                                        :All_data2.data_q[e1];
                    end
                    'd8:begin
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15+3:0+3]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15+3:0+3]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15+3:0+3]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15+3:0+3]
                                        :All_data2.data_q[e1];
                    end
                    'd4:begin
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15+2:0+2]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15+2:0+2]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15+2:0+2]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15+2:0+2]
                                        :All_data2.data_q[e1];
                    end
                    'd2:begin
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15+1:0+1]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15+1:0+1]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15+1:0+1]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15+1:0+1]
                                        :All_data2.data_q[e1];
                    end
                    default:begin//默???1??
                        inter1_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i1[e1][15 :0 ]
                                            :All_data1.data_i[e1];//多径和截??
                        inter2_dini[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_i2[e1][15 :0 ]
                                            :All_data2.data_i[e1];
                        inter1_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q1[e1][15 :0 ]
                                            :All_data1.data_q[e1];
                        inter2_dinq[e1]<=Multipath_para1.multi_path_aen[e1]?add1_data_i_div64_q2[e1][15 :0 ]
                                        :All_data2.data_q[e1];
                    end
                endcase
        end
    end
endgenerate
ila_mul_pa_out ila_mul_pa_out (
	.clk(clk), // input wire clk


	.probe0( 
        {
            data_naka_i0[0],
            data_naka_q0[0],
            data_naka_i1[0],
            data_naka_q1[0]
        }
    ) // input wire [63:0] probe0
);
logic [15:0]data_naka_i0[7:0];
logic [15:0]data_naka_q0[7:0];
logic [15:0]data_naka_i1[7:0];
logic [15:0]data_naka_q1[7:0];
genvar e2;
generate
    for(e2=0;e2<8;e2=e2+1)begin : C_all

alc_mod 
#(
    .ILA_CTRL(e2)
)
u_alc_mod(
.clk             (clk),
.rst             (rst),
.data_i0         (inter1_dini[e2]),
.data_i1         (inter2_dini[e2]),
.data_q0         (inter1_dinq[e2]),
.data_q1         (inter2_dinq[e2]),
//.naka_data_sel   (),
//.fade_choose     (),
.naka_p          (naka_p[e2]),
.data_naka_i0    (data_naka_i0[e2]),
.data_naka_q0    (data_naka_q0[e2]),
.data_naka_i1    (data_naka_i1[e2]),
.data_naka_q1    (data_naka_q1[e2]) 

);

logic [11:0]noise_amp_freq[7:0];
single_C 
#(
    .LIMIT_DOPP(e2)
    )
    u_single_C(
    .clk                (clk             ),
    .rst                (rst             ),
    .inter1_dini        (data_naka_i0[e2]     ),
    .inter2_dini        (data_naka_i1[e2]     ),
    .inter1_dinq        (data_naka_q0[e2]     ),
    .inter2_dinq        (data_naka_q1[e2]     ),
    .noise_en		    (C_para1.noise_en_ch[e2]		),
    .noise_data_i1      (noise_data_i1   ),
    .noise_data_q1      (noise_data_q1   ),
    .noise_data_i2      (noise_data_i2   ),
    .noise_data_q2      (noise_data_q2   ),
    .noise_amp_freq(C_para1.amp_freq_noise[e2] ),
    .fr_word		    (C_para1.fr_word_ch[e2]			),	
    .amp_freq		    (C_para1.amp_freq_ch[e2]		),

   // .Multipath_para1(Multipath_para1),
    .C_odata(C_odata[e2]),
    .code_delay  (code_delay  ),
    .code_simtime(code_simtime),
    .code_en     (code_en     ),
    .code_polar  (code_polar  )

);
    end
endgenerate
    
endmodule