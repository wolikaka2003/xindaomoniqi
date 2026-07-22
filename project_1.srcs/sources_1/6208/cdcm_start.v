module cdcm_start
# (
    parameter REG_LEN       = 32                                ,
    parameter REG_NUM       = 22                                ,
    parameter CLK_DIV       =  5                                ,
    parameter CLK_EDGE      = "Center"                          , //sdio relative to sclk
    parameter YES           = 1'b1                              ,
    parameter NO            = 1'b0                              ,
    parameter HIGH          = 1'b1                              ,
    parameter LOW           = 1'b0                              ,
    parameter ADDR_LEN      = REG_LEN - 16                      ,
    parameter ready_st      = 2'b01                             ,
    parameter next_state    = 2'b10                             ,
    parameter DIV_N         = CLK_DIV/2 - 1                     
)
 (
    rst_in                                                      ,
    clk_in                                                      ,

    sen                                                         ,
    sclk                                                        ,
    sdo                                                         ,
    sdio                                                        ,
    link_sda                                                    , 

    cfg_down                                                    ,
    mdsl                                                        ,

    hand_mode                                                   ,
    data_load                                                   ,
    data_in                                                     ,
    data_out                                            
);
    input                                  rst_in               ;
    input                                  clk_in               ;

    input                                  sdo                  ;
    output                                 sdio                 ;
    output                                 sen                  ;
    output                                 sclk                 ;
    output                                 link_sda             ;

    output                                 cfg_down             ;
    input         [1:0]                    mdsl                 ; //clock mode select

    input                                  hand_mode            ;
    input                                  data_load            ;

    input        [REG_LEN-1 : 0]           data_in              ;
    output       [REG_LEN-1 : 0]           data_out             ;

    reg                                    cfg_down             ;
    reg [REG_LEN - 1 : 0] cdcm6208_cfg_rom [3*REG_NUM - 1 : 0]  ;
    
    initial begin
    cdcm6208_cfg_rom [00]           =           32'h0000_01B1   ;
    cdcm6208_cfg_rom [01]           =           32'h0001_0000   ;
    cdcm6208_cfg_rom [02]           =           32'h0002_0018   ;
    cdcm6208_cfg_rom [03]           =           32'h0003_00B4   ; 
    //0000_0000_1011_0000 ,bit6 (0, reset/1, normal) ,bit7 (0, status0 disable/1, status0 enable)
    cdcm6208_cfg_rom [04]           =           32'h0004_20B7   ;
    //For primary clock input testing, use R4[13:12] = 10
    cdcm6208_cfg_rom [05]           =           32'h0005_0023   ;
    cdcm6208_cfg_rom [06]           =           32'h0006_0003   ;
    cdcm6208_cfg_rom [07]           =           32'h0007_0023   ;
    cdcm6208_cfg_rom [08]           =           32'h0008_0003   ;
    cdcm6208_cfg_rom [09]           =           32'h0009_0203   ;
    cdcm6208_cfg_rom [10]           =           32'h000A_0022   ;
    cdcm6208_cfg_rom [11]           =           32'h000B_0000   ;
    cdcm6208_cfg_rom [12]           =           32'h000C_0203   ;
    cdcm6208_cfg_rom [13]           =           32'h000D_0022   ;
    cdcm6208_cfg_rom [14]           =           32'h000E_0000   ;
    cdcm6208_cfg_rom [15]           =           32'h000F_0003   ;
    cdcm6208_cfg_rom [16]           =           32'h0010_0040   ;
    cdcm6208_cfg_rom [17]           =           32'h0011_0000   ;
    cdcm6208_cfg_rom [18]           =           32'h0012_0003   ;
    cdcm6208_cfg_rom [19]           =           32'h0013_0040   ;
    cdcm6208_cfg_rom [20]           =           32'h0014_0000   ;
    cdcm6208_cfg_rom [21]           =           32'h0003_00F0   ; //0000_0000_0100_0000

    cdcm6208_cfg_rom [22]           =           32'h0000_01B1   ;
    cdcm6208_cfg_rom [23]           =           32'h0001_000C   ;
    cdcm6208_cfg_rom [24]           =           32'h0002_007C   ;
    cdcm6208_cfg_rom [25]           =           32'h0003_00F0   ;
    cdcm6208_cfg_rom [26]           =           32'h0004_00AC   ;
    cdcm6208_cfg_rom [27]           =           32'h0005_0022   ;
    cdcm6208_cfg_rom [28]           =           32'h0006_0004   ;
    cdcm6208_cfg_rom [29]           =           32'h0007_0122   ;
    cdcm6208_cfg_rom [30]           =           32'h0008_0004   ;
    cdcm6208_cfg_rom [31]           =           32'h0009_0202   ;
    cdcm6208_cfg_rom [32]           =           32'h000A_0022   ;
    cdcm6208_cfg_rom [33]           =           32'h000B_0000   ;
    cdcm6208_cfg_rom [34]           =           32'h000C_0202   ;
    cdcm6208_cfg_rom [35]           =           32'h000D_0022   ;
    cdcm6208_cfg_rom [36]           =           32'h000E_0000   ;
    cdcm6208_cfg_rom [37]           =           32'h000F_0002   ;
    cdcm6208_cfg_rom [38]           =           32'h0010_0040   ;
    cdcm6208_cfg_rom [39]           =           32'h0011_0000   ;
    cdcm6208_cfg_rom [40]           =           32'h0012_0002   ;
    cdcm6208_cfg_rom [41]           =           32'h0013_0040   ;
    cdcm6208_cfg_rom [42]           =           32'h0014_0000   ;
    cdcm6208_cfg_rom [43]           =           32'h0003_10F0   ;
    cdcm6208_cfg_rom [44]           =           32'h0003_04F0   ;
    cdcm6208_cfg_rom [45]           =           32'h0003_01B1   ;
    cdcm6208_cfg_rom [46]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [47]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [48]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [49]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [50]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [51]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [52]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [53]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [54]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [55]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [56]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [57]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [58]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [59]           =           32'h0000_0000   ;
    cdcm6208_cfg_rom [60]           =           32'h0000_0000   ;
    end

    reg         [9      :0]                     shift_counter   ;
    reg         [REG_LEN:0]                        shift_buff   ;
    //parameter for task    
    reg                                                  cs_n   ;
    reg                                               write_n   ;
    reg                                              link_sda   ;
    reg                                          shift_button   ;
    wire                                            shift_sta   ;
    wire                                             shift_en   ;

    //continuous sclk
    reg [9:0]  div_cnt                                          ;
    reg         sclk_c                                          ;
    
    reg [1:0] shift_state; 
    assign shift_sta = sclk_c & (div_cnt == DIV_N);
    generate
        if(CLK_EDGE == "Center")
            assign shift_en = !sclk_c & (div_cnt == DIV_N/2);
            else
                if(CLK_EDGE == "Edge")
                assign shift_en = !sclk_c & (div_cnt == DIV_N);
                else
                assign shift_en = !sclk_c & (div_cnt == DIV_N/2);
    endgenerate

    always @(negedge clk_in or posedge rst_in) begin
        if(rst_in)
        begin
            sclk_c <= 0;
            div_cnt <= 0;
        end
        else if(div_cnt == DIV_N)
            begin
                sclk_c <= ~sclk_c;
                div_cnt <=      0;                
            end
            else
                begin
                    div_cnt <= div_cnt + 1'b1;                     
                end
    end

    reg                   sclk_en;
    always @(negedge clk_in) begin
        sclk_en <= !cs_n;    
    end
    
    wire sen ;
    wire sclk;
    wire sdio;

    assign sen = cs_n;
    assign sclk =  (sclk_en)? sclk_c : 1'b0;
    assign sdio =  (link_sda)? shift_buff [REG_LEN]: 1'b0;

    //hand mode
    reg         [REG_LEN -  1 :0 ] data_out;   
    reg         [ADDR_LEN - 2 :0]  addr_reg;   

    always @(posedge clk_in) begin
        if(hand_mode)
        begin
            if(write_n && shift_button)
            data_out <= {1'b0, addr_reg, shift_buff[REG_LEN-ADDR_LEN -1 : 0]};
            else
            data_out <= data_out;
        end
        else
            data_out <= 0;
    end

    //read rom
    reg [9:0]                           main_cnt  = 0 ;
    reg [9:0]                           bias_addr = 0 ;
    reg [REG_LEN - 1 : 0]               current_reg   ;

        always @(mdsl) begin
            case (mdsl)
                2'b00:   bias_addr = 0        ; 
                2'b01:   bias_addr = REG_NUM  ; 
                2'b10:   bias_addr = 2*REG_NUM; 
                2'b11:   bias_addr = 0        ; 
            endcase   
        end

        always @(posedge clk_in or posedge rst_in) begin
            if(rst_in)
            current_reg <= cdcm6208_cfg_rom [0];
            else
            current_reg <= cdcm6208_cfg_rom [main_cnt + bias_addr];
        end

        always @(posedge clk_in or posedge rst_in) begin
         if(rst_in)
         begin
            link_sda <= NO;
            cs_n     <= HIGH;

            shift_state <= ready_st;
            shift_counter <= 0;

            main_cnt <= 0;
            shift_button <= HIGH;
            cfg_down <= NO;
         end
        else
            case(hand_mode)
            YES:
            if(data_load)
            begin
                link_sda <= NO;
                cs_n     <= HIGH;

                shift_state <= ready_st;
                shift_counter <= 0;

                shift_button <= LOW;
                {write_n,addr_reg}  <= data_in[REG_LEN -1:REG_LEN - ADDR_LEN] ;
            end
            else
                if(!shift_button)
                 shiftout_shiftin;
            NO:
             if(main_cnt <= REG_NUM)begin
                if(!shift_button)
                shiftout_shiftin;     
                else
                    begin
                        shift_button <= LOW;
                        main_cnt     <= main_cnt + 1'b1;
                        write_n      <= current_reg[REG_LEN -1];
                        shift_buff[REG_LEN -1:0] <= current_reg;
                    end 
                end
            else
                    cfg_down <= YES;
            endcase

        end

        task shiftout_shiftin;
        if(shift_counter < ADDR_LEN)
            case(shift_state)
            ready_st:
                if(shift_sta)
                begin
                    cs_n <= LOW;
                    shift_state <= next_state;
                end
            next_state:
                if(shift_en)
                begin
                    link_sda <= YES;
                    shift_counter <= shift_counter + 1'b1;
                    shift_buff <= shift_buff << 1        ;
                end
            endcase
            else
            if(shift_counter <= REG_LEN)
            case(write_n)
            HIGH:
                if(shift_sta)
                link_sda <= NO;
                else
                    if(shift_en)
                    begin
                        shift_counter <= shift_counter + 1'b1;
                        shift_buff <= shift_buff << 1;
                        shift_buff[0] <= sdo;
                    end
                    else
                        shift_buff <= shift_buff;
            LOW:
                    if(shift_en)
                    begin
                        shift_counter <= shift_counter + 1'b1;
                        shift_buff <= shift_buff << 1;
                    end
            endcase
        else
            if(shift_en)
            begin
                link_sda <= NO;
                cs_n   <= HIGH;
                shift_button <= HIGH;
                shift_counter <= 0;
                shift_state <= ready_st;
            end
        endtask
endmodule