module top_module( 
    input [15:0] a, b, c, d, e, f, g, h, i,
    input [3:0] sel,
    output [15:0] out 
    );

    reg [15:0] reg_out;

    always @* begin
    case (sel)
        4'd0: reg_out = a;
        4'd1: reg_out = b;
        4'd2: reg_out = c;
        4'd3: reg_out = d;
        4'd4: reg_out = e;
        4'd5: reg_out = f;
        4'd6: reg_out = g;
        4'd7: reg_out = h;
        4'd8: reg_out = i; 
        default: reg_out = {16{1'b1}};
    endcase
    end

    assign out = reg_out;

endmodule