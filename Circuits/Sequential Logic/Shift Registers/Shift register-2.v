module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
); //

    wire [3:0] D_n;

    MUXDFF d3(.clk(KEY[0]), .E(KEY[1]), .L(KEY[2]), .R(SW[3]), .D(KEY[3]), .Q(D_n[3]));
    MUXDFF d2(.clk(KEY[0]), .E(KEY[1]), .L(KEY[2]), .R(SW[2]), .D(D_n[3]), .Q(D_n[2]));
    MUXDFF d1(.clk(KEY[0]), .E(KEY[1]), .L(KEY[2]), .R(SW[1]), .D(D_n[2]), .Q(D_n[1]));
    MUXDFF d0(.clk(KEY[0]), .E(KEY[1]), .L(KEY[2]), .R(SW[0]), .D(D_n[1]), .Q(D_n[0]));

    assign LEDR = D_n;
endmodule

module MUXDFF (input clk, input E, input L, input R, input D, output Q);

    wire temp1, temp2;

    assign temp1 = E? D: Q;
    assign temp2 = L? R: temp1;

    always @(posedge clk) begin
        Q <= temp2;
    end

endmodule
