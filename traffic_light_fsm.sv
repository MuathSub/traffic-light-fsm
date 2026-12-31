module traffic_light_fsm (
    input  logic clk,
    input  logic rst_n,
    input  logic tick,
    output logic red,
    output logic yellow,
    output logic green
);
    typedef enum logic [1:0] { RED, GREEN, YELLOW } state_t;
    state_t state, next_state;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= RED;
        else if (tick)
            state <= next_state;
    end

    always_comb begin
        case (state)
            RED:    next_state = GREEN;
            GREEN:  next_state = YELLOW;
            YELLOW: next_state = RED;
            default: next_state = RED;
        endcase

        red = (state == RED);
        yellow = (state == YELLOW);
        green = (state == GREEN);
    end
endmodule
