module top_module(
    input clk,
    input in,
    input areset,
    output out); //

    reg [1:0] state, next_state;
    parameter A = 0, B=1, C=2, D=3;
    // State transition logic
    always @(*) begin
        case (state)
            A: begin
                if(!in) next_state = A;
                else next_state = B;
            end
            B: begin
                if(!in) next_state = C;
                else next_state = B;
            end
            C: begin
                if(!in) next_state = A;
                else next_state = D;
            end
            D: begin
                if(!in) next_state = C;
                else next_state = B;
            end
            default: next_state = A; 
        endcase
    end

    // State flip-flops with asynchronous reset
    always @(posedge clk, posedge areset) begin
        if(areset) state <= A;
        else state <= next_state;
    end

    // Output logic
    assign out = (state == D);

endmodule
