
module zedboard_mac_top (
    input  wire       clk,
    input  wire       btn_center,
    input  wire       btn_right,
    input  wire [7:0] sw,
    output wire [7:0] led
);

    wire signed [3:0] A = sw[3:0];
    wire signed [3:0] B = sw[7:4];

    // Button synchronizer
    reg btn_sync1 = 0;
    reg btn_sync2 = 0;

    always @(posedge clk) begin
        btn_sync1 <= btn_right;
        btn_sync2 <= btn_sync1;
    end

    // Button debounce (20 ms)
    reg [20:0] debounce_count = 0;
    reg button_stable = 0;
    reg button_stable_prev = 0;

    always @(posedge clk or posedge btn_center) begin
        if (btn_center) begin
            debounce_count <= 0;
            button_stable <= 0;
            button_stable_prev <= 0;
        end else begin

            button_stable_prev <= button_stable;

            if (btn_sync2 == button_stable) begin
                debounce_count <= 0;
            end else if (debounce_count == 21'd1999999) begin
                debounce_count <= 0;
                button_stable <= btn_sync2;
            end else begin
                debounce_count <= debounce_count + 1;
            end
        end
    end

    // One pulse per button press
    wire calculate = button_stable & ~button_stable_prev;

    // MAC output
    reversible_mac mac (
        .clk(clk),
        .reset(btn_center),
        .enable(calculate),
        .A(A),
        .B(B),
        .MAC(led)
    );

endmodule
