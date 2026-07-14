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


`timescale 1ns / 1ps

module uart_top(input rst,clk,wr_en,rdy_clr,input [7:0] data_in,output tx,rdy,busy,tx_done,output [7:0] data_out);

wire rx_clk_en;
wire tx_clk_en;
wire baud_rst;

baud_rate_generator bg(.clk(clk),.baud_rst(baud_rst),.tx_enb(tx_clk_en),.rx_enb(rx_clk_en));

transmitter us(.clk(clk),.rst(rst),.wr_enb(wr_en),.tx_clk_en(tx_clk_en),.data_in(data_in),.tx(tx),.busy(busy),.baud_rst(baud_rst),.tx_done(tx_done));

uart_receiver ur(.clk(clk),.rst(rst),.rx(tx),.rdy_clr(rdy_clr),.clk_en(rx_clk_en),.rdy(rdy),.data_out(data_out));
endmodule