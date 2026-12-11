
module accumulator (
    input  wire       clk,
    input  wire       reset,
    input  wire       enable,
    input  wire [7:0] product,
    output reg  [7:0] mac_result
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            mac_result <= 8'd0;
        else if (enable)
            mac_result <= mac_result + product;
    end

endmodule
