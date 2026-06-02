## This file is a general .xdc for the Nexys A7-100T board
## To use it in a project:
## - uncomment the lines corresponding to used pins
## - rename the used ports according to the top level signal names in the project

## Clock signal
set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Buttons
set_property -dict { PACKAGE_PIN K17  IOSTANDARD LVCMOS33 } [get_ports rst] 

## LEDs
set_property -dict { PACKAGE_PIN H17  IOSTANDARD LVCMOS33 } [get_ports {leds[0]}]  
set_property -dict { PACKAGE_PIN K15  IOSTANDARD LVCMOS33 } [get_ports {leds[1]}]  
set_property -dict { PACKAGE_PIN J13  IOSTANDARD LVCMOS33 } [get_ports {leds[2]}] 
set_property -dict { PACKAGE_PIN N14  IOSTANDARD LVCMOS33 } [get_ports {leds[3]}]  
set_property -dict { PACKAGE_PIN R18  IOSTANDARD LVCMOS33 } [get_ports {leds[4]}]  
set_property -dict { PACKAGE_PIN V17  IOSTANDARD LVCMOS33 } [get_ports {leds[5]}]  
set_property -dict { PACKAGE_PIN U17  IOSTANDARD LVCMOS33 } [get_ports {leds[6]}] 
set_property -dict { PACKAGE_PIN U16  IOSTANDARD LVCMOS33 } [get_ports {leds[7]}] 
set_property -dict { PACKAGE_PIN V16  IOSTANDARD LVCMOS33 } [get_ports {leds[8]}]  
set_property -dict { PACKAGE_PIN V15  IOSTANDARD LVCMOS33 } [get_ports {leds[9]}] 
set_property -dict { PACKAGE_PIN U14  IOSTANDARD LVCMOS33 } [get_ports {leds[10]}] 
set_property -dict { PACKAGE_PIN T16  IOSTANDARD LVCMOS33 } [get_ports {leds[11]}]


## Configuration options, can be used for all designs
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]

## SPI configuration mode options for QSPI boot, can be used for all designs
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]