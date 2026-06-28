module transmitter(input clk,wr_enb,tx_clk_en,rst,input [7:0] data_in, output reg tx = 1'b1, output busy);
parameter idle_state = 2'b00;
parameter start_state = 2'b01;
parameter data_state = 2'b10;
parameter stop_state = 2'b11;

reg [7:0] data;
reg [2:0] index;
reg [1:0] state = idle_state;




always@(posedge clk)begin
    if(rst)begin
    tx <= 1'b1;
    state <= idle_state;
    index <= 3'd0;
    data <= 8'd0;

end
else
begin

    case(state)
    idle_state:
    begin
        if(wr_enb)
        begin
            state<=start_state;
            data <= data_in;
            index <= 3'h0;
        end
        else
        state <= idle_state;
    end
    
        start_state:
    begin
        if(tx_clk_en)
        begin
            tx <= 1'b0;
            state <= data_state;
        end
    end
    
    data_state:
    begin
        if(tx_clk_en)
        begin
            if(index ==3'h7)
            state <= stop_state;
            else
            index <= index + 3'h1;
            tx<= data[index];
        end
    end
        stop_state:
        begin
            if(tx_clk_en)
            begin
                tx<=1'b1;
                state<=idle_state;
            end
        end
        default: begin
            tx<= 1'b1;
            state<= idle_state;
        end
    
    endcase
end
end

assign busy = (state!=idle_state);
endmodule