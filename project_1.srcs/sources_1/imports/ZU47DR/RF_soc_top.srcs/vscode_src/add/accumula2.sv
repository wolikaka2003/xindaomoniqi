`timescale 1ns/100ps

module accumula2
#( 
    parameter PATH_NUM =36  //必须是2的次方？
) (
    input clk,
    input rst,
    input logic signed [15:0]data_i0[PATH_NUM-1:0] ,
    data_buff_num.o1 data_buff_num1[0:35] ,//0存放第1路延时
    input logic[7:0]chd_n[7:0],//存放8个通道的多径数
    input logic [7:0]ch_ens,//每个ad是否带多径
    input logic chd_sel_valid,
    output logic signed [15:0]acc_ch[0:7]  
     
);


//(*DONT_TOUCH = "yes"*)


// data_buff_num data_buff_num2();
// data_buff_num data_buff_num3();
// data_buff_num data_buff_num4();
// data_buff_num data_buff_num5();
// data_buff_num data_buff_num6();
// data_buff_num data_buff_num7();
// data_buff_num data_buff_num8();
// data_buff_num data_buff_num9();
// data_buff_num data_buff_num10();
// data_buff_num data_buff_num11();
// data_buff_num data_buff_num12();
// data_buff_num data_buff_num13();
// data_buff_num data_buff_num14();
// data_buff_num data_buff_num15();
// data_buff_num data_buff_num16();

// data_buff_num data_buff_num17();
// data_buff_num data_buff_num18();
// data_buff_num data_buff_num19();
// data_buff_num data_buff_num20();
// data_buff_num data_buff_num21();
// data_buff_num data_buff_num22();
// data_buff_num data_buff_num23();
// data_buff_num data_buff_num24();
// data_buff_num data_buff_num25();
// data_buff_num data_buff_num26();
// data_buff_num data_buff_num27();
// data_buff_num data_buff_num28();
// data_buff_num data_buff_num29();
// data_buff_num data_buff_num30();
// data_buff_num data_buff_num31();
// data_buff_num data_buff_num32();





integer  j=0;

   
    genvar da1 ;  
generate
    for(da1=0;da1<=35;da1=da1+1)begin : buff1
         always_ff @(posedge clk) begin
            for(j=0;j<35;j=j+1)
                        begin
                             data_buff_num1[da1].data_buff[0]<=data_i0[da1];

                                 data_buff_num1[da1].data_buff[j+1]<= data_buff_num1[da1].data_buff[j];
                        end
                end
    end
endgenerate

//第一路
logic signed[31:0]add_1[0+1:PATH_NUM-1+1];
logic signed[31:0]add_2[2:PATH_NUM];
integer i;
always @(posedge clk) begin//全加
    
    add_1[0+1]<=data_i0[0];
   // add_1[0]<=data_i0[1]+data_i0[0];
    for(i=0+1;i<PATH_NUM-1+1;i=i+1)
        add_1[i+1]<=data_buff_num1[i].data_buff[i-1]+add_1[i];
        //add2<=add1+data_buff_num1[1].data_buff[0]

end

always @(posedge clk) begin//2+++++
    
    add_2[2]<=data_buff_num1[1].data_buff[0];//2clk 第2路开始
    for(i=2;i<PATH_NUM ;i=i+1)
        add_2[i+1]<=data_buff_num1[i].data_buff[i-1]+add_2[i];
        
end

 
       
integer k1;
always @(posedge clk) begin
    if(rst)
         
            acc_ch[0]<=0;
    else if(chd_sel_valid)begin
        if(ch_ens[0])
            acc_ch[0]<=add_1[chd_n[0] ];//第一路到多少路
        else  
            acc_ch[0]<=0;
            
    end

end

always @(posedge clk) begin
    if(rst)
            acc_ch[1]<=0;
    else if(chd_sel_valid)begin
        if(ch_ens[0])
            if(ch_ens[1])//chd_n[0]=5  chd_n[1]=2
            acc_ch[1]<=add_1[chd_n[0] ];// add_ (chd_n[0]+1)[chd_n[0]+chd_n[1]]
         
            
    end

end












    
endmodule