`timescale 1ns/1ps

module aj23_top (
     input logic        clk         ,
     input logic        rst         ,
     input logic[63:0]  data_in1    ,
     input logic[63:0]  data_in2    ,//信号
     output logic [63:0]data_out1   ,
     output logic [63:0]data_out2   ,
     output logic [63:0]data_out3   ,//合路
     input logic[11:0]  amp_path1   ,
     input logic[11:0]  amp_path2   ,
     input logic[11:0]  amp_path3   ,
     input logic[11:0] amp_path4
);

logic[16:0]add_data_i1;
logic[16:0]add_data_i2;
logic[16:0]add_data_q1;
logic[16:0]add_data_q2;

logic [15:0]dout_i1_1;
logic [15:0]dout_i2_1;
logic [15:0]dout_q1_1;
logic [15:0]dout_q2_1;
logic [15:0]dout_i1_2;
logic [15:0]dout_i2_2;
logic [15:0]dout_q1_2;
logic [15:0]dout_q2_2;
logic [15:0]dout_i1_3;
logic [15:0]dout_i2_3;
logic [15:0]dout_q1_3;
logic [15:0]dout_q2_3;
logic [15:0]dout_i1_99;
logic [15:0]dout_i2_99;
logic [15:0]dout_q1_99;
logic [15:0]dout_q2_99;
logic [15:0]dout_i1_98;
logic [15:0]dout_i2_98;
logic [15:0]dout_q1_98;
logic [15:0]dout_q2_98;

// always_ff @( posedge  clk) begin  
//     add_data_i1<=data_in1[0+:16]+data_in2[0+:16];
//     add_data_i2<=data_in1[0+16*2 +:16]+data_in2[0+16*2 +:16];
//     add_data_q1<=data_in1[0+16 +:16]+data_in2[0+16 +:16];
//     add_data_q2<=data_in1[0+16*3 +:16]+data_in2[0+16*3 +:16];

// end

always_ff @( posedge  clk) begin  
    add_data_i1<= {dout_i1_98[15],dout_i1_98} + {dout_i1_99[15],dout_i1_99} ;
    add_data_i2<= {dout_i1_98[15],dout_i2_98} + {dout_i1_99[15],dout_i2_99} ;
    add_data_q1<= {dout_i1_98[15],dout_q1_98} + {dout_i1_99[15],dout_q1_99} ;
    add_data_q2<= {dout_i1_98[15],dout_q2_98} + {dout_i1_99[15],dout_q2_99} ;

end



add_power_aj u_add_power_aj1(

.clk                       ( clk      )                  ,
.rst                       ( rst      )                  ,
.amp_path                  ( amp_path1 )                  ,
.delay_i1                  ( data_in2[0+:16] )                  ,
.delay_q1                  ( data_in2[0+16 +:16])                  ,
.delay_i2                  ( data_in2[0+16*2 +:16] )                  ,
.delay_q2                  ( data_in2[0+16*3 +:16])                  ,
.dout_i1                   ( dout_i1_1  )                  ,
.dout_i2                   ( dout_i2_1  )                  ,
.dout_q1                   ( dout_q1_1  )                  ,
.dout_q2                   ( dout_q2_1  )                   

);


add_power_aj u_add_power_aj2(

.clk                       ( clk      )                  ,
.rst                       ( rst      )                  ,
.amp_path                  ( amp_path2 )                  ,
.delay_i1                  (data_in2[0+:16]       )                  ,
.delay_q1                  (data_in2[0+16 +:16]   )                  ,
.delay_i2                  (data_in2[0+16*2 +:16] )                  ,
.delay_q2                  (data_in2[0+16*3 +:16] )                  ,
.dout_i1                   ( dout_i1_2  )                  ,
.dout_i2                   ( dout_i2_2  )                  ,
.dout_q1                   ( dout_q1_2  )                  ,
.dout_q2                   ( dout_q2_2  )                   

);
/////////////////////
add_power_aj u_add_power_aj98(

.clk                       ( clk      )                  ,
.rst                       ( rst      )                  ,
.amp_path                  ( amp_path3 )                  ,
.delay_i1                  (data_in2[0+:16]       )                  ,
.delay_q1                  (data_in2[0+16 +:16]   )                  ,
.delay_i2                  (data_in2[0+16*2 +:16] )                  ,
.delay_q2                  (data_in2[0+16*3 +:16] )                  ,
.dout_i1                   ( dout_i1_98  )                  ,
.dout_i2                   ( dout_i2_98  )                  ,
.dout_q1                   ( dout_q1_98  )                  ,
.dout_q2                   ( dout_q2_98  )                   

);

add_power_aj u_add_power_aj99(

.clk                       ( clk      )                  ,
.rst                       ( rst      )                  ,
.amp_path                  ( amp_path4 )                  ,
.delay_i1                  (data_in1[0+:16]       )                  ,
.delay_q1                  (data_in1[0+16 +:16]   )                  ,
.delay_i2                  (data_in1[0+16*2 +:16] )                  ,
.delay_q2                  (data_in1[0+16*3 +:16] )                  ,
.dout_i1                   ( dout_i1_99  )                  ,
.dout_i2                   ( dout_i2_99  )                  ,
.dout_q1                   ( dout_q1_99  )                  ,
.dout_q2                   ( dout_q2_99  )                   

);

// add_power_aj1 u_add_power_aj13(

// .clk                       ( clk      )                  ,
// .rst                       ( rst      )                  ,
// .amp_path                  ( amp_path3 )                  ,
// .delay_i1                  (  add_data_i1   )                  ,
// .delay_q1                  (  add_data_q1   )                  ,
// .delay_i2                  (  add_data_i2   )                  ,
// .delay_q2                  (  add_data_q2   )                  ,
// .dout_i1                   ( dout_i1_3  )                  ,
// .dout_i2                   ( dout_i2_3  )                  ,
// .dout_q1                   ( dout_q1_3  )                  ,
// .dout_q2                   ( dout_q2_3  )                   

// );



always_comb begin  
    data_out1={dout_q2_1,dout_i2_1,dout_q1_1,dout_i1_1};
    data_out2={dout_q2_2,dout_i2_2,dout_q1_2,dout_i1_2};
    data_out3={add_data_q2[16:1],add_data_i2[16:1],add_data_q1[16:1],add_data_i1[16:1]};
end


endmodule