`timescale 1ps/1ps
module tb_complete_FSM ();
    reg clk;
    reg reset;
    reg data;
    reg done_counting;
    reg ack;
    wire shift_ena;
    wire counting;
    wire done;

    parameter CLK_PERIOD = 10;
    initial begin
        clk = 1;
        forever begin
            #(CLK_PERIOD/2) clk = ~clk;
        end
    end

    top_module DUT(.clk(clk), .reset(reset), .data(data), .done_counting(done_counting), .ack(ack),
        .shift_ena(shift_ena), .counting(counting), .done(done));
    
    initial begin
        reset = 1;
        data = 0;
        done_counting = 0;
        ack = 0;
        #(CLK_PERIOD) reset = 0;
        data = 1;
        #(CLK_PERIOD) data = 0;
        #(2*CLK_PERIOD) data = 1;
        #(2*CLK_PERIOD) data = 0;
        #(CLK_PERIOD) data = 1;
        #(5*CLK_PERIOD) done_counting = 1;
        #(CLK_PERIOD) done_counting = 0;
        #(2*CLK_PERIOD) ack = 1;
        #(CLK_PERIOD) ack = 0;


        //#(10*CLK_PERIOD) $finish;

    end


endmodule