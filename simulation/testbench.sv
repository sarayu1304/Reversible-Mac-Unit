 `timescale 1ns/1ps

module tb_reversible_mac;

    reg clk;
    reg reset;
    reg signed [3:0] A, B;

    wire [7:0] MAC;

    reg  [7:0] expected_mac;
   reg  [7:0] expected_product;

    reversible_mac dut (
        .clk(clk),
        .reset(reset),
        .A(A),
        .B(B),
        .MAC(MAC)
    );

    always #5 clk = ~clk;

    task apply_test;
        input  [3:0] a_in;
        input  [3:0] b_in;
        begin
            @(negedge clk);

            A = a_in;
            B = b_in;

            expected_product = a_in * b_in;
            expected_mac = expected_mac + expected_product;

            @(posedge clk);
            #1;

            $display(
                "A=%0d B=%0d Product=%0d MAC=%0d Expected=%0d",
                a_in, b_in, expected_product,
                $signed(MAC), expected_mac
            );

            if ($signed(MAC) !== expected_mac)
                $error("MAC mismatch!");

        end
    endtask

    initial begin
        clk = 1'b0;
        reset = 1'b1;
        A = 0;
        B = 0;
       expected_mac = 0;

        #12;
        reset = 1'b0;

       apply_test( 4'd3,  4'd4);
        apply_test( 4'd2,  4'd5);
        apply_test( 4'd7,  4'd2);
        apply_test( 4'd1,  4'd6);
        apply_test(-4'd3,  4'd2);
        apply_test(-4'd4, -4'd2);

     //  $display("Simulation tests completed.");
      // $finish;
      // A=4'b1010;B=4'b1000;
      // #4
      // A=4'b0111;B=4'b1000;
    end

endmodule
