module Jam (
    input                       clk         ,
    input                       rst         ,
    input                       pect_sel    ,//默认20m 1为500m
    input [4:0]                 jam_sel     ,

    input [15:0]                data_i1     ,//cw干扰的
    input [15:0]                data_q1     ,//cw干扰的
    input [15:0]                data_i2     ,//cw干扰的
    input [15:0]                data_q2     , //cw干扰的

    output logic [15:0]         jam_data_i1 ,
    output logic [15:0]         jam_data_q1 ,
    output logic [15:0]         jam_data_i2 ,
    output logic [15:0]         jam_data_q2 
);
    wire aresetn;
    assign aresetn=~rst;

reg s_axis_config_tvalid;

always_ff @( posedge clk ) begin  
    s_axis_config_tvalid<= ~rst;
end
logic [31:0]pect_fr[7:0] ;
logic [31:0]pect_ph1[7:0] ;
logic [31:0]pect_ph2[7:0] ;
logic signed [15:0]dds_jam1_i1[7:0]; 
logic signed [15:0]dds_jam1_i2[7:0];
logic signed [15:0]dds_jam1_q1[7:0];
logic signed [15:0]dds_jam1_q2[7:0];
logic signed [18:0]sum_i1_1[3:0];
logic signed [18:0]sum_i2_1[3:0];
logic signed [18:0]sum_q1_1[3:0];
logic signed [18:0]sum_q2_1[3:0];

logic signed [18:0]sum_i1_2[1:0];
logic signed [18:0]sum_i2_2[1:0];
logic signed [18:0]sum_q1_2[1:0];
logic signed [18:0]sum_q2_2[1:0];

logic signed [18:0]sum_i1_3;
logic signed [18:0]sum_i2_3;
logic signed [18:0]sum_q1_3;
logic signed [18:0]sum_q2_3;
logic m_axis_data_tvalid;

always_comb begin  
    pect_ph2[0]=pect_sel? 223696213+3*447392426                   :
    8947848*7;// 
    pect_ph2[1]=pect_sel? 223696213+2*447392426                   :
    8947848*5;
    pect_ph2[2]=pect_sel? 223696213+ 447392426                    :
    8947848*3;
    pect_ph2[3]=pect_sel? 223696213                               :
    8947848;//-31.25m
    pect_ph2[4]=pect_sel? 32'hffffffff-223696213                  :
    32'hffffffff-8947848;
    pect_ph2[5]=pect_sel? 32'hffffffff-(223696213+ 447392426)     :
    32'hffffffff-8947848*3;
    pect_ph2[6]=pect_sel? 32'hffffffff-(223696213+ 2*447392426)   :
    32'hffffffff-8947848*5;
    pect_ph2[7]=pect_sel? 32'hffffffff-(223696213+ 3*447392426)   :
    32'hffffffff-8947848*7;//250m



end
///书状谱（均匀
genvar JAM8;
generate
    for(JAM8=0;JAM8<8;JAM8=JAM8+1)begin : DDS8
        always_comb begin  
            pect_fr[JAM8]=pect_ph2[JAM8]<<1;
            pect_ph1[JAM8]=0;
        end
        


        dds_jam dds_jam_11 (
        .aclk(clk),                                  // input wire aclk
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(1'b1),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {pect_ph1[JAM8],pect_fr[JAM8]}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid( ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_jam1_q1[JAM8],dds_jam1_i1[JAM8]})        // output wire [31 : 0] m_axis_data_tdata
        );

        dds_jam dds_jam_12 (
        .aclk(clk),                                  // input wire aclk

        
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(1'b1),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {pect_ph2[JAM8],pect_fr[JAM8]}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid( ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_jam1_q2[JAM8],dds_jam1_i2[JAM8]})        // output wire [31 : 0] m_axis_data_tdata
        );






    end

endgenerate
always_ff @( posedge clk ) begin  
    sum_i1_1[0]<=dds_jam1_i1[0]+dds_jam1_i1[1];
    sum_i1_1[1]<=dds_jam1_i1[2]+dds_jam1_i1[3];
    sum_i1_1[2]<=dds_jam1_i1[4]+dds_jam1_i1[5];
    sum_i1_1[3]<=dds_jam1_i1[6]+dds_jam1_i1[7];

    sum_i1_2[0]<=sum_i1_1[0]+sum_i1_1[1];
    sum_i1_2[1]<=sum_i1_1[2]+sum_i1_1[3];

    sum_i1_3<=sum_i1_2[0]+sum_i1_2[1];
////////////
    sum_q1_1[0]<=dds_jam1_q1[0]+dds_jam1_q1[1];
    sum_q1_1[1]<=dds_jam1_q1[2]+dds_jam1_q1[3];
    sum_q1_1[2]<=dds_jam1_q1[4]+dds_jam1_q1[5];
    sum_q1_1[3]<=dds_jam1_q1[6]+dds_jam1_q1[7];

    sum_q1_2[0]<=sum_q1_1[0]+sum_q1_1[1];
    sum_q1_2[1]<=sum_q1_1[2]+sum_q1_1[3];
    sum_q1_3<=sum_q1_2[0]+sum_q1_2[1];

//////////
    sum_i2_1[0]<=dds_jam1_i2[0]+dds_jam1_i2[1];
    sum_i2_1[1]<=dds_jam1_i2[2]+dds_jam1_i2[3];
    sum_i2_1[2]<=dds_jam1_i2[4]+dds_jam1_i2[5];
    sum_i2_1[3]<=dds_jam1_i2[6]+dds_jam1_i2[7];

    sum_i2_2[0]<=sum_i2_1[0]+sum_i2_1[1];
    sum_i2_2[1]<=sum_i2_1[2]+sum_i2_1[3];

    sum_i2_3<=sum_i2_2[0]+sum_i2_2[1];
    ////////
    sum_q2_1[0]<=dds_jam1_q2[0]+dds_jam1_q2[1];
    sum_q2_1[1]<=dds_jam1_q2[2]+dds_jam1_q2[3];
    sum_q2_1[2]<=dds_jam1_q2[4]+dds_jam1_q2[5];
    sum_q2_1[3]<=dds_jam1_q2[6]+dds_jam1_q2[7];

    sum_q2_2[0]<=sum_q2_1[0]+sum_q2_1[1];
    sum_q2_2[1]<=sum_q2_1[2]+sum_q2_1[3];

    sum_q2_3<=sum_q2_2[0]+sum_q2_2[1];


end

//脉冲
logic [31:0]pulse_fr1,pulse_fr2,pulse_ph1,pulse_ph2;
logic [15:0]dds_pulse_i1,dds_pulse_i2,dds_pulse_q1,dds_pulse_q2;

logic pulse_aclken;
logic [31:0]cnt_v;
logic [31:0]cnt_num=32'd100000000;//32'd100000000;



always_comb begin  
    pulse_ph2=1789569706/2;//250
    pulse_ph1=0;
    pulse_fr1=pulse_ph2<<1;
    pulse_fr2=pulse_ph2<<1;
end

always @(posedge clk) begin
    if(rst)
        cnt_v<=0;
    else if(cnt_v>=cnt_num)
        cnt_v<=0;
    else 
        cnt_v<=cnt_v+1;
end
logic [8:0]pulse_tvalid;
always@(posedge clk)pulse_tvalid<={pulse_tvalid,pulse_aclken};
assign pulse_aclken=(cnt_v>=cnt_num[31:1]);
 dds_jam dds_pulse_11 (
        .aclk(clk),                                  // input wire aclk
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(pulse_aclken),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {pulse_ph1,pulse_fr1}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid(  ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_pulse_q1 ,dds_pulse_i1 })        // output wire [31 : 0] m_axis_data_tdata
        );

        dds_jam dds_pulse_12 (
        .aclk(clk),                                  // input wire aclk
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(pulse_aclken),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {pulse_ph2,pulse_fr2}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid( ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_pulse_q2 ,dds_pulse_i2 })        // output wire [31 : 0] m_axis_data_tdata
        );



//扫贫

logic [31:0]sweep_fr;
logic signed[31:0]sweep_ph1,sweep_ph2;
logic [15:0]dds_sweep_i1,dds_sweep_q1,dds_sweep_i2,dds_sweep_q2;
always_comb begin  
    sweep_ph1=0;
    sweep_fr=sweep_ph2<<1;
end
 dds_jam dds_sweep_11 (
        .aclk(clk),                                  // input wire aclk
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(1'b1),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {sweep_ph1,sweep_fr}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid( ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_sweep_q1 ,dds_sweep_i1 })        // output wire [31 : 0] m_axis_data_tdata
        );

        dds_jam dds_sweep_12 (
        .aclk(clk),                                  // input wire aclk
        .aresetn(aresetn),                            // input wire aresetn
        .aclken(1'b1),
        .s_axis_config_tvalid(s_axis_config_tvalid),  // input wire s_axis_config_tvalid
        .s_axis_config_tdata( {sweep_ph2,sweep_fr}),    // input wire [63 : 0] s_axis_config_tdata
        .m_axis_data_tvalid( ),      // output wire m_axis_data_tvalid
        .m_axis_data_tdata({dds_sweep_q2 ,dds_sweep_i2 })        // output wire [31 : 0] m_axis_data_tdata
        );

logic [31:0]fr_st=32'hffffffff-1789569706;
logic [31:0]cnt_sweep;
logic signed[31:0]sweep_end=1789569706;
logic signed [31:0]add_per=32'd71582;//32'd71582;
localparam sweep_per = 32'd1000000-1;//1000000-1
always @(posedge clk) begin
    if(rst)
        cnt_sweep<=0;
    else if(cnt_sweep==sweep_per)
        cnt_sweep<=0;
    else
        cnt_sweep<=cnt_sweep+1;
end
always_ff @( posedge clk ) begin  
    if(rst)
        sweep_ph2<=fr_st;
    else if(sweep_ph2>=sweep_end)
        sweep_ph2<=fr_st;
    else if(cnt_sweep==sweep_per)
        sweep_ph2<=sweep_ph2+add_per;
end



always_ff @( posedge clk ) begin  
    case(jam_sel)
        5'd1:begin//cw or hop
            jam_data_i1<=data_i1;
            jam_data_q1<=data_q1;
            jam_data_i2<=data_i2;
            jam_data_q2<=data_q2;
        end
        5'd2,5'd5:begin// 8
            jam_data_i1<=sum_i1_3[15+3:0+3];
            jam_data_q1<=sum_q1_3[15+3:0+3];
            jam_data_i2<=sum_i2_3[15+3:0+3];
            jam_data_q2<=sum_q2_3[15+3:0+3];
        end
        5'd3:begin// 脉冲
            jam_data_i1<=  pulse_tvalid[8]? dds_pulse_i1 :'d0;
            jam_data_q1<=  pulse_tvalid[8]? dds_pulse_q1 :'d0;
            jam_data_i2<=  pulse_tvalid[8]? dds_pulse_i2 :'d0;
            jam_data_q2<=  pulse_tvalid[8]? dds_pulse_q2 :'d0;
        end
        5'd4:begin// 
            jam_data_i1<=dds_sweep_i1 ;
            jam_data_q1<=dds_sweep_q1 ;
            jam_data_i2<=dds_sweep_i2 ;
            jam_data_q2<=dds_sweep_q2 ;
        end

        default:begin
            jam_data_i1<=0;
            jam_data_q1<=0;
            jam_data_i2<=0;
            jam_data_q2<=0;
end
    endcase

end



// ila_jam ila_jam (
// 	.clk(clk), // input wire clk


// 	.probe0(
//         {
//             jam_data_i1,
//             jam_data_q1,
//             jam_data_i2,
//             jam_data_q2
//         }
//     ) // input wire [63:0] probe0
// );
vio_jam vio_jam (
  .clk(clk),              // input wire clk
  .probe_in0(jam_sel),  // input wire [4 : 0] probe_in0
  .probe_in1(pect_sel)  // input wire [0 : 0] probe_in1
);





















endmodule