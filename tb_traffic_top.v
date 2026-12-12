`timescale 1ns/1ps

module tb_traffic_top;

    localparam RED_TIME    = 11;
    localparam GREEN_TIME  = 12;
    localparam YELLOW_TIME = 13;
    localparam TIMER_W     = 4;

    reg clk   = 0;
    reg reset = 1;

    wire red, yellow, green;
    wire [6:0] seg_tens, seg_ones;

    traffic_top #(
        .RED_TIME    (RED_TIME),
        .GREEN_TIME  (GREEN_TIME),
        .YELLOW_TIME (YELLOW_TIME),
        .TIMER_W     (TIMER_W)
    ) dut (
        .clk      (clk),
        .reset    (reset),
        .red      (red),
        .yellow   (yellow),
        .green    (green),
        .seg_tens (seg_tens),
        .seg_ones (seg_ones)
    );

    always #5 clk = ~clk;

    always @(posedge clk)
        $strobe("T=%0t green=%0b red=%0b yellow=%0b seg_tens=%b seg_ones=%b remain=%0d",
                $time, green, red, yellow, seg_tens, seg_ones, dut.remaining);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;

        #20  reset = 0;
        #720 $finish;
    end

endmodule
