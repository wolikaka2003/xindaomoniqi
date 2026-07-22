`timescale 1ns/1ps

module multipath_fading_ch 
#( 
    parameter PATH_NUM=64
)(
    input clk,
    input rst ,
     ADC8.i1 All_data1,All_data2 ,// 1,2表示两个并行
    Multipath_para.i1 Multipath_para1,
    (*DONT_TOUCH="yes"*)output logic  signed [21:0] add1_data_i_div64_i1[7:0]  ,//累加后的
    (*DONT_TOUCH="yes"*)output logic  signed [21:0] add1_data_i_div64_i2[7:0]  ,//累加后的
    (*DONT_TOUCH="yes"*)output logic  signed [21:0] add1_data_i_div64_q1[7:0]  ,//累加后的
    (*DONT_TOUCH="yes"*)output logic  signed [21:0] add1_data_i_div64_q2[7:0]  , //累加后的
    (*DONT_TOUCH="yes"*)input logic[7:0] i_path_ct_en,//配置参数
    (*DONT_TOUCH="yes"*)input logic [7:0]i_path_enum[7:0], //配置参数
    (*DONT_TOUCH="yes"*)input logic  i_mult_valid_user


);

(*DONT_TOUCH="yes"*) logic [7:0]path_ct_en;
(*DONT_TOUCH="yes"*) logic mult_valid_user, mult_valid_user_r,valid_pos;
(*DONT_TOUCH="yes"*) logic [7:0]path_enum[7:0];
logic [7:0]acc_emun[6:0];
always_ff @( posedge clk ) begin  

        acc_emun[0]<=i_path_enum[0]+i_path_enum[1];
        acc_emun[1]<=i_path_enum[2]+i_path_enum[3];
        acc_emun[2]<=i_path_enum[4]+i_path_enum[5];
        acc_emun[3]<=i_path_enum[6]+i_path_enum[7];

        acc_emun[4]<=acc_emun[0]+acc_emun[1];
        acc_emun[5]<=acc_emun[2]+acc_emun[3];

        acc_emun[6]<=acc_emun[4]+acc_emun[5];
end
logic [2:0]   i_mult_valid_user_r;
always @(posedge clk) begin
    i_mult_valid_user_r<={i_mult_valid_user_r,i_mult_valid_user};
end     
always_ff @( posedge clk ) begin  //valid消失之后所有ready会置0
    if(rst)
        mult_valid_user<=0;
    else if(i_mult_valid_user_r[2]&i_mult_valid_user &(i_path_ct_en !=0)&acc_emun[6]<=64)
        mult_valid_user<=1;
    else 
        mult_valid_user<=0;
end
always @(posedge clk) begin
    mult_valid_user_r<=mult_valid_user;
end
assign valid_pos= ~mult_valid_user_r&mult_valid_user;
always_ff @( posedge clk ) begin 
    if(rst)begin// 默认赋值
        path_ct_en<=8'hff;
        path_enum[0]<=1;
        path_enum[1]<=1;
        path_enum[2]<=1;
        path_enum[3]<=1;
        path_enum[4]<=1;
        path_enum[5]<=1;
        path_enum[6]<=1;
        path_enum[7]<=1;
    end
    else if(mult_valid_user)begin//上位机valid先给1后给0配置有效 会有一个上升沿
        path_ct_en<=i_path_ct_en;
        path_enum[0]<=i_path_enum[0];//差一拍
        path_enum[1]<=i_path_enum[1];
        path_enum[2]<=i_path_enum[2];
        path_enum[3]<=i_path_enum[3];
        path_enum[4]<=i_path_enum[4];
        path_enum[5]<=i_path_enum[5];
        path_enum[6]<=i_path_enum[6];
        path_enum[7]<=i_path_enum[7];

    end

end


//OneADC r1[7:0]();
//OneADC r2[7:0]();

 OneIQNum #(.PATH_NUM(PATH_NUM))out_1();
 OneIQNum #(.PATH_NUM(PATH_NUM))out_2();


 OneIQNum #(.PATH_NUM(PATH_NUM))use1();//选完后的每径输入
 OneIQNum #(.PATH_NUM(PATH_NUM))use2();//选完后的每径输入

logic [PATH_NUM-1:0]ch_ready_real[8:1] ;
logic [PATH_NUM-1:0]ch_ready[8:1];
logic mult_valid_user_cons=0;
logic [7:0]valid_pos_long;//timig optimized
always @(posedge clk) begin
    valid_pos_long<={valid_pos_long,valid_pos};
end
always @(posedge clk) begin
    if(rst)
        mult_valid_user_cons<=0;
    else if( |valid_pos_long )
        mult_valid_user_cons<=0;
    // else if(!mult_valid_user_cons)
    //     mult_valid_user_cons<= 1;
    else 
        mult_valid_user_cons<= 1;
    // else 
    //     mult_valid_user_cons<=0;
end


mult_path_top
#(
.PATH_NUM(PATH_NUM)
) u_mult_path_top_i1(

    .clk,
    .rst,
    .path_ct_en,
    .mult_valid_user_cons,
    .path_enum,
    .data2(All_data1.data_i),
    .data_i(use1.data_i),//output
    .data_add(out_1.data_i),//input
    .add1_data_i_div64(add1_data_i_div64_i1),
    .ch_ready_real(ch_ready)

);




mult_path_top
#(
.PATH_NUM(PATH_NUM)
) u_mult_path_top_i2(

    .clk,
    .rst,
    .path_ct_en,
    .mult_valid_user_cons,
    .path_enum,
    .data2(All_data2.data_i),
    .data_i(use2.data_i),
    .data_add(out_2.data_i),
    .add1_data_i_div64(add1_data_i_div64_i2)

);

mult_path_top
#(
.PATH_NUM(PATH_NUM)
) u_mult_path_top_q1(

    .clk,
    .rst,
    .path_ct_en,
    .mult_valid_user_cons,
    .path_enum,
    .data2(All_data1.data_q),
    .data_i(use1.data_q),
    .data_add(out_1.data_q),
    .add1_data_i_div64(add1_data_i_div64_q1)

);
mult_path_top
#(
.PATH_NUM(PATH_NUM)
) u_mult_path_top_q2(

.clk,
.rst,
.path_ct_en,
.mult_valid_user_cons,
.path_enum,
.data2(All_data2.data_q),
.data_i(use2.data_q),
.data_add(out_2.data_q),
.add1_data_i_div64(add1_data_i_div64_q2)

);



dig_process 
#( 
    .PATH_NUM(PATH_NUM)//最小是8
)u_dig_process(
    clk,
    rst,
    //ch_ready,
    //r1[7:0],
    //r2[7:0],
    use1,
    use2,
    Multipath_para1,

    out_1,
    out_2







);

logic [21:0]acc_data[3:0];
logic [7:0]vio_48case;

vio_acc48 vio_acc48 (
  .clk(clk),                // input wire clk
  .probe_out0(vio_48case)  // output wire [7 : 0] probe_out0
);



always @(posedge clk) begin
    case(vio_48case)
        8'd1:begin
            acc_data[0]<=add1_data_i_div64_i1[1];
            acc_data[1]<=add1_data_i_div64_q1[1];
            acc_data[2]<=add1_data_i_div64_i2[1];
            acc_data[3]<=add1_data_i_div64_q2[1];
        end
        8'd2:begin
            acc_data[0]<=add1_data_i_div64_i1[2];
            acc_data[1]<=add1_data_i_div64_q1[2];
            acc_data[2]<=add1_data_i_div64_i2[2];
            acc_data[3]<=add1_data_i_div64_q2[2];
        end
        8'd3:begin
            acc_data[0]<=add1_data_i_div64_i1[3];
            acc_data[1]<=add1_data_i_div64_q1[3];
            acc_data[2]<=add1_data_i_div64_i2[3];
            acc_data[3]<=add1_data_i_div64_q2[3];
        end
        8'd4:begin
            acc_data[0]<=add1_data_i_div64_i1[4];
            acc_data[1]<=add1_data_i_div64_q1[4];
            acc_data[2]<=add1_data_i_div64_i2[4];
            acc_data[3]<=add1_data_i_div64_q2[4];
        end
        8'd5:begin
            acc_data[0]<=add1_data_i_div64_i1[5];
            acc_data[1]<=add1_data_i_div64_q1[5];
            acc_data[2]<=add1_data_i_div64_i2[5];
            acc_data[3]<=add1_data_i_div64_q2[5];
        end
        8'd6:begin
            acc_data[0]<=add1_data_i_div64_i1[6];
            acc_data[1]<=add1_data_i_div64_q1[6];
            acc_data[2]<=add1_data_i_div64_i2[6];
            acc_data[3]<=add1_data_i_div64_q2[6];
        end
        8'd7:begin
            acc_data[0]<=add1_data_i_div64_i1[7];
            acc_data[1]<=add1_data_i_div64_q1[7];
            acc_data[2]<=add1_data_i_div64_i2[7];
            acc_data[3]<=add1_data_i_div64_q2[7];
        end
        default:begin
            acc_data[0]<=add1_data_i_div64_i1[0];
            acc_data[1]<=add1_data_i_div64_q1[0];
            acc_data[2]<=add1_data_i_div64_i2[0];
            acc_data[3]<=add1_data_i_div64_q2[0];
        end
    endcase
        
end


ila_fading36 ila_fading36 (
	.clk(clk), // input wire clk


	.probe0( 
        {
            acc_data[0],
            acc_data[1],
            acc_data[2],
            acc_data[3] 
        } 
    // .probe1(
    //     {}
    // )
    ) // input wire [87:0] probe0
);



    
endmodule