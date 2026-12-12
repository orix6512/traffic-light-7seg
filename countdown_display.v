// Splits the remaining time into tens and ones digits
// and drives two 7-segment decoders. Purely combinational.

module countdown_display #(
    parameter TIMER_W = 8
) (
    input  wire [TIMER_W-1:0] remaining,
    output wire [6:0]         seg_tens,
    output wire [6:0]         seg_ones
);

    wire [3:0] tens = remaining / 10;
    wire [3:0] ones = remaining % 10;

    bcd_to_7seg u_seg_tens (
        .bcd (tens),
        .seg (seg_tens)
    );

    bcd_to_7seg u_seg_ones (
        .bcd (ones),
        .seg (seg_ones)
    );

endmodule
