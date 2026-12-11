module carry_skip_adder (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire Cin,
    output wire [7:0] Sum,
    output wire Cout
);
    wire [7:0] P, G;
    wire [8:0] C;

    assign P = A ^ B;
    assign G = A & B;
    assign C[0] = Cin;

    genvar i;

    generate
        for (i = 0; i < 8; i = i + 1) begin : ADD_BITS

            assign Sum[i] = P[i] ^ C[i];

            if ((i % 4) == 3) begin : GROUP_END
                wire group_p;
                wire group_g;

                assign group_p = &P[i-3 +: 4];

                assign group_g =
                    G[i] |
                    (P[i] & G[i-1]) |
                    (P[i] & P[i-1] & G[i-2]) |
                    (P[i] & P[i-1] & P[i-2] & G[i-3]);

                assign C[i+1] =
                    group_g | (group_p & C[i-3]);
            end
            else begin : RIPPLE
                assign C[i+1] =
                    G[i] | (P[i] & C[i]);
            end

        end
    endgenerate

    assign Cout = C[8];
endmodule
