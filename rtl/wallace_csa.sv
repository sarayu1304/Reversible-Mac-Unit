module wallace_csa (
    input  wire [7:0] PP0,
    input  wire [7:0] PP1,
    input  wire [7:0] PP2,
    output wire [7:0] SUM,
    output wire [7:0] CARRY
);
    genvar i;

    generate
        for (i = 0; i < 8; i = i + 1) begin : CSA_BITS
            csa_cell cell_i (
                .A(PP0[i]),
                .B(PP1[i]),
                .C(PP2[i]),
                .Sum(SUM[i]),
                .Carry(CARRY[i])
            );
        end
    endgenerate
endmodule
