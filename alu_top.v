// alu_top.v — Top-Level Controller + Control State Machine
// Enhanced 8-Bit ALU | Basys3 FPGA | Verilog HDL
// Rajiv Gandhi Institute of Technology, Kottayam
// B.Tech ECE — Logic Circuit Design Project | 2025-26
// Authors: Joel Thomas, Mahesh Manoj, Meeralakshmi Vinod

module alu_top(
    input        clk,
    input  [15:0] sw,
    input        btnU, btnL, btnR, btnC, btnD,
    output [15:0] led,
    output [6:0] seg,
    output [3:0] an,
    output       dp
);
    // ── Debounced button pulses ──────────────────────────────
    wire p_up, p_left, p_right, p_center, p_down;

    debounce_onepulse dU (.clk(clk), .btn_raw(btnU), .btn_pulse(p_up));
    debounce_onepulse dL (.clk(clk), .btn_raw(btnL), .btn_pulse(p_left));
    debounce_onepulse dR (.clk(clk), .btn_raw(btnR), .btn_pulse(p_right));
    debounce_onepulse dC (.clk(clk), .btn_raw(btnC), .btn_pulse(p_center));
    debounce_onepulse dD (.clk(clk), .btn_raw(btnD), .btn_pulse(p_down));

    // ── Operands from switches ───────────────────────────────
    wire [7:0] A = sw[15:8];
    wire [7:0] B = sw[7:0];

    // ── Control state registers ──────────────────────────────
    reg [2:0] unit_sel = 3'b001; // one-hot: 001=Arith, 010=Logic, 100=Shift
    reg [3:0] op_sel   = 4'd0;
    reg [3:0] op_max;            // max op_sel for current unit

    // op_max: how many ops per unit (0-indexed max)
    always @(*) begin
        case (unit_sel)
            3'b001: op_max = 4'd3; // ADD SUB MUL DIV
            3'b010: op_max = 4'd4; // AND OR XOR NOR NOT
            3'b100: op_max = 4'd3; // SHL SHR ROL ROR
            default: op_max = 4'd0;
        endcase
    end

    // ── Control FSM ─────────────────────────────────────────
    always @(posedge clk) begin
        if (p_down) begin
            // Global reset
            unit_sel <= 3'b001;
            op_sel   <= 4'd0;
        end else if (p_up) begin
            unit_sel <= 3'b001;
            op_sel   <= 4'd0;
        end else if (p_left) begin
            unit_sel <= 3'b010;
            op_sel   <= 4'd0;
        end else if (p_right) begin
            unit_sel <= 3'b100;
            op_sel   <= 4'd0;
        end else if (p_center) begin
            // Cycle operation within current unit
            if (op_sel >= op_max)
                op_sel <= 4'd0;
            else
                op_sel <= op_sel + 1;
        end
    end

    // ── ALU Core ─────────────────────────────────────────────
    wire [15:0] result;
    wire        overflow, negative;

    alu_core core (
        .A        (A),
        .B        (B),
        .unit_sel ({1'b0, unit_sel}),
        .op_sel   (op_sel),
        .result   (result),
        .overflow (overflow),
        .negative (negative)
    );

    // ── LED Outputs ──────────────────────────────────────────
    // led[15:13] = unit indicator (one-hot)
    // led[12]    = overflow flag
    // led[11:8]  = op_sel binary
    // led[7:0]   = result low byte
    assign led[15:13] = unit_sel;
    assign led[12]    = overflow;
    assign led[11:8]  = op_sel;
    assign led[7:0]   = result[7:0];

    // ── BCD Conversion ───────────────────────────────────────
    wire [3:0] thou, hund, tens, ones;

    bin_to_bcd bcd (
        .bin  (result),
        .thou (thou),
        .hund (hund),
        .tens (tens),
        .ones (ones)
    );

    // ── 7-Segment Display ────────────────────────────────────
    sevenseg_display disp (
        .clk  (clk),
        .thou (thou),
        .hund (hund),
        .tens (tens),
        .ones (ones),
        .seg  (seg),
        .an   (an),
        .dp   (dp)
    );

endmodule
