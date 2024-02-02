module top_module( 
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum );
    
    genvar i;
    
    wire [3:0]cinw, coutw;
    assign cinw = {coutw[2:0], cin};
    assign cout = coutw[3];
    
    generate
        for (i=0; i<4; i++)
            begin:BCD_adder
                bcd_fadd adder(a[4*i+3-:4], b[4*i+3-:4], cinw[i], coutw[i], sum[4*i+3-:4]);
            end
    endgenerate

endmodule