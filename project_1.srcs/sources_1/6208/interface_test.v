module interface_test (
//rst/clk
    input                                clk_50m               ,  
    input                                rst_50m               ,  

//TRIG Interface        
    output                               TRIG_DIR              ,   //F9-1.8    //1, a->b; 0, b->a
    output                               TRIG_DATA             ,   //D9-1.8    //port A

//LED Interface           
    output                               RFSOC_LED0            ,  
    output                               RFSOC_LED1            ,

//VU_RESETN     
    output                               vu0_resetn            , 
    output                               vu1_resetn            , 

//VPX_1V8_GA Interface        
    input  [5:0]                       VPX_1V8_GA            ,  

//LVDS Interface        
    input [7:0]                          P6_LVDS_P             , 
    input [7:0]                          P6_LVDS_N             ,

//io Interface        
    input [17:0]                         VU9P0IO               , 
    input [17:0]                         VU9P1IO             
);
    reg                     pulse_sig                ;
//trig
    assign                  TRIG_DIR     =   'd1     ;
    (* DONT_TOUCH = "yes" *) assign                  TRIG_DATA    = pulse_sig ;
//RFSOC_LED x 2
    assign                  RFSOC_LED0   =   'd1     ;
    assign                  RFSOC_LED1   =   'd1     ;
    assign                  vu0_resetn   =   'd1     ;
    assign                  vu1_resetn   =   'd1     ;
//lvds 
always @(posedge clk_50m) begin
    pulse_sig               <=       ~pulse_sig      ; 
end
/*
IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst1 (
    .O  (P6_LVDS_1 ),  // Buffer output
    .I  (P6_LVDS_P[0]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[0]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst2 (
    .O  (P6_LVDS_2 ),  // Buffer output
    .I  (P6_LVDS_P[1]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[1]) // Diff_n buffer input (connect directly to top-level port)
 );

IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst3 (
    .O  (P6_LVDS_3 ),  // Buffer output
    .I  (P6_LVDS_P[2]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[2]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst4 (
    .O  (P6_LVDS_4 ),  // Buffer output
    .I  (P6_LVDS_P[3]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[3]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst5 (
    .O  (P6_LVDS_5 ),  // Buffer output
    .I  (P6_LVDS_P[4]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[4]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst6 (
    .O  (P6_LVDS_6 ),  // Buffer output
    .I  (P6_LVDS_P[5]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[5]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst7 (
    .O  (P6_LVDS_7 ),  // Buffer output
    .I  (P6_LVDS_P[6]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[6]) // Diff_n buffer input (connect directly to top-level port)
 );

 IBUFDS #(
    .DIFF_TERM("FALSE"),       // Differential Termination
    .IBUF_LOW_PWR("TRUE"),     // Low power="TRUE", Highest performance="TRUE" 
    .IOSTANDARD("DEFAULT")     // Specify the input I/O standard
 ) IBUFDS_inst8 (
    .O  (P6_LVDS_8 ),  // Buffer output
    .I  (P6_LVDS_P[7]),  // Diff_p buffer input (connect directly to top-level port)
    .IB (P6_LVDS_N[7]) // Diff_n buffer input (connect directly to top-level port)
 );

*/



//ila_grneral_test ila_grneral_test_inst (
//	.clk                (clk_50m                    ),  // input wire clk
//	.probe0             ({VPX_1V8_GA0,
//                          VPX_1V8_GA1,
//                          VPX_1V8_GA2,
//                          VPX_1V8_GA3,
//                          VPX_1V8_GA4,
//                          VPX_1V8_GA5}              ),  // input wire [5:0]  probe0  
//	.probe1             (              ),  // input wire [7:0]  probe1 
                          
//	.probe2             (pulse_sig                 ),   // input wire [0:0]  probe2
//	.probe3				(VU9P0IO				   ), // input wire [17:0]  probe3 
//	.probe4				(VU9P1IO				   ) // input wire [17:0]  probe4
//);
endmodule