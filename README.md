# UART Transceiver in Verilog

A UART (Universal Asynchronous Receiver Transmitter) designed in Verilog HDL. This project implements a complete 8N1 UART transceiver consisting of a transmitter, receiver, baud rate generator, and a top module connecting the transmitter and receiver for loopback verification.

The design was simulated and verified using Xilinx Vivado.

## Features

- UART transmitter implemented using a finite state machine
- UART receiver with start-bit validation and serial data sampling
- Baud rate generator for transmitter and receiver timing
- Baud timing alignment at the start of each transmission
- `busy` status signal during transmission
- Single-cycle `tx_done` pulse after completion of a UART frame
- Loopback communication (TX to RX)
- Functional testbench

## Specifications

- Language: Verilog HDL
- EDA Tool: Xilinx Vivado
- Clock Frequency: 100 MHz
- Baud Rate: 9600 bps
- Frame Format: 8 Data Bits, No Parity, 1 Stop Bit (8N1)
- Data Transmission Order: LSB First

## UART Frame Format

The transmitter sends each byte using the standard 8N1 UART frame format:

```text
Idle | Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Stop
  1  |   0   |             8 data bits             |  1
```

The eight data bits are transmitted least significant bit first.

## Design Overview

The design consists of four main modules:

- `baud_rate_generator` generates timing enable pulses for the transmitter and receiver.
- `transmitter` uses an FSM to generate the start bit, eight data bits, and stop bit.
- `uart_receiver` detects and validates the start bit, samples incoming serial data, and validates the stop bit.
- `uart_top` connects the transmitter and receiver in loopback configuration for verification.

When a new transmission starts, the transmitter asserts `baud_rst` to align the transmitter baud counter with the beginning of the UART frame. After the stop-bit period completes, `tx_done` is asserted for one clock cycle.

## Project Structure

```text
UART/
|-- rtl/
|   |-- baud_rate_generator.v
|   |-- transmitter.v
|   |-- uart_reciever.v
|   `-- uart_top.v
|-- tb/
|   `-- uart_top_tb.v
|-- images/
|   |-- top_rtl.png
|   |-- baud_generator_rtl.png
|   |-- transmitter_1.png
|   |-- transmitter_2.png
|   |-- receiver_1.png
|   |-- receiver_2.png
|   `-- waveform.png
|-- README.md
`-- .gitignore
```

## RTL Schematics

### Top Module

![Top RTL](images/top_rtl.png)

### Baud Rate Generator

![Baud Generator RTL](images/baud_generator_rtl.png)

### UART Transmitter

Part 1

![Transmitter Part 1](images/transmitter_1.png)

Part 2

![Transmitter Part 2](images/transmitter_2.png)

### UART Receiver

Part 1

![Receiver Part 1](images/receiver_1.png)

Part 2

![Receiver Part 2](images/receiver_2.png)

## Simulation

The complete design was verified using a loopback testbench. The UART transmitter serializes the input byte and the receiver reconstructs the transmitted data from the serial TX line.

The following bytes were tested:

- `0x41`
- `0x55`

Both transmitted bytes were correctly recovered by the UART receiver.

The simulation also verifies the `tx_done` pulse generated after completion of each transmitted frame.

### Simulation Waveform

![Simulation Waveform](images/waveform.png)

## Results

The UART transmitter and receiver were successfully verified through behavioral simulation. The transmitter generates the start bit, sends eight data bits LSB first, and completes the frame with a stop bit.

The receiver successfully reconstructs the transmitted bytes in loopback operation. Baud timing alignment and transmission completion signaling were also verified in simulation.

## Author

Anshu Gaur