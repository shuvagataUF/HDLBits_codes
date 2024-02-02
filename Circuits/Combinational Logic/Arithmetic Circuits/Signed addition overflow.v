module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
); //
 
    genvar i;

    wire [7:0] cout;
    wire [7:0] cin;

    assign cin = {cout[6:0], 1'b0};
    assign overflow = cout[7] ^ cout[6];

    generate
        for (i=0; i<=7; i=i+1)
        begin: name
            FADD dut(a[i], b[i], cin[i], cout[i], s[i]);
        end
    endgenerate

endmodule

module FADD (
    input a, b, cin,
    output cout, s
);

    assign {cout, s} = a + b + cin;
endmodule