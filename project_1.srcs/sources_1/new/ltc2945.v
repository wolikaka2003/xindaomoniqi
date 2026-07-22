module ltc2945(clk, rst, ui_i2c_scl, ui_i2c_sda, ui_i2c_sda_out, i2c_dir, current_out, voltage_out);
	input			          clk           ;
	input			          rst           ;
	output			        ui_i2c_scl    ;
	input			          ui_i2c_sda    ;
	output			        ui_i2c_sda_out;
	output			        i2c_dir       ;
	output	  	[15:0]	current_out   ;//0x14
	output	  	[15:0]	voltage_out   ;	//0x1E

endmodule