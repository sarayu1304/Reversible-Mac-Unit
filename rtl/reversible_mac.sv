# Code

module reversible_mac (
    input  wire clk,
    input  wire reset,
    input  wire enable,

    input  wire signed [3:0] A,
    input  wire signed [3:0] B,

    output wire [7:0] MAC
);

    wire signed [7:0] pp0, pp1;
    wire signed [7:0] direct_product;

    wire [7:0] wallace_sum;
    wire [7:0] wallace_carry;
    wire [7:0] product_from_wallace;
    wire wallace_cout;

    // Modified Booth Multiplier
    modified_booth_multiplier multiplier (
        .A(A),
        .B(B),
        .product(direct_product),
        .PP0(pp0),
        .PP1(pp1)
    );

    // Wallace CSA
    wallace_csa wallace (
        .PP0(pp0),
        .PP1(pp1),
        .PP2(8'b0),
        .SUM(wallace_sum),
        .CARRY(wallace_carry)
    );

    // Carry Skip Adder
    carry_skip_adder final_adder (
        .A(wallace_sum),
        .B(wallace_carry << 1),
        .Cin(1'b0),
        .Sum(product_from_wallace),
        .Cout(wallace_cout)
    );

    // Enabled Accumulator
    accumulator acc (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .product(product_from_wallace),
        .mac_result(MAC)
    );

endmodule
