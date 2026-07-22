`timescale 1ns/100ps

module matrix_mu_ch 
#( 
    parameter PATH_NUM = 36 
)(
     input logic         clk                 ,
     input               rst                 ,
     input [7:0]         ch_en[7:0]          ,
     input               mult_valid          ,
     input mult_valid_real,
     input [15:0]         each_ch[7:0]        ,
     input logic [15:0]  data_i[PATH_NUM-1:0],//外边控AD输入 1AD的 IQ输入
     output logic [PATH_NUM-1:0]ch_ready[8:1] ,
     output logic  signed [21:0] add1_data_i_div64[7:0] ,

    (*DONT_TOUCH="yes"*)output logic [PATH_NUM-1:0]ch_ready_real[8:1] 
);
 

logic [15:0]cnt[8:1];
genvar  i;
// always @(posedge clk) begin
//     if(rst)begin
//         ch_ready[1]<=0;
//         cnt[1]<=0;
//     end
//     else if(mult_valid)begin
//         if(ch_en[0]==1)begin//通道1启用多径
        
//             ch_ready[1][cnt[1]]<=1;
//             if(cnt[1]<each_ch[0])
//                 cnt[1]<=cnt[1]+1;
//         end
//     end
//     else begin
//         cnt[1]<=0;
         
//             ch_ready[1] <=0;
//     end
// end
generate
    for(i=0;i<8;i=i+1)begin : path_ready
        always @(posedge clk)begin
            if(rst)begin
                ch_ready[i+1]<=0;
                cnt[i+1]<=0;
            end
            else if(mult_valid)begin
                if(ch_en[i]==i+1)begin//通道1启用多径

                    //ch_ready[i+1][cnt[i+1]]<=1;
                    if(cnt[i+1]<each_ch[i])begin
                        cnt[i+1]<=cnt[i+1]+1;
                        ch_ready[i+1][cnt[i+1]]<=1;
                    end
                end
            end
            else begin
                cnt[i+1]<=0;
                ch_ready[i+1] <=0;
            end
        end

    end
endgenerate


logic [15:0]  data_i_real[0:PATH_NUM-1];
always @(posedge clk) begin
    if(mult_valid_real)begin
        ch_ready_real[1]<=ch_ready[1];
        ch_ready_real[2]<=(~ch_ready[1])&ch_ready[2];
        ch_ready_real[3]<=(~ch_ready[1])&(~ch_ready[2])&ch_ready[3];
        ch_ready_real[4]<=(~ch_ready[1])&(~ch_ready[2])&(~ch_ready[3])&ch_ready[4];
        ch_ready_real[5]<=(~ch_ready[1])&(~ch_ready[2])&(~ch_ready[3])&(~ch_ready[4])&ch_ready[5];
        ch_ready_real[6]<=(~ch_ready[1])&(~ch_ready[2])&(~ch_ready[3])&(~ch_ready[4])&(~ch_ready[5])&ch_ready[6];
        ch_ready_real[7]<=(~ch_ready[1])&(~ch_ready[2])&(~ch_ready[3])&(~ch_ready[4])&(~ch_ready[5])&(~ch_ready[6]) &ch_ready[7];
        ch_ready_real[8]<=(~ch_ready[1])&(~ch_ready[2])&(~ch_ready[3])&(~ch_ready[4])&(~ch_ready[5])&(~ch_ready[6]) &(~ch_ready[7])&ch_ready[8];
    end
    else begin
        ch_ready_real[1]<=0;
        ch_ready_real[2]<=0;
        ch_ready_real[3]<=0;
        ch_ready_real[4]<=0;
        ch_ready_real[5]<=0;
        ch_ready_real[6]<=0;
        ch_ready_real[7]<=0;
        ch_ready_real[8]<=0;
    end

end
// ila_mul_ready ila_mul_ready (
// 	.clk(clk), // input wire clk


// 	.probe0( 
//         {
//             ch_ready_real[1],
//             ch_ready_real[2],
//             ch_ready_real[3],
//             ch_ready_real[4],
//             ch_ready_real[5],
//             ch_ready_real[6],
//             ch_ready_real[7],
//             ch_ready_real[8]
//         }
//     ) // input wire [63:0] probe0
// );

mult_path_data mult_path_data1[0:8-1]();
integer k2;
genvar j2;
generate//这只是I1
    for(j2=0;j2<8;j2=j2+1)begin : per_path_data//确定哪几个径相加
        always @(posedge clk) begin
            if(rst)
                for(k2=0;k2<64;k2=k2+1)
                    mult_path_data1[j2].data_i_real[k2]<= 'd0;
            else
                for(k2=0;k2<64;k2=k2+1)
                    mult_path_data1[j2].data_i_real[k2]<=ch_ready_real[j2+1][k2]? data_i[k2] :'d0;
        end



    accumula 
    #( 
        .PATH_NUM(64)
    )u_accumula(
     clk,
     rst,
     mult_path_data1[j2] 
     
    );
    always_comb begin 
         add1_data_i_div64[j2]=mult_path_data1[j2].add1_data_i_div64[0];
    end
    
 
end
endgenerate
// ila_one_path ila_one_path8 (
// 	.clk(clk), // input wire clk


// 	.probe0( 
//         {
//             mult_path_data1[0].data_i_real[0],
//             mult_path_data1[0].data_i_real[1],
//             mult_path_data1[0].data_i_real[2],
//             mult_path_data1[0].data_i_real[3],
//             mult_path_data1[0].data_i_real[4],
//             mult_path_data1[0].data_i_real[5],
//             mult_path_data1[0].data_i_real[6],
//             mult_path_data1[0].data_i_real[7]
//         }
//     ) // input wire [127:0] probe0
// );
































//2
/*
always @(posedge clk) begin
    if(rst)begin
        ch_ready[ch_en[1]]<=0;
        cnt[2]<=0;
    end
    else if(mult_valid)begin
        if(ch_en[1]==2)begin//通道1启用多径
        
            ch_ready[ch_en[1]][cnt[2]]<=1;
            if(cnt[2]<each_ch[1] )//each[1]存放1+2的多径数
                cnt[2]<=cnt[2]+1;
        end
    end
    else begin
        cnt[2]<=0;
        for(i=0;i<PATH_NUM;i=i+1)
            ch_ready[ch_en[1]][cnt[2]]<=0;
    end
end
//3
always @(posedge clk) begin
    if(rst)begin
        ch_ready[ch_en[2]]<=0;
        cnt[3]<=0;
    end
    else if(mult_valid)begin
        if(ch_en[2]==3)begin//通道1启用多径
        
            ch_ready[ch_en[2]][cnt[3]]<=1;
            if(cnt[3]<each_ch[2] )//each[1]存放1+2的多径数
                cnt[3]<=cnt[3]+1;
        end
    end
    else begin
        cnt[3]<=0;
        for(i=0;i<PATH_NUM;i=i+1)
            ch_ready[ch_en[2]][cnt[3]]<=0;
    end
end


*/




    
endmodule