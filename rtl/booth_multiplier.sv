module modified_booth_multiplier (
    input  wire signed [3:0] A,
    input  wire signed [3:0] B,
    output wire signed [7:0] product,
    output wire signed [7:0] PP0,
    output wire signed [7:0] PP1
);
    wire [2:0] code0, code1;
    wire signed [2:0] op0, op1;

    booth_encoder enc0 (
        .booth_code({B[1], B[0], 1'b0}),
        .operation(op0)
    );

    booth_encoder enc1 (
        .booth_code({B[3], B[2], B[1]}),
        .operation(op1)
    );

    partial_product gen0 (
        .A(A),
        .operation(op0),
        .shift(3'd0),
        .PP(PP0)
    );

    partial_product gen1 (
        .A(A),
        .operation(op1),
        .shift(3'd2),
        .PP(PP1)
    );

    assign product = PP0 + PP1;
endmodule
