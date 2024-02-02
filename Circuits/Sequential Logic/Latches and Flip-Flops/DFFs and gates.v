module top_module (
    input clk,
    input x,
    output z
); 
    reg [2:0] Q;
    wire [2:0] D_in, Q_;
    
    assign z = ~|Q;
    assign D_in[2] = Q[2] ^ x;
    assign D_in[1] = x & Q_[1];
    assign D_in[0] = x | Q_[0];
    assign Q_ = ~Q;
    always @(posedge clk) begin
        Q[2]  <= D_in[2];
        Q[1]  <= D_in[1];
        Q[0]  <= D_in[0];
    end

endmodule
