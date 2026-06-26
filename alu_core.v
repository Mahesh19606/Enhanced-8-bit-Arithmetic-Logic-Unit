// alu_core.v — ALU Computation Engine
// Enhanced 8-Bit ALU | Basys3 FPGA | Verilog HDL
// Rajiv Gandhi Institute of Technology, Kottayam
// B.Tech ECE — Logic Circuit Design Project | 2025-26
// Authors: Joel Thomas, Mahesh Manoj, Meeralakshmi Vinod

module alu_core(
    input  [7:0]  A, B,
    input  [3:0]  unit_sel, op_sel,
    output reg [15:0] result,
    output reg overflow, negative
);
    always @(*) begin
        overflow = 0; negative = 0; result = 16'h0000;
        case (unit_sel)
            4'b0001: case (op_sel) // ARITHMETIC
                4'd0: begin result = {1'b0,A} + {1'b0,B}; overflow = result[8]; end
                4'd1: begin result = (A>=B) ? (A-B) : (B-A); negative = (A<B); end
                4'd2: result = A * B;
                4'd3: result = (B!=0) ? A/B : 16'hFFFF;
            endcase
            4'b0010: case (op_sel) // LOGIC
                4'd0: result = {8'b0, A & B};
                4'd1: result = {8'b0, A | B};
                4'd2: result = {8'b0, A ^ B};
                4'd3: result = {8'b0, ~(A|B)};
                4'd4: result = {8'b0, ~A};
            endcase
            4'b0100: case (op_sel) // SHIFT/ROTATE
                4'd0: result = {8'b0, A[6:0], 1'b0};   // SHL
                4'd1: result = {8'b0, 1'b0, A[7:1]};   // SHR
                4'd2: result = {8'b0, A[6:0], A[7]};   // ROL
                4'd3: result = {8'b0, A[0], A[7:1]};   // ROR
            endcase
            default: result = 16'h0000;
        endcase
    end
endmodule
