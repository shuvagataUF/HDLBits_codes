`timescale 1ps/1ps
module top_module ();
    reg clk;
    reg reset;
    reg t;
    wire q;
    tff dut(clk, reset, t, q);
    initial begin
        clk=0;
        forever begin
            #5 clk = ~clk;
        end
    end
    initial begin
        t=1;
        reset=1;
        #30 reset=0;
    end

endmodule
