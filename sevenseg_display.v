// sevenseg_display.v — Multiplexed 4-Digit 7-Segment Display Driver
// Enhanced 8-Bit ALU | Basys3 FPGA | Verilog HDL
// Rajiv Gandhi Institute of Technology, Kottayam
// B.Tech ECE — Logic Circuit Design Project | 2025-26
// Authors: Joel Thomas, Mahesh Manoj, Meeralakshmi Vinod

module sevenseg_display(
    input        clk,
    input  [3:0] thou, hund, tens, ones,
    output reg [6:0] seg,
    output reg [3:0] an,
    output wire  dp
);
    assign dp = 1'b1;  // Decimal point OFF

    reg [16:0] cnt = 0;
    reg  [3:0] d;

    always @(posedge clk) cnt <= cnt + 1;

    always @(*) begin
        case (cnt[16:15])
            2'b00: begin an = 4'b1110; d = ones; end
            2'b01: begin an = 4'b1101; d = tens; end
            2'b10: begin an = 4'b1011; d = hund; end
            2'b11: begin an = 4'b0111; d = thou; end
        endcase
        case (d)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end
endmodule
