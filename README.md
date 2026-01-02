# UART RS-232 Loopback (VHDL)

This project implements a UART (RS-232) transmitter and receiver
written fully in VHDL and tested on Digilent Arty Z7-20 hardware.

## Features
- Baud rate: 9600
- Data bits: 8
- Parity: Even
- Stop bits: 1
- Pure RTL implementation (no vendor IP)
- Loopback: received data is transmitted back

## Hardware
- Board: Digilent Arty Z7-20
- Clock: 125 MHz (SYSCLK)
- UART via external USB-TTL adapter
- Connections:
  - A0 → TX (FPGA)
  - A1 → RX (FPGA)
  - GND → GND

## How to Run
1. Open the project in Vivado
2. Set `RS232_Top` as top module
3. Add constraints file
4. Program FPGA via JTAG
5. Open terminal at 9600 8N1

## Terminal Configuration
The design was tested using a PC serial terminal configured as:
- 9600 baud
- 8 data bits
- Even parity
- 1 stop bit

## Notes
TX and RX use the same parity scheme, ensuring correct loopback operation.

## Status
Verified on real hardware.
