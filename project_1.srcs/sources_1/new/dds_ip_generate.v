`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/02/22 09:53:47
// Design Name: 
// Module Name: dds_ip_generate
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

	
module dds_ip_generate(

	input				clk			,
	input				rst			,
	input				DAC_ready	,
	output		[15:0]	TX_DDS_I0_O	,
	output		[15:0]	TX_DDS_Q0_O	,
	
	output		[15:0]	TX_DDS_I1_O	,
	output		[15:0]	TX_DDS_Q1_O	,
	
	output		[15:0]	TX_DDS_I2_O	,
	output		[15:0]	TX_DDS_Q2_O	,
	
	output		[15:0]	TX_DDS_I3_O	,
	output		[15:0]	TX_DDS_Q3_O	,
	
	output		[15:0]	TX_DDS_I4_O	,
	output		[15:0]	TX_DDS_Q4_O	,	
	
	output		[15:0]	TX_DDS_I5_O	,
	output		[15:0]	TX_DDS_Q5_O	,

	output		[15:0]	TX_DDS_I6_O	,
	output		[15:0]	TX_DDS_Q6_O	,

	output		[15:0]	TX_DDS_I7_O	,
	output		[15:0]	TX_DDS_Q7_O	,
	
	output				DDS_data_valid	
	
    );	


//wire	[15:0]		pinc='d1365			;	//频率控制，相位偏移量 pinc= (f_out*2^16)/f_in   
wire	[15:0]		pinc;

wire	[15:0]		poff_0		;
wire	[15:0]		pinc_0		;
wire	[15:0]		poff_1		;
wire	[15:0]		pinc_1		;
wire	[15:0]		poff_2		;
wire	[15:0]		pinc_2		;
wire	[15:0]		poff_3		;
wire	[15:0]		pinc_3		;
wire	[15:0]		poff_4		;
wire	[15:0]		pinc_4		;
wire	[15:0]		poff_5		;
wire	[15:0]		pinc_5		;
wire	[15:0]		poff_6		;
wire	[15:0]		pinc_6		;
wire	[15:0]		poff_7		;
wire	[15:0]		pinc_7		;


//******************频率控制**********************
assign	pinc_0 	=	 pinc<<3	;
assign	pinc_1  =    pinc<<3    ;
assign	pinc_2  =    pinc<<3    ;
assign	pinc_3  =    pinc<<3    ;
assign	pinc_4  =    pinc<<3    ;
assign	pinc_5  =    pinc<<3    ;
assign	pinc_6  =    pinc<<3    ;
assign	pinc_7  =    pinc<<3    ;
//******************初始相位**********************
assign	poff_0='d0	   ;
assign 	poff_1=	   pinc;
assign	poff_2= pinc<<1;
assign	poff_3='d3*pinc; 
assign	poff_4= pinc<<2; 
 assign	poff_5='d5*pinc; 
 assign	poff_6='d6*pinc; 
 assign	poff_7='d7*pinc;                                                                                                    

wire	s_axis_config_tvalid		=1	;
wire	m_axis_data_tvalid_IQ0			;
wire	m_axis_data_tvalid_IQ1			;
wire	m_axis_data_tvalid_IQ2			;
wire	m_axis_data_tvalid_IQ3			;
wire	m_axis_data_tvalid_IQ4			;
wire	m_axis_data_tvalid_IQ5			;
wire	m_axis_data_tvalid_IQ6			;
wire	m_axis_data_tvalid_IQ7			;

assign	DDS_data_valid=m_axis_data_tvalid_IQ0&m_axis_data_tvalid_IQ1&m_axis_data_tvalid_IQ2&m_axis_data_tvalid_IQ3&m_axis_data_tvalid_IQ4&m_axis_data_tvalid_IQ5&m_axis_data_tvalid_IQ6&m_axis_data_tvalid_IQ7;

wire		[15:0]	TX_DDS_I0	;
wire		[15:0]	TX_DDS_Q0	;
wire		[15:0]	TX_DDS_I1	;
wire		[15:0]	TX_DDS_Q1	;
wire		[15:0]	TX_DDS_I2	;
wire		[15:0]	TX_DDS_Q2	;
wire		[15:0]	TX_DDS_I3	;
wire		[15:0]	TX_DDS_Q3	;
wire		[15:0]	TX_DDS_I4	;
wire		[15:0]	TX_DDS_Q4	;
wire		[15:0]	TX_DDS_I5	;
wire		[15:0]	TX_DDS_Q5	;
wire		[15:0]	TX_DDS_I6	;
wire		[15:0]	TX_DDS_Q6	;
wire		[15:0]	TX_DDS_I7	;
wire		[15:0]	TX_DDS_Q7	;
 
//**************dac分片率为14bit,处理位宽�?16bit,按高位填�?*************
assign	TX_DDS_I0_O=	{TX_DDS_I0[13:0],2'd0};
assign	TX_DDS_Q0_O=	{TX_DDS_Q0[13:0],2'd0};

assign	TX_DDS_I1_O=	{TX_DDS_I1[13:0],2'd0};
assign	TX_DDS_Q1_O=	{TX_DDS_Q1[13:0],2'd0};

assign	TX_DDS_I2_O=	{TX_DDS_I2[13:0],2'd0};
assign	TX_DDS_Q2_O=	{TX_DDS_Q2[13:0],2'd0};

assign	TX_DDS_I3_O=	{TX_DDS_I3[13:0],2'd0};
assign	TX_DDS_Q3_O=	{TX_DDS_Q3[13:0],2'd0};

assign	TX_DDS_I4_O=	{TX_DDS_I4[13:0],2'd0};
assign	TX_DDS_Q4_O=	{TX_DDS_Q4[13:0],2'd0};

assign	TX_DDS_I5_O=	{TX_DDS_I5[13:0],2'd0};
assign	TX_DDS_Q5_O=	{TX_DDS_Q5[13:0],2'd0};

assign	TX_DDS_I6_O=	{TX_DDS_I6[13:0],2'd0};
assign	TX_DDS_Q6_O=	{TX_DDS_Q6[13:0],2'd0};

assign	TX_DDS_I7_O=	{TX_DDS_I7[13:0],2'd0};
assign	TX_DDS_Q7_O=	{TX_DDS_Q7[13:0],2'd0};
//**************************************************************************
vio_dds_pinc inst_vio_dds_pinc (
  .clk(clk),                // input wire clk
  .probe_out0(pinc)  // output wire [15 : 0] probe_out0
);

	
dds_compiler_0 DDS_IQ0 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_0[15:0],pinc_0[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ0				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I0[15:0],TX_DDS_Q0[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);	
	
dds_compiler_0 DDS_IQ1 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_1[15:0],pinc_1[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ1				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I1[15:0],TX_DDS_Q1[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);		
	
dds_compiler_0 DDS_IQ2 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_2[15:0],pinc_2[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ2				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I2[15:0],TX_DDS_Q2[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);		
	
dds_compiler_0 DDS_IQ3 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_3[15:0],pinc_3[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ3				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I3[15:0],TX_DDS_Q3[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);		
	
dds_compiler_0 DDS_IQ4 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_4[15:0],pinc_4[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ4				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I4[15:0],TX_DDS_Q4[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);		
	
dds_compiler_0 DDS_IQ5 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_5[15:0],pinc_5[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ5				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I5[15:0],TX_DDS_Q5[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);		
	
dds_compiler_0 DDS_IQ6 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_6[15:0],pinc_6[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ6				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I6[15:0],TX_DDS_Q6[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);	

dds_compiler_0 DDS_IQ7 (
  .aclk					(clk								),	// input wire aclk
  .s_axis_config_tvalid	(s_axis_config_tvalid				),  // input wire s_axis_config_tvalid
  .s_axis_config_tdata	({poff_7[15:0],pinc_7[15:0]}		),	// input wire [31 : 0] s_axis_config_tdata
  .m_axis_data_tvalid	(m_axis_data_tvalid_IQ7				),	// output wire m_axis_data_tvalid
  .m_axis_data_tready	(DAC_ready							),	// input wire m_axis_data_tready
  .m_axis_data_tdata	({TX_DDS_I7[15:0],TX_DDS_Q7[15:0]}	)	// output wire [31 : 0] m_axis_data_tdata
);	



	
endmodule
