## ================================
## Arty Z7-20 (Rev.B) Constraints
## RS232_Top ports: Clock, Rx, Tx, LED0
## Wiring:
##  - Adapter RXD -> A0  (FPGA Tx)
##  - Adapter TXD -> A1  (FPGA Rx)
##  - GND -> GND
## ================================

## Clock Signal (SYSCLK)
set_property -dict { PACKAGE_PIN H16 IOSTANDARD LVCMOS33 } [get_ports { Clock }]
create_clock -add -name sys_clk_pin -period 8.00 -waveform {0 4} [get_ports { Clock }]

## LED0
set_property -dict { PACKAGE_PIN R14 IOSTANDARD LVCMOS33 } [get_ports { LED0 }]

## Arduino/ChipKit Analog Header as Digital I/O
## A0 = ck_a0 = Y11  -> FPGA Tx
set_property -dict { PACKAGE_PIN Y11 IOSTANDARD LVCMOS33 } [get_ports { Tx }]

## A1 = ck_a1 = Y12  -> FPGA Rx
set_property -dict { PACKAGE_PIN Y12 IOSTANDARD LVCMOS33 } [get_ports { Rx }]
