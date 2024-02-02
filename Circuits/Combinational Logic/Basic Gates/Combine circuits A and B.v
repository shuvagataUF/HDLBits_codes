module top_module (input x, input y, output z);

    wire z1, z2, z3, z4;

    circuit_a a1(x, y, z1);
    circuit_b b1(x, y, z2);
    circuit_a a2(x, y, z3);
    circuit_b b2(x, y, z4);

    assign z = (z1 | z2) ^ (z3 & z4);

endmodule

module circuit_a(input x, input y, output z);

    assign z = (x ^ y) & x;

endmodule

module circuit_b(input x, input y, output z);

    assign z = ~(x ^ y);

endmodule