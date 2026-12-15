module accumulator
#(
    parameter INPUT_WIDTH = 15,
    parameter MAX_BLOCKS = 64,
    localparam ACC_WIDTH = INPUT_WIDTH + $clog2(MAX_BLOCKS)
)
(
    input logic clk,
    input logic reset_n,
    input logic enable,
    input logic clear,
    input logic signed [INPUT_WIDTH-1:0] data_in,
    output logic signed [ACC_WIDTH-1:0] accumulator
);

always_ff @ (posedge clk)
begin
    if(!reset_n) accumulator <= '0;
    else if (clear && enable) accumulator <= data_in;
    else if (clear) accumulator <= '0;
    else if (enable) accumulator <= accumulator + data_in;
end

endmodule
