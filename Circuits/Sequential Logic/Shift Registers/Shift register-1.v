module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);

    reg [3:0]temp_r;

    always @(posedge clk) begin
        if (~resetn) begin
            temp_r <= 4'h0;
        end else begin
            temp_r <= {in, temp_r[3:1]};
        end
    end

    assign out = temp_r[0];

endmodule
