module top_module(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q ); 

    reg [511:0] cel;
//    reg [511:0] cel_t;
    integer i;

    always @(posedge clk) begin
        if (load) begin
            cel <= data;
        end else begin
            cel[0] <= 1'b0 ^ cel[1];
            cel[511] <= 1'b0 ^ cel[510];
            for(i=1; i<511; i=i+1) begin
                cel[i] <= cel[i-1] ^ cel[i+1];
            end
        end
    end
    
    assign q = cel;

endmodule
