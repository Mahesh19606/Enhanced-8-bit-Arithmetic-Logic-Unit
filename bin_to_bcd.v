// bin_to_bcd.v — Double-Dabble Binary to BCD Converter
// Enhanced 8-Bit ALU | Basys3 FPGA | Verilog HDL
// Rajiv Gandhi Institute of Technology, Kottayam
// B.Tech ECE — Logic Circuit Design Project | 2025-26
// Authors: Joel Thomas, Mahesh Manoj, Meeralakshmi Vinod

module bin_to_bcd(
    input  [15:0] bin,
    output reg [3:0] thou, hund, tens, ones
);
    integer i;
    reg [31:0] sh;

    always @(*) begin
        sh = {16'b0, bin};
        for (i = 0; i < 16; i = i+1) begin
            if (sh[19:16] >= 5) sh[19:16] = sh[19:16] + 3;
            if (sh[23:20] >= 5) sh[23:20] = sh[23:20] + 3;
            if (sh[27:24] >= 5) sh[27:24] = sh[27:24] + 3;
            if (sh[31:28] >= 5) sh[31:28] = sh[31:28] + 3;
            sh = sh << 1;
        end
        ones = sh[19:16];
        tens = sh[23:20];
        hund = sh[27:24];
        thou = sh[31:28];
    end
endmodule
