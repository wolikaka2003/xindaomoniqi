module cdcm6208_cfg_top(
    input                         rst           ,
    input                         clk           , //clk_50M
    input       [1:0]             mdsl          ,
    output                        spi_csn       ,
    output                        spi_sclk      ,
    output                        spi_mosi      ,
    input                         spi_miso      ,
    output                        cdcm_pdn      ,
    output                        cdcm_syncn    ,
    output                        cdcm_rstn     ,
    output                        cdcm_ref_sel  ,
    input        [1:0]            pll_status      
);

    assign      cdcm_pdn        =    'd1         ;
    assign      cdcm_syncn      =    'd1         ;
    assign      cdcm_rstn       =    'd1         ;
    assign      cdcm_ref_sel    =    'd1         ;

    reg                           spi_csn_o  = 0 ;
    reg                           spi_sclk_o = 0 ;
    reg                           spi_mosi_o = 0 ;
    wire                          spi_csn_i      ;
    wire                          spi_sclk_i     ;
    wire                          spi_mosi_i     ;
    wire                          pll_reset_n    ;
    wire                          pll_sync_n     ;
    reg   [1:0]                   pll_cfg_status ; 
    reg   [1:0]                   mdsl_r         ;
    reg                           rst_i = 1      ;               
    reg   [7:0]                   rst_cnt = 0    ;  
    wire                          cdcm6208_cfgd  ;
    wire                          hand_mode      ;
    wire                          data_load      ;
    wire  [31:0]                  data_in        ;
    wire  [31:0]                  data_out       ;


    always @(posedge clk) begin
        mdsl_r <= mdsl ;
    end

    always @(posedge clk) begin
        if(rst | (mdsl_r != mdsl)) rst_cnt <= 0;
        else if(rst_cnt == 200) rst_cnt <= rst_cnt;
        else rst_cnt <= rst_cnt + 1'b1;
    end

    always @(posedge clk) begin
        rst_i <= (rst_cnt < 190);  
    end

cdcm_start
# (
    .CLK_DIV             (9'd100        )
    ) u_cdcm_start
 (
    .rst_in              (rst_i         ),
    .clk_in              (clk           ),
    .sen                 (spi_csn_i     ),
    .sclk                (spi_sclk_i    ),
    .sdo                 (spi_miso      ),
    .sdio                (spi_mosi_i    ),
    .cfg_down            (cdcm6208_cfgd ),
    .link_sda            (              ),
    .hand_mode           (hand_mode     ),
    .data_load           (data_load     ),
    .data_in             (data_in       ),
    .data_out            (data_out      ),
    .mdsl                (mdsl          )
);

    always @(posedge clk) begin
        spi_csn_o  <=  spi_csn_i | pll_status[0];
        spi_sclk_o <= spi_sclk_i | pll_status[0];
        spi_mosi_o <= spi_mosi_i | pll_status[0]; 
    end

    assign  spi_csn   =  spi_csn_o              ;
    assign  spi_sclk  = spi_sclk_o              ;
    assign  spi_mosi  = spi_mosi_o              ;
    
    always @(posedge clk) begin
        if(rst)
        pll_cfg_status[0] <= 0;
        else if((pll_status[0] == 1'b1) & cdcm6208_cfgd)
        pll_cfg_status[0] <= 1;  
        else
        pll_cfg_status[0] <= 0;
    end
    
    always @(posedge clk) begin
        pll_cfg_status[1] <= pll_status[1]; 
    end
    
    assign pll_sync_n  = cdcm6208_cfgd;
    assign pll_reset_n = cdcm6208_cfgd;
    // assign              pll_sel = 1'b1;

endmodule