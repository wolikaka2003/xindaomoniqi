`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/03/06 18:42:19
// Design Name: 
// Module Name: lmk04828_startup_mdsl_dac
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

module lmk04828_startup_mdsl_dac
#(    // register length is 24 bits,register data is 8 bits 
    parameter REG_LEN     = 24,             
    parameter REG_NUM     = 138,        
    parameter CLK_DIV     = 2,         // Fsclk = Fclk_in/CLKDIV
    parameter CLK_EDGE    = "Center"    // sdio relative to sclk:"Center" or "Edge"
    )
(   
    rst_in,
    clk_in,

    sen,
    sclk,
    sdo,
    sdio,
    link_sda,

    cfg_down,
    mdsl,
    
    hand_mode,
    data_load,
    data_in,
    data_out,
    srdy
    );

// Module Port
input                               rst_in;
input                               clk_in;

input                               sdo;
output                              sen;
output                              sclk;
output                              sdio;
output                              link_sda;

output                              cfg_down;
input       [       1     :0]       mdsl;       // CLOCK MODE SELECT

input                               hand_mode;
input                               data_load;
input       [REG_LEN-1    :0]       data_in;
output      [REG_LEN-1    :0]       data_out;
output                              srdy;
reg                                 cfg_down;

//////////////////////////////////////////////////////////////
parameter   YES     = 1'b1,
            NO      = 1'b0;

parameter   HIGH    = 1'b1,
            LOW     = 1'b0;

parameter   ADDR_LEN    = REG_LEN - 8;  
//////////////////////////////////////////////////////////////
// lmk04828 register rom

reg     [REG_LEN-1:0]  lmk04828_cfg_rom  [REG_NUM-1:0];

initial begin
//  LMK04828_CLKIN1_100M_CLKOUT100M_CLKOUT1P5625M
    lmk04828_cfg_rom[000]         = 24'h000090;     
    lmk04828_cfg_rom[001]         = 24'h000010;     
    lmk04828_cfg_rom[002]         = 24'h000200;     
    lmk04828_cfg_rom[003]         = 24'h000306;     
    lmk04828_cfg_rom[004]         = 24'h0004D0;     
    lmk04828_cfg_rom[005]         = 24'h00055B;     
    lmk04828_cfg_rom[006]         = 24'h000600;     
    lmk04828_cfg_rom[007]         = 24'h000C51;     
    lmk04828_cfg_rom[008]         = 24'h000D04;     
    lmk04828_cfg_rom[009]         = 24'h01000A;     
    lmk04828_cfg_rom[010]         = 24'h010155;     
    lmk04828_cfg_rom[011]         = 24'h010255;     
    lmk04828_cfg_rom[012]         = 24'h010300;     
    lmk04828_cfg_rom[013]         = 24'h010402;     
    lmk04828_cfg_rom[014]         = 24'h010500;     
    lmk04828_cfg_rom[015]         = 24'h010670;     
    lmk04828_cfg_rom[016]         = 24'h010711;//lvds     
    lmk04828_cfg_rom[017]         = 24'h01080A;     
    lmk04828_cfg_rom[018]         = 24'h010955;     
    lmk04828_cfg_rom[019]         = 24'h010A55;     
    lmk04828_cfg_rom[020]         = 24'h010B00;     
    lmk04828_cfg_rom[021]         = 24'h010C02;     
    lmk04828_cfg_rom[022]         = 24'h010D00;     
    lmk04828_cfg_rom[023]         = 24'h010E70;     
    lmk04828_cfg_rom[024]         = 24'h010F11;//lvds     
    lmk04828_cfg_rom[025]         = 24'h01100A;     
    lmk04828_cfg_rom[026]         = 24'h011155;     
    lmk04828_cfg_rom[027]         = 24'h011255;     
    lmk04828_cfg_rom[028]         = 24'h011300;     
    lmk04828_cfg_rom[029]         = 24'h011422;     
    lmk04828_cfg_rom[030]         = 24'h011500;     
    lmk04828_cfg_rom[031]         = 24'h011670;     
    lmk04828_cfg_rom[032]         = 24'h011711;     
    lmk04828_cfg_rom[033]         = 24'h01180A;     
    lmk04828_cfg_rom[034]         = 24'h011955;     
    lmk04828_cfg_rom[035]         = 24'h011A55;     
    lmk04828_cfg_rom[036]         = 24'h011B00;     
    lmk04828_cfg_rom[037]         = 24'h011C22;     
    lmk04828_cfg_rom[038]         = 24'h011D00;     
    lmk04828_cfg_rom[039]         = 24'h011E70;     
    lmk04828_cfg_rom[040]         = 24'h011F10;     
    lmk04828_cfg_rom[041]         = 24'h01200A;     
    lmk04828_cfg_rom[042]         = 24'h012155;     
    lmk04828_cfg_rom[043]         = 24'h012255;     
    lmk04828_cfg_rom[044]         = 24'h012300;     
    lmk04828_cfg_rom[045]         = 24'h012422;     
    lmk04828_cfg_rom[046]         = 24'h012500;     
    lmk04828_cfg_rom[047]         = 24'h012670;     
    lmk04828_cfg_rom[048]         = 24'h012730;     
    lmk04828_cfg_rom[049]         = 24'h01280A;     
    lmk04828_cfg_rom[050]         = 24'h012955;     
    lmk04828_cfg_rom[051]         = 24'h012A55;     
    lmk04828_cfg_rom[052]         = 24'h012B00;     
    lmk04828_cfg_rom[053]         = 24'h012C22;     
    lmk04828_cfg_rom[054]         = 24'h012D00;     
    lmk04828_cfg_rom[055]         = 24'h012E70;     
    lmk04828_cfg_rom[056]         = 24'h012F04;     
    lmk04828_cfg_rom[057]         = 24'h01300A;     
    lmk04828_cfg_rom[058]         = 24'h013155;     
    lmk04828_cfg_rom[059]         = 24'h013255;     
    lmk04828_cfg_rom[060]         = 24'h013300;     
    lmk04828_cfg_rom[061]         = 24'h013402;     
    lmk04828_cfg_rom[062]         = 24'h013500;     
    lmk04828_cfg_rom[063]         = 24'h013670;     
    lmk04828_cfg_rom[064]         = 24'h013711;     
    lmk04828_cfg_rom[065]         = 24'h013830;     
    lmk04828_cfg_rom[066]         = 24'h013903;     
    lmk04828_cfg_rom[067]         = 24'h013A01;     
    lmk04828_cfg_rom[068]         = 24'h013B40;     
    lmk04828_cfg_rom[069]         = 24'h013C00;     
    lmk04828_cfg_rom[070]         = 24'h013D08;     
    lmk04828_cfg_rom[071]         = 24'h013E01;     
    lmk04828_cfg_rom[072]         = 24'h013F04;     
    lmk04828_cfg_rom[073]         = 24'h014082;     
    lmk04828_cfg_rom[074]         = 24'h014100;     
    lmk04828_cfg_rom[075]         = 24'h014200;     
    lmk04828_cfg_rom[076]         = 24'h014311;     
    lmk04828_cfg_rom[077]         = 24'h0144FF;     
    lmk04828_cfg_rom[078]         = 24'h01457F;     
    lmk04828_cfg_rom[079]         = 24'h014600;     
    lmk04828_cfg_rom[080]         = 24'h014713;     
    lmk04828_cfg_rom[081]         = 24'h014802;     
    lmk04828_cfg_rom[082]         = 24'h014942;     
    lmk04828_cfg_rom[083]         = 24'h014A02;     
    lmk04828_cfg_rom[084]         = 24'h014B0E;     
    lmk04828_cfg_rom[085]         = 24'h014C00;     
    lmk04828_cfg_rom[086]         = 24'h014D00;     
    lmk04828_cfg_rom[087]         = 24'h014EC0;     
    lmk04828_cfg_rom[088]         = 24'h014F7F;     
    lmk04828_cfg_rom[089]         = 24'h015001;     
    lmk04828_cfg_rom[090]         = 24'h015102;     
    lmk04828_cfg_rom[091]         = 24'h015200;     
    lmk04828_cfg_rom[092]         = 24'h015300;     
    lmk04828_cfg_rom[093]         = 24'h015405;     
    lmk04828_cfg_rom[094]         = 24'h015500;     
    lmk04828_cfg_rom[095]         = 24'h01560A;     
    lmk04828_cfg_rom[096]         = 24'h015700;     
    lmk04828_cfg_rom[097]         = 24'h015896;     
    lmk04828_cfg_rom[098]         = 24'h015900;     
    lmk04828_cfg_rom[099]         = 24'h015A01;     
    lmk04828_cfg_rom[100]         = 24'h015BD4;     
    lmk04828_cfg_rom[101]         = 24'h015C20;     
    lmk04828_cfg_rom[102]         = 24'h015D00;     
    lmk04828_cfg_rom[103]         = 24'h015E00;     
    lmk04828_cfg_rom[104]         = 24'h015F03;     
    lmk04828_cfg_rom[105]         = 24'h016000;     
    lmk04828_cfg_rom[106]         = 24'h016101;     
    lmk04828_cfg_rom[107]         = 24'h016224;     
    lmk04828_cfg_rom[108]         = 24'h016300;     
    lmk04828_cfg_rom[109]         = 24'h016400;     
    lmk04828_cfg_rom[110]         = 24'h01650A;     
    lmk04828_cfg_rom[111]         = 24'h0171AA;     
    lmk04828_cfg_rom[112]         = 24'h017202;     
    lmk04828_cfg_rom[113]         = 24'h017C15;     
    lmk04828_cfg_rom[114]         = 24'h017D33;     
    lmk04828_cfg_rom[115]         = 24'h016600;     
    lmk04828_cfg_rom[116]         = 24'h016700;     
    lmk04828_cfg_rom[117]         = 24'h016896;     
    lmk04828_cfg_rom[118]         = 24'h016959;     
    lmk04828_cfg_rom[119]         = 24'h016A20;     
    lmk04828_cfg_rom[120]         = 24'h016B00;     
    lmk04828_cfg_rom[121]         = 24'h016C00;     
    lmk04828_cfg_rom[122]         = 24'h016D00;     
    lmk04828_cfg_rom[123]         = 24'h016E13;     
    lmk04828_cfg_rom[124]         = 24'h017300;     
    lmk04828_cfg_rom[125]         = 24'h018200;     
    lmk04828_cfg_rom[126]         = 24'h018300;     
    lmk04828_cfg_rom[127]         = 24'h018400;
    lmk04828_cfg_rom[128]         = 24'h018500;
    lmk04828_cfg_rom[129]         = 24'h018800;
    lmk04828_cfg_rom[130]         = 24'h018900;
    lmk04828_cfg_rom[131]         = 24'h018A00;
    lmk04828_cfg_rom[132]         = 24'h018B00;
    lmk04828_cfg_rom[133]         = 24'h1FFD00;
    lmk04828_cfg_rom[134]         = 24'h1FFE00;
    lmk04828_cfg_rom[135]         = 24'h1FFF53;
    lmk04828_cfg_rom[136]         = 24'h014400;
    lmk04828_cfg_rom[137]         = 24'h0144FF;
    //lmk04828_cfg_rom[142]         = 24'h013900;
    //lmk04828_cfg_rom[143]         = 24'h014301;
    //lmk04828_cfg_rom[144]         = 24'h014371;
    //lmk04828_cfg_rom[145]         = 24'h014301;
    //lmk04828_cfg_rom[146]         = 24'h0144FF;
    //lmk04828_cfg_rom[147]         = 24'h014301;
    //lmk04828_cfg_rom[148]         = 24'h013900;
    //lmk04828_cfg_rom[149]         = 24'h013900;
end // end initial
/************************************* Task parameters **************************************/

// Take Care!! this paremeter is relative to 'REG_LEN'
reg     [   9       :0]         shift_counter;
reg     [REG_LEN    :0]         shift_buff;     // (REG_LEN +1) bits

// parameter for task
reg     cs_n;
reg     write_n;
reg     link_sda;
reg     shift_button;
wire    shift_sta;
wire    shift_en;

// continuous sclk 
reg [9:0]   div_cnt;
reg         sclk_c;  //continuous sclk

//  state machine
reg     [1:0]   shift_state;        // shift out state
parameter       ready_st       = 2'b01,
                next_state     = 2'b10;  
                
parameter       DIV_N = CLK_DIV/2 -1;

assign  shift_sta = sclk_c & (div_cnt == DIV_N);
generate
    if(CLK_EDGE == "Center")
        assign  shift_en    = !sclk_c & (div_cnt == DIV_N/2);
    else
        if(CLK_EDGE == "Edge")
            assign  shift_en    = !sclk_c & (div_cnt == DIV_N);
        else
            assign  shift_en    = !sclk_c & (div_cnt == DIV_N/2);
endgenerate


assign srdy     = shift_button;
always@(negedge clk_in or posedge rst_in)begin        // snap to negedge clk_in,SPI clock
    if(rst_in)
        begin
            sclk_c    <= 0;
            div_cnt <= 0;
        end
    else
        if(div_cnt == DIV_N)
            begin
                sclk_c    <= ~sclk_c;
                div_cnt <=0;
            end
        else
            div_cnt <= div_cnt + 1'b1;
end    // end always

// sclk enable
reg sclk_en;
always@(negedge clk_in)begin
    sclk_en        <= !cs_n;
end
/**********************************    End Task parameters ***************************************/

/**********************************    SPI Ports ***************************************/
reg     sen;
reg     sclk;
reg     sdio;    


// assign    sen     = cs_n;
// assign    sclk    = (sclk_en)?        sclk_c : 1'b0;        //
// assign    sdio    = (link_sda)?       shift_buff[REG_LEN] : 1'b0;   // SPI data out

always @(posedge clk_in or posedge rst_in)begin
    if (rst_in)
        sen     <= 1'b1;
    else
        sen     <= cs_n;
end   
    
always@(negedge clk_in or posedge rst_in)begin        // snap to negedge clk_in,SPI clock
    if(rst_in)
        sclk        <= 0;
    else if(sclk_en)
        sclk        <= sclk_c;
    else
        sclk        <= 0;
end

always @(posedge clk_in or posedge rst_in)begin
    if (rst_in)
        sdio        <= 0;
    else if(link_sda)
        sdio        <= shift_buff[REG_LEN];
    else
        sdio        <= 0;
end

/********************************  End SPI Ports ************************************/

//////////////////////////////////////////////////////////////

// in HAND mode,read out value    
reg     [REG_LEN  -1    :0]     data_out;
reg     [ADDR_LEN -2    :0]     addr_reg;

always@(posedge clk_in)begin
    if(hand_mode)
        if(write_n && shift_button)
            data_out    <= {1'b0,addr_reg,shift_buff[REG_LEN-ADDR_LEN-1 : 0]};
        else
            data_out    <= data_out;
    else
        data_out        <= 0;
end    // end always
/////////////////////////////////////////////////////////////
// read rom  
reg    [    9        :0]        main_cnt  = 0;
reg    [    9        :0]        bias_addr = 0;
reg    [REG_LEN-1    :0]        current_reg;

always @( mdsl)begin
// initial bias address
    case(mdsl)
        2'b00:       bias_addr    = 0;
        2'b01:       bias_addr    = REG_NUM;
        2'b10:       bias_addr    = 2*REG_NUM;
        2'b11:       bias_addr    = 0;
    endcase
end    // end always

always @(posedge clk_in or posedge rst_in)begin
    if (rst_in) 
        current_reg     <=  lmk04828_cfg_rom[0];
    else
        current_reg     <=  lmk04828_cfg_rom[main_cnt + bias_addr];
end // end always
/////////////////////////////////////////////////////////////     

always @(posedge clk_in or posedge rst_in)begin
    if (rst_in)
        begin
            // SPI Disabled:
            link_sda         <= NO;
            cs_n             <= HIGH;
            
            // initial shift register state:
            shift_state      <= ready_st;
            shift_counter    <= 0;
            
            // initial main counter:
            main_cnt         <= 0;
            shift_button     <= HIGH;
            
            // config down state:
            cfg_down         <= NO;

        end
    else
        case(hand_mode)    // in HAND MODE,write or read a particular register each circle 
            YES:
                if(data_load)
                    begin
                        // SPI Disabled:
                        link_sda            <= NO;
                        cs_n                <= HIGH;
                        
                        // initial shift register:
                        shift_state          <= ready_st;       // set task module state
                        shift_counter        <= 0;
                        
                        // ready for the shift option:
                        shift_button                    <= LOW;    // shift register is ready
                        {write_n,addr_reg}              <= data_in[REG_LEN-1:REG_LEN-ADDR_LEN];  
                        shift_buff[REG_LEN-1:0]         <= data_in;
                    end
                else
                    if(!shift_button)
                        shiftout_shiftin;        // shifting    
            NO:
                if(main_cnt <= REG_NUM )
                        
                    if(!shift_button)
                        shiftout_shiftin;        // shifting
                    else    // ready for next shifting
                        begin                                        
                            // ready for the shift option:
                            shift_button                <= LOW;    // shift register is ready
                            main_cnt                    <= main_cnt + 1'b1;
                            write_n                     <= current_reg[REG_LEN-1];  // 
                            shift_buff[REG_LEN-1:0]     <= current_reg;
                        end
                else
                    cfg_down            <= YES;
        endcase    // end case(hand_mode)

end    // end always    
//////////////////////////////////////////////////////////////////////////////////
    
////**********************************************************************////
//// 27/5/2009  Hoo
//// STATE MACHINE for shift Nbits(N is configurable)-parallel-data-serial-out;
//// serial out data 'SDA' ;
//// serial out enable 'sen' ;
//// serial our clock 'sclk' ;
//// for SPI device these parameters should be assigned before this task is used:
////    link_sda         <= NO;
////    cs_n             <= HIGH;    
////    shift_counter    <= 5'h0;
////    shift_state      <= ready_st;
////    shift_button     <= NO;
//
//
////        edge 
////       _____|                                                     |_______   
//// sen        |________________________ ... ________________________|
////            |   __    __    __    __         __    __    __    __ |   
//// sclk  _____|__|  |__|  |__|  |__|  | ... __|  |__|  |__|  |__|  |________
////            | ____  ____  ____  ____       ____  ____  ____  ___  |
//// SDA   -----|<____><____><____><____> ... <____><____><____><___>-------
////            |                                                     |


//**********************************************************************//
task shiftout_shiftin;        // shifting;        // read SPI register value

    if(shift_counter    <    ADDR_LEN)  // write address to the SPI,length of address equal to  the value of (ADDR_LEN)

        case(shift_state)   // write address
            ready_st:
                if(shift_sta)
                    begin
                        cs_n            <= LOW;
                        shift_state     <= next_state;
                    end

            next_state: //  shift out address bits
                if(shift_en)
                    begin
                        link_sda         <= YES;
                        shift_counter    <= shift_counter + 1'b1;
                        shift_buff       <= shift_buff << 1;
                    end
        endcase

    else
        if(shift_counter < REG_LEN)     // read data from the SPI,length of data equal to  the value of (REG_LEN-ADDR_LEN)
            case(write_n)
                HIGH:   // read
                    if(shift_sta)
                        link_sda        <= NO;
                    else
                        if(shift_en)
                            begin
                                shift_counter    <= shift_counter + 1'b1;
                                shift_buff       <= shift_buff << 1;
                                shift_buff[0]    <= sdo;                // SPI data shift in
                            end
                         else 
                                shift_buff      <= shift_buff;      // hold on

                LOW:    // write
                    if(shift_en)
                        begin
                            shift_counter       <= shift_counter + 1'b1;
                            shift_buff          <= shift_buff << 1;
                        end
            endcase                
        else
            if(shift_en)
                begin
                    link_sda            <= NO;
                    cs_n                <= HIGH;
                    shift_button        <= HIGH;
                    // return to initial state
                    shift_counter       <= 0;
                    shift_state         <= ready_st;
                end
endtask
//**********************************************************************//

endmodule