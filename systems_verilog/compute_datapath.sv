module compute_datapath
#(
    parameter int NUM_OPERANDS = 64,
    parameter int ACTIVATION_WIDTH = 8,
    parameter int MAX_BLOCKS = 64,

    localparam int STAGES = $clog2(NUM_OPERANDS),
    localparam int ACCUMULATOR_INPUT_WIDTH = ACTIVATION_WIDTH + STAGES + 1,
    localparam int RESULT_WIDTH = ACCUMULATOR_INPUT_WIDTH + $clog2(MAX_BLOCKS)
)
(
    input logic clk,
    input logic reset_n,
    input logic first_in,
    input logic last_in,
    input logic valid_in,
    input logic signed [ACTIVATION_WIDTH-1:0] activations [0:NUM_OPERANDS-1],
    input logic weights [0:NUM_OPERANDS-1],
    output logic signed [RESULT_WIDTH-1:0] result,
    output logic result_valid
);

logic signed [ACCUMULATOR_INPUT_WIDTH-1:0] dot_product_result;
logic valid_out_dot_product;
logic first_out;
logic last_out;
logic clear_accumulator_input;
assign clear_accumulator_input = first_out && valid_out_dot_product;

pipelined_dot_product
#(
    .NUM_OPERANDS(NUM_OPERANDS),
    .ACTIVATION_WIDTH(ACTIVATION_WIDTH)
)
dot_product
(
    .clk(clk),
    .reset_n(reset_n),
    .valid_in(valid_in),
    .activations(activations),
    .weights(weights),
    .result(dot_product_result),
    .valid_out(valid_out_dot_product)
);

control_pipeline #(.STAGE(STAGES))
control_first_in
(
    .clk(clk),
    .reset_n(reset_n),
    .first_in(first_in),
    .first_out(first_out)
);

control_pipeline #(.STAGE(STAGES))
control_last_in
(
    .clk(clk),
    .reset_n(reset_n),
    .first_in(last_in),
    .first_out(last_out)
);

accumulator
#(
    .INPUT_WIDTH(ACCUMULATOR_INPUT_WIDTH),
    .MAX_BLOCKS(MAX_BLOCKS)
) 
accumulator_
(
    .clk(clk),
    .reset_n(reset_n),
    .enable(valid_out_dot_product),
    .clear(clear_accumulator_input),
    .data_in(dot_product_result),
    .accumulator(result)
);

always_ff @(posedge clk) begin
    if (!reset_n)
        result_valid <= 1'b0;
    else
        result_valid <= last_out && valid_out_dot_product;
end

endmodule
