module top_module (
    input clk,
    input a,
    input b,
    output q,
    output state  );

    reg flipflop;

    always @(posedge clk) begin
        if (a && b)        flipflop <= 1'b1;
        else if (~a && ~b) flipflop <= 1'b0;
        else               flipflop <= flipflop;
    end

    assign state = flipflop;
    assign q = flipflop ^ a ^ b;

endmodule
