`timescale 1ps/1ps

// It does not work. Didn't debug, updates working one can be found on "new_the_complete_FSM.v"
module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output shift_ena,
    output counting,
    input done_counting,
    output done,
    input ack );

    localparam PRE_COUNT_1 = 2'b00;
    localparam PRE_COUNT_2 = 2'b01;
    localparam COUNT = 2'b10;
    localparam WAIT = 2'b11;
    wire start_shift_w, shift_ena_t, start_counting_t;
    wire reset_i;
    reg [1:0] cur_state, next_state;

    assign reset_i = reset || ack;
    assign shift_ena = (cur_state == PRE_COUNT_2);
    assign counting = (cur_state == COUNT);
    assign done = (cur_state == WAIT);

    always @(posedge clk) begin
        if (reset) begin
            cur_state <= PRE_COUNT_1;
        end
        else cur_state <= next_state;
    end

    always @(*) begin
        next_state = cur_state;
        case (cur_state)
            PRE_COUNT_1 :
                if(start_shift_w) next_state = PRE_COUNT_2;
                else next_state = PRE_COUNT_1;
            PRE_COUNT_2:
                if(start_counting_t) next_state = COUNT;
                else next_state = PRE_COUNT_2;
            COUNT :
                if(!done_counting) next_state = COUNT;
                else next_state = WAIT;
            WAIT : 
                if(!ack) next_state = WAIT;
                else next_state = PRE_COUNT_1;
            default: 
                next_state = PRE_COUNT_1;
        endcase
    end

    sequence_1101_recogniger recog_1(.clk(clk), .reset(reset), .data(data), .start_shifting(start_shift_w));
    four_count_shift four_1(.clk(clk), .reset(reset), .start_shift(start_shift_w), .shift_ena(shift_ena_t), .start_counting(start_counting_t));

endmodule


module sequence_1101_recogniger (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output start_shifting);

    parameter START = 3'b000;
    parameter STATE_1 = 3'b001;
    parameter STATE_11 = 3'b010;
    parameter STATE_110 = 3'b011;
    parameter STATE_1101 = 3'b100;
    reg [2:0] cur_state, next_state;

    always @(posedge clk) begin
        if (reset) begin
            cur_state <= START;
        end
        else
            cur_state <= next_state;
    end

    always @(*) begin
        next_state <= cur_state;
        case (cur_state)
            START:
                if (data) next_state <= STATE_1;    
                else next_state <= START;
            STATE_1:
                if (data) next_state <= STATE_11;
                else next_state <= START;
            STATE_11:
                if (!data) next_state <= STATE_110;
                else next_state <= STATE_11;
            STATE_110:
                if (data) next_state <= STATE_1101;
                else next_state <= START;
            STATE_1101:
                next_state <= STATE_1101;
            default: 
                next_state <= START;
        endcase
    end

    assign start_shifting = (cur_state == STATE_1101) || (cur_state == STATE_110 && data);

endmodule

module four_count_shift (
    input clk,
    input reset,      // Synchronous reset
    input start_shift,
    output shift_ena,
    output start_counting);

    reg [2:0] counter_r;

    always @(posedge clk) begin
        if(reset) begin
            counter_r <= 3'b000;
        end
        else if(counter_r == 3'b100) counter_r <= 3'b100;
        else if(start_shift) counter_r <= counter_r + 1;
        else counter_r <= counter_r;
    end

    assign shift_ena = (counter_r < 4);
    assign start_counting = (counter_r == 3'b100);

endmodule
