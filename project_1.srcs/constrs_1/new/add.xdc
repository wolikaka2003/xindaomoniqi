

create_clock -period 6.4 -name f1_rfsoc1_gt_refclk1_p -waveform {0.000 3.2} [get_ports f1_rfsoc1_gt_refclk1_p]
create_clock -period 6.4 -name f1_rfsoc2_gt_refclk1_p -waveform {0.000 3.2} [get_ports f1_rfsoc2_gt_refclk1_p]
create_clock -period 6.4 -name f2_rfsoc1_gt_refclk1_p -waveform {0.000 3.2} [get_ports f2_rfsoc1_gt_refclk1_p]
create_clock -period 6.4 -name f2_rfsoc2_gt_refclk1_p -waveform {0.000 3.2} [get_ports f2_rfsoc2_gt_refclk1_p]



#f1_rfsoc2_gt_refclk1_p
#f2_rfsoc1_gt_refclk1_p
#f2_rfsoc2_gt_refclk1_p



#LVDS 4曹
    set_property PACKAGE_PIN AV6 [get_ports {spi_miso7}]     
    #MISO 对换后是AU4
    set_property PACKAGE_PIN AU4 [get_ports {spi_mosi7}]     
    #MOSI
    set_property PACKAGE_PIN AT5 [get_ports {spi_clk7}]     
    #SCK
    set_property PACKAGE_PIN AT7 [get_ports {spi_cs7}]     
    #CS

#LVDS  S2
    set_property PACKAGE_PIN AV5 [get_ports {spi_miso6}]     
    #MISO 对换后是AU4
    set_property PACKAGE_PIN AU3 [get_ports {spi_mosi6}]     
    #MOSI
    set_property PACKAGE_PIN AU5 [get_ports {spi_clk6}]     
    #SCK
    set_property PACKAGE_PIN AT6 [get_ports {spi_cs6}]     
    #CS
#set_property PACKAGE_PIN AU8 [get_ports {P6_LVDS_P[4]}]
#set_property PACKAGE_PIN AU7 [get_ports {P6_LVDS_P[5]}]
#set_property PACKAGE_PIN AR7 [get_ports {P6_LVDS_P[6]}]
#set_property PACKAGE_PIN AP6 [get_ports {P6_LVDS_P[7]}]

#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[0]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[1]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[2]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[3]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[4]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[5]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[6]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_N[7]}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_miso6}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_mosi6}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_clk6}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_cs6}]

set_property IOSTANDARD LVCMOS25 [get_ports {spi_miso7}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_mosi7}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_clk7}]
set_property IOSTANDARD LVCMOS25 [get_ports {spi_cs7}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_P[4]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_P[5]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_P[6]}]
#set_property IOSTANDARD LVDS_25 [get_ports {P6_LVDS_P[7]}]




set_property IOSTANDARD LVCMOS25 [get_ports {SPI_6C_*}]


#LVDS  
    set_property PACKAGE_PIN AR7 [get_ports {SPI_6C_CLK_S3   }]     
    set_property PACKAGE_PIN AP6 [get_ports {SPI_6C_CS_S3    }]     
    set_property PACKAGE_PIN AU8 [get_ports {SPI_6C_MISO_S3  }]     
    set_property PACKAGE_PIN AU7 [get_ports {SPI_6C_MOSI_S3  }]    
    
    set_property PACKAGE_PIN AR6 [get_ports {SPI_6C_CLK_S4   }]     
    set_property PACKAGE_PIN AP5 [get_ports {SPI_6C_CS_S4    }]     
    set_property PACKAGE_PIN AV8 [get_ports {SPI_6C_MISO_S4  }]     
    set_property PACKAGE_PIN AV7 [get_ports {SPI_6C_MOSI_S4  }]   







