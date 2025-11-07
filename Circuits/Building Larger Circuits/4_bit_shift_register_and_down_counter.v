module top_module (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q);

    reg [3:0] counter_r;

    always @(posedge clk) begin
        if (shift_ena) begin
            counter_r <= {counter_r[2:0], data};
        end
        else if (count_ena) begin
            counter_r <= counter_r - 1;
        end
        else counter_r <= counter_r;
    end

    assign q = counter_r;

endmodule
