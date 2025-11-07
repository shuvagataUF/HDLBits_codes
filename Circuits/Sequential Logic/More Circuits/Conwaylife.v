module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q ); 

    localparam WIDTH = 16;
    reg [15:0][15:0] cell_cur, cell_next;
    reg [255:0] cell_cur_1d, cell_next_1d;
    reg [15:0][15:0][3:0] cell_sum;
    reg [17:0][17:0] cell_sum_t;
    integer i, ii, j, jj, r, c, rr, cc, rj1, rj2, ri, cj;

    // Getting the value in a 2d matrix
    always @(*)begin
        for (i = 0; i<WIDTH ; i++) begin
            cell_cur[i] = cell_cur_1d[i*WIDTH +: WIDTH];
        end
    end
    // sending value to output from 2d matrix
    always @(*) begin
        for (j = 0; j< WIDTH ; j++) begin
            cell_next_1d[j*WIDTH +: WIDTH] <= cell_next[j];
        end
    end

    // taking the values into a 18*18 matrix (overlapping for computing sum)
    always @(*) begin
        for(ri=1; ri<17; ri++) begin //row wise
            for(cj=1 ; cj<17; cj++) begin
                cell_sum_t[ri][cj] = cell_cur[ri-1][cj-1];
            end
        end
        cell_sum_t[0][1 +: 16] = cell_cur[15];
        cell_sum_t[17][1 +:16] = cell_cur[0];
        cell_sum_t[0][0]   = cell_cur[15][15];
        cell_sum_t[0][17]  = cell_cur[15][0];
        cell_sum_t[17][0]  = cell_cur[0][15];
        cell_sum_t[17][17] = cell_cur[0][0];
        for ( rj1= 1; rj1<17 ; rj1++) begin //column wise (column 0)
            cell_sum_t[rj1][0] = cell_cur[rj1-1][15];
        end
        for ( rj2= 1; rj2<17 ; rj2++) begin //column wise (column 17)
            cell_sum_t[rj2][17] = cell_cur[rj2-1][0];
        end
    end
    // Computing summation for next state
    always @(*) begin
        for(rr=1; rr<17; rr++) begin
            for (cc = 1; cc<17; cc++) begin
                cell_sum[rr-1][cc-1] = cell_sum_t[rr-1][cc-1]+cell_sum_t[rr-1][cc]+cell_sum_t[rr-1][cc+1]+cell_sum_t[rr][cc-1]+cell_sum_t[rr][cc+1]+cell_sum_t[rr+1][cc-1]+cell_sum_t[rr+1][cc]+cell_sum_t[rr+1][cc+1];
            end
        end
    end


    // Result based on the sum
    // Will assign cell_next here
    always @(*) begin
        for (r = 0; r< WIDTH ; r++) begin
            for (c = 0; c<WIDTH; c++) begin
                if (cell_sum[r][c] < 2) begin
                    cell_next[r][c] = 0;
                end else if (cell_sum[r][c] == 2) begin
                    cell_next[r][c] = cell_cur[r][c];
                end else if (cell_sum[r][c] == 3) begin
                    cell_next[r][c] = 1;
                end else begin
                    cell_next[r][c] = 0;
                end
            end
        end
    end
    
    // Loading the data
    always @(posedge clk) begin
        if (load) begin
            cell_cur_1d <= data;
        end
        else begin
            cell_cur_1d <= cell_next_1d;
        end
    end

    assign q = cell_cur_1d;
    
endmodule
