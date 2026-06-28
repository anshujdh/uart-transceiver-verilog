\# UART Transceiver in Verilog



A UART (Universal Asynchronous Receiver Transmitter) designed in Verilog HDL. This project implements a complete UART transceiver consisting of a transmitter, receiver, baud rate generator, and a top module connecting the transmitter and receiver for loopback verification. The design was simulated and verified using Xilinx Vivado.



\## Features



\- UART Transmitter

\- UART Receiver

\- Baud Rate Generator

\- Loopback communication (TX → RX)

\- Functional Testbench



\## Specifications



\- Language: Verilog HDL

\- EDA Tool: Xilinx Vivado

\- Clock Frequency: 100 MHz

\- Baud Rate: 9600 bps

\- Frame Format: 8 Data Bits, No Parity, 1 Stop Bit (8N1)



\## Project Structure



```text

UART/

├── rtl/

│   ├── baud\_rate\_generator.v

│   ├── transmitter.v

│   ├── uart\_receiver.v

│   └── uart\_top.v

│

├── tb/

│   └── uart\_top\_tb.v

│

├── images/

│   ├── top\_rtl.png

│   ├── baud\_generator\_rtl.png

│   ├── transmitter\_1.png

│   ├── transmitter\_2.png

│   ├── receiver\_1.png

│   ├── receiver\_2.png

│   └── waveform.png

│

├── README.md

└── .gitignore

```



\## RTL Schematics



\### Top Module



!\[Top RTL](images/top\_rtl.png)



\### Baud Rate Generator



!\[Baud Generator RTL](images/baud\_generator\_rtl.png)



\### UART Transmitter



Part 1



!\[Transmitter Part 1](images/transmitter\_1.png)



Part 2



!\[Transmitter Part 2](images/transmitter\_2.png)



\### UART Receiver



Part 1



!\[Receiver Part 1](images/receiver\_1.png)



Part 2



!\[Receiver Part 2](images/receiver\_2.png)



\## Simulation



The design was verified using a loopback testbench by transmitting data through the UART transmitter and receiving it using the UART receiver.



Example transmitted data:



\- `0x41`

\- `0x55`



\### Simulation Waveform



!\[Simulation Waveform](images/waveform.png)



\## Results



The UART transmitter and receiver were successfully verified through simulation. The transmitted data was correctly received at the output, validating the functionality of the complete UART transceiver.



\## Author



Anshu Gaur

