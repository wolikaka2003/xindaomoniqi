`timescale 1ns/1ps
module mult_path_top//每通道最小1条径
#( 
    parameter PATH_NUM =36  
) (
     input clk,
     input rst,
     input [7:0]path_ct_en,
     input mult_valid_user_cons,////重新配置需要拉低 新方案：抓到上升沿先给一段128clk 0 然后给1
  
     input logic [7:0]path_enum[7:0] ,
     input logic [15:0]data2[7:0],
   output logic [15:0]data_i[PATH_NUM-1:0],//选完之后的每径输入
   input  logic [15:0]data_add[PATH_NUM-1:0],
   output logic  signed [21:0] add1_data_i_div64[7:0]  ,
   output logic [PATH_NUM-1:0]ch_ready_real[8:1] 
);

logic [PATH_NUM+5:0]mult_valid;
always @(posedge clk) begin
    mult_valid<={mult_valid,mult_valid_user_cons};//寤舵椂淇濊瘉ready瀹屽叏寰楀埌
end
logic mult_valid_real;
assign mult_valid_real=mult_valid[PATH_NUM+5]&mult_valid_user_cons;



logic [15:0]add_path_num[7:0];
always @(posedge clk) begin
    if(rst)begin
        add_path_num[0]<=0;
        add_path_num[1]<=0;
        add_path_num[2]<=0;
        add_path_num[3]<=0;
        
    end
    else begin
        add_path_num[0]<= path_enum[0];
        add_path_num[1]<=add_path_num[0]+path_enum[1];//2径?1+2
        add_path_num[2]<=add_path_num[1]+path_enum[2];//3涓?1+2+3
        add_path_num[3]<=add_path_num[2]+path_enum[3];
        add_path_num[4]<=add_path_num[3]+path_enum[4];
        add_path_num[5]<=add_path_num[4]+path_enum[5];
        add_path_num[6]<=add_path_num[5]+path_enum[6];
        add_path_num[7]<=add_path_num[6]+path_enum[7];
        
    end
end


 logic [15:0]data1[7:0];

always_ff @( posedge clk ) begin  //鏃跺簭浼樺寲
    data1[0]<=data2[0];
    data1[1]<=data2[1];
    data1[2]<=data2[2];
    data1[3]<=data2[3];
    data1[4]<=data2[4];
    data1[5]<=data2[5];
    data1[6]<=data2[6];
    data1[7]<=data2[7];

end



logic [PATH_NUM-1:0]ch_ready[8:1];
genvar k1;
generate 
    for(k1=0;k1<PATH_NUM;k1=k1+1)begin : PATH_GAVE//纭畾鎶婄鍑犻?氶亾鐨勬暟鎹粰鍒扮鍑犲緞
        always @(posedge clk) begin
            if(rst)
                data_i[k1]<=0;
            else if(mult_valid_real)begin
                if(ch_ready[1][k1])//1ad鐨?1寰?
                    data_i[k1]<= data1[0] ;
                else if(ch_ready[2][k1])
                    data_i[k1]<= data1[1] ;
                else if(ch_ready[3][k1])
                    data_i[k1]<= data1[2] ;
                else if(ch_ready[4][k1])
                    data_i[k1]<= data1[3] ;
                else if(ch_ready[5][k1])
                    data_i[k1]<= data1[4] ;
                else if(ch_ready[6][k1])
                    data_i[k1]<= data1[5] ;
                else if(ch_ready[7][k1])
                    data_i[k1]<= data1[6] ;
                else if(ch_ready[8][k1])
                    data_i[k1]<= data1[7] ;
                else 
                    data_i[k1]<=0;
            end
            else 
                data_i[k1]<=0;
        end
    end
endgenerate

logic [7:0]ch_en[7:0];
always_comb begin  
    ch_en[0]=path_ct_en[0]? 1'b1:'d0;
    ch_en[1]=path_ct_en[1]?  'd2:'d0;
    ch_en[2]=path_ct_en[2]?  'd3:'d0;
    ch_en[3]=path_ct_en[3]?  'd4:'d0;
    ch_en[4]=path_ct_en[4]?  'd5:'d0;
    ch_en[5]=path_ct_en[5]?  'd6:'d0;
    ch_en[6]=path_ct_en[6]?  'd7:'d0;
    ch_en[7]=path_ct_en[7]?  'd8:'d0;
end


matrix_mu_ch 
#( .PATH_NUM(PATH_NUM)  )
u_matrix_mu_ch(
.clk        (clk),
.rst        (rst),
.ch_en      (ch_en),//根据通道启用进行赋值
.mult_valid ( mult_valid_user_cons),//参数配置完成后启用
.mult_valid_real(mult_valid_real),
.each_ch    (add_path_num),//启用多径数量 是多个计算径
.data_i     (data_add),//得是计算完后的数据
.ch_ready   (ch_ready),
.add1_data_i_div64(add1_data_i_div64 ),
.ch_ready_real(ch_ready_real)
);







    
endmodule