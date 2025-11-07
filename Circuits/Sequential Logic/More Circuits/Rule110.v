module top_module(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
); 

    wire [511:0] cel;
    reg [511:0] next_cel;
    integer i;

    always @(posedge clk) begin
        if(load) begin
            next_cel <= data;
        end
        else begin
            next_cel[0] <= cel[0];
            next_cel[511] <= cel[510] | (~cel[510] & cel[511]);
            for (i = 1; i<511 ; i=i+1) begin
                next_cel[i] <= (cel[i] ^ cel[i-1]) | (~cel[i+1] & cel[i-1]);
            end
        end
    end
    assign cel = next_cel;
    assign q = cel;
endmodule