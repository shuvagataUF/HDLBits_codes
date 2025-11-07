module top_module ( //Unsloved
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 

  typedef enum logic [2:0] {START, RISING_S1, RISING_S2, FULL, FALLING_S1, FALLING_S2} state_t;
  state_t state, next_state;

  always_ff @(posedge clk) begin
    if(reset) begin
      state <= START;
    end else begin
      state <= next_state;
    end
  end

  always_comb begin
    next_state = state;
    fr3 = 1'b0; fr2 = 1'b0; fr1 = 1'b0; dfr = 1'b0;
    case (state)
      START: begin
              if(s == 3'b001) next_state = RISING_S1;
              fr3 = 1'b1; fr2 = 1'b1; fr1 = 1'b1; dfr = 1'b1;
            end
      RISING_S1: begin
              if(s == 3'b011) next_state = RISING_S2;
       else if(s == 3'b001) next_state = RISING_S1; 
       fr2=1; fr1=1; end
      RISING_S2: begin if(s == 3'b111) next_state <= FULL;
      else if (s == 3'b001) next_state <= FALLING_S1;
      fr1 = 1; end
      FULL: begin if(s == 3'b011) next_state <= FALLING_S2;end
      FALLING_S1: begin if(s == 3'b000) next_state <= START; else if(s == 3'b011) next_state <= RISING_S2; fr2=1; fr1=1; dfr = 1;end
      FALLING_S2: begin if(s == 3'b111) next_state <= FULL; else if(s == 3'b001) next_state <= FALLING_S1; fr1 = 1; dfr = 1;end
      default: next_state <= START;
    endcase
  end

  //assign fr3 = (state == START);
  //assign fr2 = (state == START) || (state == RISING_S1) || (state == FALLING_S1);
  //assign fr1 = (state == START) || (state == RISING_S1) || (state == FALLING_S1) || (state == RISING_S2) || (state == FALLING_S2);

  //assign dfr = (state == FALLING_S1) || (state == FALLING_S2) || (state == START);



endmodule
