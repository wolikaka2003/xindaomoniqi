`timescale 1ns / 1ps
module power_adjust(
	input	wire		userclk				,
	input	wire		userrst				,
	input	wire [20:0] data_in_i1			,
	input	wire [20:0]	data_in_q1			,
	input	wire [20:0]	data_in_i2			,
	input	wire [20:0]	data_in_q2			,
	
	output	reg	 [15:0]	data_out_i1			,
	output	reg	 [15:0]	data_out_i2			,
	output	reg	 [15:0]	data_out_q1			,
	output	reg	 [15:0]	data_out_q2			
);
//ila_cumt_fuhaowei your_instance_name (
//	.clk(userclk), // input wire clk


//	.probe0(data_in_i1), // input wire [20:0]  probe0  
//	.probe1(data_in_q1), // input wire [20:0]  probe1 
//	.probe2(data_in_i2), // input wire [20:0]  probe2 
//	.probe3(data_in_q2), // input wire [20:0]  probe3
//	.probe4(power_i1_6h), // input wire [0:0]  probe4 
//	.probe5(power_i1_5h), // input wire [0:0]  probe5 
//	.probe6(power_i1_4h), // input wire [0:0]  probe6 
//	.probe7(power_i1_3h), // input wire [0:0]  probe7 
//	.probe8(power_i1_2h), // input wire [0:0]  probe8 
//	.probe9(power_i1_1h), // input wire [0:0]  probe9 
//	.probe10(power_i1_6l), // input wire [0:0]  probe10 
//	.probe11(power_i1_5l), // input wire [0:0]  probe11 
//	.probe12(power_i1_4l), // input wire [0:0]  probe12 
//	.probe13(power_i1_3l), // input wire [0:0]  probe13 
//	.probe14(power_i1_2l), // input wire [0:0]  probe14 
//	.probe15(power_i1_1l) // input wire [0:0]  probe15
//);

reg	power_i1_6h;
reg	power_i1_5h;
reg	power_i1_4h;
reg	power_i1_3h;
reg	power_i1_2h;
reg	power_i1_1h;

always @ (posedge userclk) begin
    power_i1_6h <= data_in_i1[20] &&  data_in_i1[19] &&  data_in_i1[18] &&  data_in_i1[17] &&  data_in_i1[16] &&  data_in_i1[15];//检测6个符号位的高
end
always @ (posedge userclk) begin
    power_i1_5h <= data_in_i1[20] &&  data_in_i1[19] &&  data_in_i1[18] &&  data_in_i1[17] &&  data_in_i1[16];//检测5个符号位的高
end
always @ (posedge userclk) begin
    power_i1_5h <= data_in_i1[20] &&  data_in_i1[19] &&  data_in_i1[18] &&  data_in_i1[17] &&  data_in_i1[16];//检测5个符号位的高
end
always @ (posedge userclk) begin
    power_i1_4h <= data_in_i1[20] &&  data_in_i1[19] &&  data_in_i1[18] &&  data_in_i1[17];//检测4个符号位的高
end  
always @ (posedge userclk) begin
    power_i1_3h <= data_in_i1[20] &&  data_in_i1[19] &&  data_in_i1[18];//检测3个符号位的高
end  
always @ (posedge userclk) begin
    power_i1_2h <= data_in_i1[20] &&  data_in_i1[19];//检测2个符号位的高
end  
always @ (posedge userclk) begin
    power_i1_1h <= data_in_i1[20];//检测1个符号位的高
end  

reg	power_i1_6l;
reg	power_i1_5l;
reg	power_i1_4l;
reg	power_i1_3l;
reg	power_i1_2l;
reg	power_i1_1l;

always @ (posedge userclk) begin
    power_i1_6l <= data_in_i1[20] ||  data_in_i1[19] ||  data_in_i1[18] ||  data_in_i1[17] ||  data_in_i1[16] ||  data_in_i1[15];//检测6个符号位的低
end  
always @ (posedge userclk) begin
    power_i1_5l <= data_in_i1[20] ||  data_in_i1[19] ||  data_in_i1[18] ||  data_in_i1[17] ||  data_in_i1[16];//检测5个符号位的低
end 
always @ (posedge userclk) begin
    power_i1_4l <= data_in_i1[20] ||  data_in_i1[19] ||  data_in_i1[18] ||  data_in_i1[17];//检测4个符号位的低
end 
always @ (posedge userclk) begin
    power_i1_3l <= data_in_i1[20] ||  data_in_i1[19] ||  data_in_i1[18];//检测3个符号位的低
end 
always @ (posedge userclk) begin
    power_i1_2l <= data_in_i1[20] ||  data_in_i1[19];//检测2个符号位的低
end 
always @ (posedge userclk) begin
    power_i1_1l <= data_in_i1[20];//检测1个符号位的低
end 
always @ (posedge userclk,posedge userrst) begin
	if(userrst == 1'b1) begin
		data_out_i1	<= 0;
		data_out_i2	<= 0;
		data_out_q1	<= 0;
		data_out_q2	<= 0;
	end
	else if((power_i1_6h == 1'b1) || (power_i1_6l == 1'b0)) begin//首先检测能量是不是很低，
		data_out_i1	<= data_in_i1[15:0];
		data_out_i2	<= data_in_i2[15:0];
		data_out_q1	<= data_in_q1[15:0];
		data_out_q2	<= data_in_q2[15:0];
	end
	else if((power_i1_5h == 1'b1) || (power_i1_5l == 1'b0)) begin
		data_out_i1	<= data_in_i1[16:1];
		data_out_i2	<= data_in_i2[16:1];
		data_out_q1	<= data_in_q1[16:1];
		data_out_q2	<= data_in_q2[16:1];
	end
	else if((power_i1_4h == 1'b1) || (power_i1_4l == 1'b0)) begin
		data_out_i1	<= data_in_i1[17:2];
		data_out_i2	<= data_in_i2[17:2];
		data_out_q1	<= data_in_q1[17:2];
		data_out_q2	<= data_in_q2[17:2];
	end
	else if((power_i1_3h == 1'b1) || (power_i1_3l == 1'b0)) begin
		data_out_i1	<= data_in_i1[18:3];
		data_out_i2	<= data_in_i2[18:3];
		data_out_q1	<= data_in_q1[18:3];
		data_out_q2	<= data_in_q2[18:3];
	end
	else if((power_i1_2h == 1'b1) || (power_i1_2l == 1'b0)) begin
		data_out_i1	<= data_in_i1[19:4];
		data_out_i2	<= data_in_i2[19:4];
		data_out_q1	<= data_in_q1[19:4];
		data_out_q2	<= data_in_q2[19:4];
	end
	else if((power_i1_1h == 1'b1) || (power_i1_1l == 1'b0)) begin
		data_out_i1	<= data_in_i1[20:5];
		data_out_i2	<= data_in_i2[20:5];
		data_out_q1	<= data_in_q1[20:5];
		data_out_q2	<= data_in_q2[20:5];
	end
	else begin
		data_out_i1	<= data_in_i1[20:5];
		data_out_i2	<= data_in_i2[20:5];
		data_out_q1	<= data_in_q1[20:5];
		data_out_q2	<= data_in_q2[20:5];
	end
end
endmodule