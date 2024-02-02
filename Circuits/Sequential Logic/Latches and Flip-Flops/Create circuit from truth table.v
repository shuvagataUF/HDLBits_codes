module top_module (
    input clk,
    input j,
    input k,
    output Q); 
    
    wire D_in;
    
    assign D_in = (~Q & j) | (Q & ~k);
    
    always @(posedge clk) begin
        Q <= D_in;
    end

endmodule
