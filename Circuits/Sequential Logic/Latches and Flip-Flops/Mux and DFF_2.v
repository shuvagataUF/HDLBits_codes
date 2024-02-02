module top_module (
    input clk,
    input w, R, E, L,
    output Q
);
    wire D_in;
    assign D_in = (L)?R:((E)?w:Q);
    
    always @(posedge clk) begin
        Q <= D_in;
    end

endmodule
