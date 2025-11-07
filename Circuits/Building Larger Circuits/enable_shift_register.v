module top_module (
    input clk,
    input reset,      // Synchronous reset
    output shift_ena);

    reg [2:0] counter_r;

    always @(posedge clk) begin
        if(reset) begin
            counter_r <= 3'b000;
        end
        else if(counter_r == 3'b100) counter_r <= 3'b100;
        else counter_r <= counter_r + 1;
    end

    assign shift_ena = (counter_r < 4);

endmodule
