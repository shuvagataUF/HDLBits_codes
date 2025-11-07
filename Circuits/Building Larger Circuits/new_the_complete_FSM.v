`timescale 1ps/1ps
module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output shift_ena,
    output counting,
    input done_counting,
    output done,
    input ack );

    parameter S  = 4'h0;
    parameter S1 = 4'h1;
    parameter S11 = 4'h2;
    parameter S110 = 4'h3;
    parameter B0 = 4'h4;
    parameter B1 = 4'h5;
    parameter B2 = 4'h6;
    parameter B3 = 4'h7;
    parameter COUNT = 4'h8;
    parameter WAIT = 4'h9;
    reg [3:0] state, next_state;

    always @(posedge clk) begin
        if (reset) begin
            state <= S;
        end else begin
            state <= next_state;
        end
    end

    always @(*) begin
        next_state <= state;
        case (state)
            S: begin
                if(data) next_state <= S1;
                else next_state <= S;
            end
            S1: begin
                if(data) next_state <= S11;
                else next_state <= S;
            end
            S11: begin
                if(!data) next_state <= S110;
                else next_state <= S11;
            end
            S110: begin
                if(data) next_state <= B0;
                else next_state <= S;
            end
            B0: next_state <= B1;
            B1: next_state <= B2;
            B2: next_state <= B3;
            B3: next_state <= COUNT;
            COUNT: begin
                if(done_counting) next_state <= WAIT;
                else next_state <= COUNT;
            end
            WAIT: begin
                if(ack) next_state <= S;
                else next_state <= WAIT;
            end 
            default: state <= S;
        endcase
    end

    assign shift_ena = (state == B0) || (state == B1) || (state == B2) || (state == B3);
    assign counting  = (state == COUNT);
    assign done      = (state == WAIT);

endmodule
