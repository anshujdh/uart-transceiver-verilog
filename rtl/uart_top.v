`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.06.2026 18:06:58
// Design Name: 
// Module Name: uart_top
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


module uart_top(
input rst,clk,wr_en,rdy_clr,input[7:0] data_in,output tx,rdy,busy, output[7:0] data_out);

 wire rx_clk_en;// collecting o/p of baud rate generator rx enb signal
 wire tx_clk_en;// collecting o/p of baud rate generator tx enb signal

 
 baud_rate_generator bg(clk,tx_clk_en,rx_clk_en);
 transmitter us(clk,wr_en,tx_clk_en,rst,data_in,tx,busy);
uart_receiver ur(clk,rst,tx, rdy_clr, rx_clk_en,rdy,data_out);
 endmodule
 
    

