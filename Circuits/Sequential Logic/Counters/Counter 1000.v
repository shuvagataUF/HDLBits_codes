module top_module (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable
); //

    wire [3:0] internal_Q1, internal_Q2, internal_Q3, internal_Q4;
    reg [3:0] c_counter;
    reg f;

    bcdcount counter0 (clk, reset, c_enable[0], internal_Q1);
    bcdcount counter1 (clk, reset, c_enable[1], internal_Q2);
    bcdcount counter2 (clk, reset, c_enable[2], internal_Q3);
    bcdcount counter3 (clk, reset, & c_enable, internal_Q4);

    assign c_enable = {internal_Q2 == 9 && internal_Q1 == 9, internal_Q1 == 9, 1'b1};
    assign OneHertz = (internal_Q4 == 9) && (& c_enable);
    
endmodule