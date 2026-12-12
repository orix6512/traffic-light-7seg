// Top level: traffic light FSM + two-digit countdown display

module traffic_top #(
    parameter RED_TIME    = 10,
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter TIMER_W     = 4
) (
    input  wire       clk,
    input  wire       reset,
    output wire       red,
    output wire       yellow,
    output wire       green,
    output wire [6:0] seg_tens,
    output wire [6:0] seg_ones
);

    wire [TIMER_W-1:0] remaining;

    traffic_light #(
        .RED_TIME    (RED_TIME),
        .GREEN_TIME  (GREEN_TIME),
        .YELLOW_TIME (YELLOW_TIME),
        .TIMER_W     (TIMER_W)
    ) u_light (
        .clk       (clk),
        .reset     (reset),
        .red       (red),
        .yellow    (yellow),
        .green     (green),
        .remaining (remaining)
    );

    countdown_display #(
        .TIMER_W (TIMER_W)
    ) u_display (
        .remaining (remaining),
        .seg_tens  (seg_tens),
        .seg_ones  (seg_ones)
    );

endmodule
