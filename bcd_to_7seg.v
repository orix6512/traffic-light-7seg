// BCD to 7-segment decoder (active high: 1 = segment on)
// seg[6:0] = {a, b, c, d, e, f, g}
// Values 10-15 turn the display off.

module bcd_to_7seg (
    input      [3:0] bcd,
    output reg [6:0] seg
);

    always @(*) begin
        case (bcd)
            4'd0:    seg = 7'b1111110; // a,b,c,d,e,f
            4'd1:    seg = 7'b0110000; // b,c
            4'd2:    seg = 7'b1101101; // a,b,d,e,g
            4'd3:    seg = 7'b1111001; // a,b,c,d,g
            4'd4:    seg = 7'b0110011; // b,c,f,g
            4'd5:    seg = 7'b1011011; // a,c,d,f,g
            4'd6:    seg = 7'b1011111; // a,c,d,e,f,g
            4'd7:    seg = 7'b1110000; // a,b,c
            4'd8:    seg = 7'b1111111; // a,b,c,d,e,f,g
            4'd9:    seg = 7'b1111011; // a,b,c,d,f,g
            default: seg = 7'b0000000; // off for invalid values
        endcase
    end

endmodule
