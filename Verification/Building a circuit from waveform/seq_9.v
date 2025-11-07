module top_module (
    input clk,
    input a,
    output [3:0] q );

    // A counter, which counts up to 6, ~a is enable
    // Counter starts at 4, when a is 0

    reg [2:0] counter_r;

    always @(posedge clk) begin
        if (~a) begin
            if (counter_r == 6) begin
                counter_r <= 3'b000;
            end
            else counter_r <= counter_r + 1;
        end
        else counter_r <= 3'b100; //4
    end

    assign q = counter_r;

endmodule
