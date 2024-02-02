module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss); 

    // Second
    sec seconds (clk, reset, ena, ss);
    // Minute
    sec minutes (clk, reset, ss==8'h59, mm);
    // Hour
    hr hours (clk, reset, {mm,ss}==16'h5959, hh);

    always @(posedge clk)  begin
        if (reset) pm <= 1'b0;
        else if ({hh,mm,ss}==24'h115959 && ~pm) pm <= 1'b1;
        else if ({hh,mm,ss}==24'h115959 && pm)  pm <= 1'b0;
        else pm <= pm; 
    end

endmodule

module sec (
    input clk,
    input reset,
    input ena,
    output [7:0] ss
);

    always @(posedge clk) begin
        if (reset) begin
            ss <= 8'h00;
        end
        else if (ena) begin
            if(ss[3:0] == 4'h9) begin
                ss[3:0] <= 4'h0;
                if (ss[7:4] == 4'h5) begin
                    ss[7:4] <= 4'h0;
                end
                else ss[7:4] <= ss[7:4] + 1;
            end
            else begin
                ss[3:0] <= ss[3:0] + 1;
            end
        end
        else 
            ss <= ss; 
    end
endmodule
// We can use the submodule for sec as minute as well, so not writing it

module hr (
    input clk,
    input reset,
    input ena,
    output [7:0] hh
);

    always @(posedge clk) begin
        if (reset) begin
            hh <= 8'h12;
        end
        else if (ena) begin
            if (hh[3:0] == 4'h9) begin
                hh[3:0] <= 4'h0;
                hh[7:4] <= hh[7:4] + 1;
            end
            else if (hh == 8'h12) begin
                hh <= 8'h01;
            end
            else hh[3:0] <= hh[3:0] + 1;
        end
        else hh <= hh;
    end
endmodule