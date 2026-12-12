// Traffic light FSM: RED -> GREEN -> YELLOW -> RED
// Each state lasts a parameterized number of clock cycles.
// Also outputs the number of cycles remaining in the current state.

module traffic_light #(
    parameter RED_TIME    = 10,
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter TIMER_W     = 4
) (
    input                    clk,
    input                    reset,      // asynchronous, active high
    output reg               red,
    output reg               yellow,
    output reg               green,
    output reg [TIMER_W-1:0] remaining
);

    // State encoding
    reg [1:0] state;
    parameter RED    = 2'b00,
              GREEN  = 2'b01,
              YELLOW = 2'b10;

    // Timer for state duration
    reg [TIMER_W-1:0] timer;

    // State transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= RED;
            timer <= 0;
        end else begin
            case (state)
                RED: begin
                    if (timer == RED_TIME - 1) begin
                        state <= GREEN;
                        timer <= 0;
                    end else
                        timer <= timer + 1;
                end

                GREEN: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= YELLOW;
                        timer <= 0;
                    end else
                        timer <= timer + 1;
                end

                YELLOW: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= RED;
                        timer <= 0;
                    end else
                        timer <= timer + 1;
                end

                default: begin
                    state <= RED;
                    timer <= 0;
                end
            endcase
        end
    end

    // Remaining time in the current state
    always @(*) begin
        case (state)
            RED:     remaining = RED_TIME    - timer;
            GREEN:   remaining = GREEN_TIME  - timer;
            YELLOW:  remaining = YELLOW_TIME - timer;
            default: remaining = 0;
        endcase
    end

    // Output logic
    always @(*) begin
        red    = 0;
        yellow = 0;
        green  = 0;

        case (state)
            RED:    red    = 1;
            GREEN:  green  = 1;
            YELLOW: yellow = 1;
        endcase
    end

endmodule
