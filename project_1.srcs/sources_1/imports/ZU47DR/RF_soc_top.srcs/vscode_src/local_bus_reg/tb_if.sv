
`timescale 1ns/100ps


module tb_if (
     
);
reg rst1=1;
reg clk=1;
    
if_user_reg reg1();
(*MARK_DEBUG="true"*)wire  [31:0]reg1_wirte_reg1;
reg_cdc_top u_reg_cdc_top(
    rst1      ,
     clk      ,
     rst1     ,
     clk     ,
      1'b1    ,
       clk   ,
      'd0    ,
      'd0    ,

                 clk           ,
                 'd0           ,
                 'd0            ,


reg1



);


assign reg1_wirte_reg1=reg1.write_reg1;






endmodule





