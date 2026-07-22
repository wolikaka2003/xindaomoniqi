`timescale 1ns/100ps

module accumula
#( 
    parameter PATH_NUM =36  //必须是2的次方？
) (
    (*DONT_TOUCH="yes"*)input logic clk,
    (*DONT_TOUCH="yes"*)input rst,
    //input logic signed [15:0]data_i0[PATH_NUM-1:0] ,
    mult_path_data.i1 mult_path_data1 
   // output logic signed [21:0] add1_data_i_div64[PATH_NUM/64-1:0] 

);
genvar  id2,id4,id8,id16,id32,id64;
(*DONT_TOUCH="yes"*)logic signed [16:0] add1_data_i_div2[PATH_NUM/2-1:0];
(*DONT_TOUCH="yes"*)logic signed [17:0] add1_data_i_div4[PATH_NUM/4-1:0];
(*DONT_TOUCH="yes"*)logic signed [18:0] add1_data_i_div8[PATH_NUM/8-1:0];
(*DONT_TOUCH="yes"*)logic signed [19:0] add1_data_i_div16[PATH_NUM/16-1:0];
(*DONT_TOUCH="yes"*)logic signed [20:0] add1_data_i_div32[PATH_NUM/32-1:0];

(*DONT_TOUCH="yes"*)logic signed [15:0]  data_r[63:0];
genvar id1;
generate
    for(id1=0;id1<64;id1=id1+1)
        always @(posedge clk) begin
            if(rst)
                data_r[id1]<='d0;
            else 
                data_r[id1]<=mult_path_data1.data_i_real[id1];
    end
endgenerate

generate
    for(id2=0;id2<PATH_NUM;id2=id2+2)begin : add_dsp//顺序两两加
//always @(posedge clk) begin
    
        // add1_data_i_div2[id2/2]<=mult_path_data1.data_i_real[id2]+mult_path_data1.data_i_real[id2+1];
        //add1_data_i_div2[id2/2]<=data_r[id2]+data_r[id2+1];
    c_add c_add32 (
        .A(data_r[id2]),      // input wire [15 : 0] A
        .B(data_r[id2+1]),      // input wire [15 : 0] B
        .CLK(clk),  // input wire CLK
        .S(add1_data_i_div2[id2/2])      // output wire [16 : 0] S
);
     
end
endgenerate

generate
    for(id4=0;id4<PATH_NUM/2;id4=id4+2)begin//代表4分
always @(posedge clk) begin
    
        add1_data_i_div4[id4/2]<=add1_data_i_div2[id4]+add1_data_i_div2[id4+1];
    end
end
endgenerate
generate
    

for(id8=0;id8<PATH_NUM/4;id8=id8+2)begin// 
always @(posedge clk) begin
    
        add1_data_i_div8[id8/2]<=add1_data_i_div4[id8]+add1_data_i_div4[id8+1];
    end
end
endgenerate
generate

for(id16=0;id16<PATH_NUM/8;id16=id16+2)begin// 
always @(posedge clk) begin
    
        add1_data_i_div16[id16/2]<=add1_data_i_div8[id16]+add1_data_i_div8[id16+1];
    end
end
    
endgenerate

generate

for(id32=0;id32<PATH_NUM/16;id32=id32+2)begin// 
always @(posedge clk) begin
    
        add1_data_i_div32[id32/2]<=add1_data_i_div16[id32]+add1_data_i_div16[id32+1];
    end
end
    
endgenerate
generate

for(id64=0;id64<PATH_NUM/32;id64=id64+2)begin//
always @(posedge clk) begin
     
        mult_path_data1.add1_data_i_div64[id64/2]<=add1_data_i_div32[id64]+add1_data_i_div32[id64+1];
    end
end
    
endgenerate
// always @(posedge clk) begin
     
//         add1_data_i_div64 <=add1_data_i_div32[0]+add1_data_i_div32[ 1];
    
// end







// ila_accum ila_accum (
// 	.clk(clk), // input wire clk


// 	.probe0(add1_data_i_div2[0]), // input wire [16:0]  probe0  
// 	.probe1(add1_data_i_div4[0]), // input wire [17:0]  probe1 
// 	.probe2(add1_data_i_div8[0]), // input wire [18:0]  probe2 
// 	.probe3(add1_data_i_div16[0]), // input wire [19:0]  probe3 
// 	.probe4(add1_data_i_div32[0]), // input wire [20:0]  probe4 
// 	.probe5(mult_path_data1.add1_data_i_div64[0]), // input wire [21:0]  probe5 
// 	.probe6(mult_path_data1.add1_data_i_div64[1]), // input wire [21:0]  probe6 
// 	.probe7(data_r[0]), // input wire [15:0]  probe7 
// 	.probe8(data_r[1]) // input wire [15:0]  probe8
// );
endmodule