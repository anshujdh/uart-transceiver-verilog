`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.06.2026 18:43:44
// Design Name: 
// Module Name: uart_top_tb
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


module uart_top_tb(

    );
    reg clk,rst;
    reg [7:0] data_in;
    reg wr_en;
    wire tx;
    wire rdy;
    reg rdy_clr;
    wire [7:0] dout;
    wire busy;
    wire tx_done;
    uart_top dut(rst,clk,wr_en,rdy_clr,data_in,tx,rdy,busy,tx_done,dout);
    initial begin
    {clk,rst,data_in,rdy_clr,wr_en} = 0;
    end
    always #5 clk = ~clk;
    task send_byte (input [7:0] din);
    begin
    @(negedge clk);
    data_in = din;
    wr_en = 1'b1;
    @(negedge clk)
    wr_en = 0;
   
    end
    endtask
    task clear_ready;
    begin
    @(negedge clk)
    rdy_clr = 1'b1;
    @(negedge clk)
    rdy_clr = 1'b0;
    end
    endtask
    
    initial
    begin
    @(negedge clk)
    rst = 1'b1;
    @(negedge clk)
        rst = 1'b0;
    
    send_byte(8'h41);
    wait(!busy);
    wait(rdy);
    $display("recieved data is %h",dout);
    clear_ready;
    
    send_byte(8'h55);
        wait(!busy);
        wait(rdy);
        $display("recieved data is %h",dout);
        clear_ready;
    
       #20000000; $finish;
    end
    always @(posedge clk) begin
    if(tx_done)
        $display("T=%0t TX DONE", $time);
end
initial begin
    $dumpfile("uart_wave.vcd");
    $dumpvars(0, uart_top_tb);
end
 
    
endmodule
