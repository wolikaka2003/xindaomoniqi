`timescale 1ns/100ps

//???????????????? ??????

module reg_cdc_top 
#(
//====================================================================//
//--------------------------- ??????? -------------------------------//
//====================================================================//
    parameter           LOCALBUS_ADDR   = 32,
    parameter           MK          = "true",   // mark_debug & keep_true
    parameter           TEST_SEC    = 1'b1      // test area effetive or not
)
(
    input                               rst1            ,
    input                               clk             ,//????????
    input                               local_rst       ,
    input                               local_clk       ,
    input                               local_wrcs      ,//high active
    input                               local_wren      ,// §Õ????????????????? ?????????????????????
    input       [LOCALBUS_ADDR-1:0]     local_wradd     ,
    input       [31:0]                  local_wrdat     ,
    //input                               local_rdcs      ,
    //input                               local_rden      ,
    //input       [LOCALBUS_ADDR-1:0]     local_rdadd     ,
    //output reg  [31:0]                  local_rddat = 0 ,
    //output reg                          local_rdvad = 0  ,

    // output wire                           local_wren_o               ,
    // output wire        [LOCALBUS_ADDR-1:0]local_wradd_o              ,
    // output wire        [  31:0]           local_wrdat_o               ,
    if_user_reg.m1 reg1,reg2,reg3,reg4


);
wire                           local_wren_o               ;
wire        [LOCALBUS_ADDR-1:0]local_wradd_o              ;
wire        [  31:0]           local_wrdat_o              ;

//????§Ý?vio????????
logic [31:0]vio_para_addr;
logic [31:0]vio_para_data;
logic       vio_para_valid0;
logic vio_para_valid_d;
logic vio_para_valid;
logic [1:0]vio_para_switch;//1 is vio ctrl; 0 is user
always_ff@(posedge local_clk)vio_para_valid_d<=vio_para_valid0;
assign vio_para_valid= (~vio_para_valid_d)&vio_para_valid0;

vio_Para_sets vio_Para_sets (
  .clk(local_clk),                // input wire clk
  .probe_in0(vio_para_switch),
   .probe_in1(cnt_o),
  .probe_out0(vio_para_addr),  // output wire [31 : 0] probe_out0
  .probe_out1(vio_para_data),  // output wire [31 : 0] probe_out1
  .probe_out2(vio_para_valid0),  // output wire [0 : 0] probe_out2
  .probe_out3(vio_para_switch)
);

logic local_wrcs1;
logic local_wren1;
logic [LOCALBUS_ADDR-1:0]local_wradd1;
logic [31:0]local_wrdat1;

logic [31:0]addr1;
logic [31:0]data1;
logic valid1;
logic  [15:0]cnt_o;
para_ini_rom u_para_ini_rom(
    .clk         (local_clk       )  ,
    .rst         (local_rst  |   rst1  )  ,
    .vio_switch  ( vio_para_switch[1])  ,//?????????rom????????
    .addr1       (addr1     )  ,
    .data1       (data1     )  ,
    .valid1      (valid1    )  ,
    .cnt_o(cnt_o)


);



always_comb begin 
    case(vio_para_switch) 
    2'd1:begin
        local_wren1 =  vio_para_valid  ;
        local_wrcs1 =  1'b1            ;
        local_wradd1=  vio_para_addr   ;
        local_wrdat1=  vio_para_data   ;
    end
    2'd2:begin
        local_wren1 = valid1;
        local_wrcs1 = 1'b1;
        local_wradd1= addr1;
        local_wrdat1= data1;

    end
    default:begin
        local_wren1 =local_wren  ;
        local_wrcs1 =local_wrcs  ;
        local_wradd1=local_wradd ;
        local_wrdat1=local_wrdat ;
    end
    endcase
end
cdc_2adc 
#(
    .LOCALBUS_ADDR(LOCALBUS_ADDR),
    .MK(MK),
    .TEST_SEC(TEST_SEC)
)
u_cdc_2adc(

.rst1           ( rst1        )    ,
.clk            ( clk         )    ,
.local_rst      ( local_rst   )    ,
.local_clk      ( local_clk   )    ,
.local_wrcs     ( local_wrcs1  )    ,
.local_wren     ( local_wren1  )    ,
.local_wradd    ( local_wradd1 )    ,
.local_wrdat    ( local_wrdat1 )    ,

.local_wren_o               (local_wren_o   )            ,
.local_wradd_o              (local_wradd_o  )            ,
.local_wrdat_o              (local_wrdat_o  )             



);
//????????  ???? DONT TOUCH
(*DONT_TOUCH="yes"*)logic local_wren_o_2;
(*DONT_TOUCH="yes"*)logic local_wren_o_3;
(*DONT_TOUCH="yes"*)logic local_wren_o_4;
(*DONT_TOUCH="yes"*)logic [LOCALBUS_ADDR-1:0]local_wradd_o_2;
(*DONT_TOUCH="yes"*)logic [LOCALBUS_ADDR-1:0]local_wradd_o_3;
(*DONT_TOUCH="yes"*)logic [LOCALBUS_ADDR-1:0]local_wradd_o_4;
(*DONT_TOUCH="yes"*)logic [31:0]local_wrdat_o_2;
(*DONT_TOUCH="yes"*)logic [31:0]local_wrdat_o_3;
(*DONT_TOUCH="yes"*)logic [31:0]local_wrdat_o_4;
(*DONT_TOUCH="yes"*)logic [31:0]local_wrdat_o_1;
(*DONT_TOUCH="yes"*)logic  [LOCALBUS_ADDR-1:0]local_wradd_o_1;
(*DONT_TOUCH="yes"*)logic  local_wren_o_1;

always @(posedge clk) begin
    local_wrdat_o_2<=local_wrdat_o;
    local_wrdat_o_3<=local_wrdat_o;
    local_wrdat_o_4<=local_wrdat_o;
    local_wrdat_o_1<=local_wrdat_o;

    local_wradd_o_1<=local_wradd_o;
    local_wren_o_1<=local_wren_o;
end

always_ff@(posedge clk)begin
    if(rst1)begin
        local_wren_o_2<=0;
        local_wradd_o_2<=0;
    end
    else if((local_wradd_o>1023& local_wradd_o<=1023+1024) &local_wren_o)begin
        local_wren_o_2<=1;
        local_wradd_o_2<=local_wradd_o-1024;
    end
    else 
        local_wren_o_2<=0;
end

always_ff@(posedge clk)begin
    if(rst1)begin
        local_wren_o_3<=0;
        local_wradd_o_3<=0;
    end
    else if((local_wradd_o>1023+1024& local_wradd_o<=1023+1024+1024) &local_wren_o)begin
        local_wren_o_3<=1;
        local_wradd_o_3<=local_wradd_o-1024-1024;
    end
    else 
        local_wren_o_3<=0;
end

always_ff@(posedge clk)begin
    if(rst1)begin
        local_wren_o_4<=0;
        local_wradd_o_4<=0;
    end
    else if((local_wradd_o>1023+1024+1024& local_wradd_o<=1023+1024+1024+1024) &local_wren_o)begin
        local_wren_o_4<=1;
        local_wradd_o_4<=local_wradd_o-1024-1024-1024;
    end
    else 
        local_wren_o_4<=0;
end

parameter REG_NUM = 1024;//
reg [31:0]write_regs[0:REG_NUM-1];
integer i;
always_ff @( posedge clk ) begin  
    if(rst1)
        for(i=0;i<REG_NUM;i=i+1)
            reg1.write_reg1[i]<=0;
    else if(local_wren_o_1&local_wradd_o_1<1024)
        reg1.write_reg1[local_wradd_o_1]<=local_wrdat_o_1;

end
always_ff @( posedge clk ) begin  
    if(rst1)
        for(i=0;i<REG_NUM;i=i+1)
            reg2.write_reg1[i]<=0;
    else if(local_wren_o_2 )
        reg2.write_reg1[local_wradd_o_2]<=local_wrdat_o_2;

end
always_ff @( posedge clk ) begin  
    if(rst1)
        for(i=0;i<REG_NUM;i=i+1)
            reg3.write_reg1[i]<=0;
    else if(local_wren_o_3 )
        reg3.write_reg1[local_wradd_o_3]<=local_wrdat_o_3;

end

always_ff @( posedge clk ) begin  
    if(rst1)
        for(i=0;i<REG_NUM;i=i+1)
            reg4.write_reg1[i]<=0;
    else if(local_wren_o_4 )
        reg4.write_reg1[local_wradd_o_4]<=local_wrdat_o_4;

end

// always_comb begin  
//     reg1.write_reg1[0]=write_regs[0];
// end


ila_regswitch ila_regswitch (
	.clk(clk), // input wire clk


	.probe0(
        {
            local_wradd_o,
            local_wren_o,
            local_wrdat_o
        }
    ), // input wire [64:0]  probe0  
	.probe1(
        {   
            local_wrdat_o_4,
            local_wradd_o_4,
            local_wren_o_4
        }
    ) // input wire [64:0]  probe1
);








endmodule //reg_cdc_top