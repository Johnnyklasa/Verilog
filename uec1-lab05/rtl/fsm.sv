/* Copyright (C) 2025 AGH University of Krakow */

module fsm #(
    parameter logic [4:0] MAX_COUNT = 5'hc,
    parameter logic [5:0] WAIT_PERIOD= 6'h28

) (
    input logic clk,
    input logic rst_n,
    output logic done,
    input logic trigger,
    output logic led
);


/* User defined types and constants */

typedef enum  logic [1:0] {
    IDLE,
    ACTIVE,
    DELAY
} state_t;


/* Local variables and signals */

state_t state, state_nxt; 
logic [5:0] counter, counter_nxt;


/* Module internal logic */

/* State Sequencer Logic */
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        counter <= 6'b0;
    end else begin
        state <= state_nxt;
        counter <= counter_nxt;
    end
end

/* Next State Decode Logic */
always_comb begin
    state_nxt = state;
    counter_nxt = counter;

    case (state)
        IDLE: begin
            if (trigger) begin
                state_nxt = ACTIVE;
            end
        end
        ACTIVE: begin
            if (counter == MAX_COUNT) begin
                state_nxt = DELAY;
                counter_nxt = 6'b0;
            
            end else begin
                counter_nxt = counter + 1;
            end
        end
        DELAY: begin
            counter_nxt = counter + 1;
            if (counter==WAIT_PERIOD) begin
                state_nxt = IDLE;
                counter_nxt= 6'b0;
            end
            

        end    
    endcase
end

/* Output Decode Logic */
always_comb begin
    done = 1'b0;
    led = 1'b0;
    case (state)
        IDLE: ;
        ACTIVE: ;
        DELAY: begin
            done = 1'b1;
            led = counter[2];
                
        end    
    endcase
end

endmodule
