module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);

    wire [3:0] c1, c2, c3, c4;

    decade_cnt c1s (reset, clk, 1'b1, q[3:0]);
    decade_cnt c2s (reset, clk, ena[1], q[7:4]);
    decade_cnt c3s (reset, clk, ena[2], q[11:8]);
    decade_cnt c4s (reset, clk, ena[3], q[15:12]);

<<<<<<< HEAD
    assign ena = {q[11:8] == 4'h9 && (& ena[2:1]), ena[1] && q[7:4] == 4'h9, q[3:0] == 4'h9};
=======
    assign ena = {q[11:8] == 4'h9 & ena[1] & ena[2], ena[1] & q[7:4] == 4'h9, q[3:0] == 4'h9};
>>>>>>> e08d1516d4dbde5006a1f81ba34de65c1212fbb9

endmodule

module decade_cnt (
    input reset,
    input clk,
    input en,
    output [3:0] Q
);

    always @(posedge clk) begin
        if (reset) begin
            Q <= 0;
        end
        else if (en) begin
            if (Q == 4'h9) begin
                Q <= 4'h0;
            end
            else begin
                Q <= Q + 1;
            end
        end
        else begin
            Q <= Q;
        end
    end
endmodule