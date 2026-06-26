// debounce_onepulse.v — Button Bounce Eliminator
// Enhanced 8-Bit ALU | Basys3 FPGA | Verilog HDL
// Rajiv Gandhi Institute of Technology, Kottayam
// B.Tech ECE — Logic Circuit Design Project | 2025-26
// Authors: Joel Thomas, Mahesh Manoj, Meeralakshmi Vinod

module debounce_onepulse #(parameter DBNC = 1_000_000)(
    input  clk, btn_raw,
    output reg btn_pulse
);
    reg [19:0] cnt    = 0;
    reg        stable = 0, prev = 0;

    always @(posedge clk) begin
        if (btn_raw != stable) begin
            cnt <= cnt + 1;
            if (cnt >= DBNC-1) begin
                stable <= btn_raw;
                cnt    <= 0;
            end
        end else
            cnt <= 0;
        btn_pulse <= (stable & ~prev);
        prev <= stable;
    end
endmodule
