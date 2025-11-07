module top_module (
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

    assign start_shifting = (cur_state == STATE_1101);

endmodule
