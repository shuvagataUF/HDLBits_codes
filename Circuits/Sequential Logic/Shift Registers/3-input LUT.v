module top_module (
    input clk,
    input enable,
    input S,
    input A, B, C,
    output Z ); 

    reg [0:7] Q_r;
    always @(posedge clk) begin
        if(enable) Q_r <= {S, Q_r[0:6]};
        else Q_r <= Q_r;
    end

    always @(A,B,C,Q_r) begin
        case ({A,B,C})
            3'b000: Z = Q_r[0];
            3'b001: Z = Q_r[1];
            3'b010: Z = Q_r[2];
            3'b011: Z = Q_r[3];
            3'b100: Z = Q_r[4];
            3'b101: Z = Q_r[5];
            3'b110: Z = Q_r[6];
            3'b111: Z = Q_r[7];
            default: Z = 1'b0;
        endcase
    end

endmodule
