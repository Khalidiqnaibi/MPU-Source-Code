module pipelined_dot_product
#(
    parameter NUM_OPERANDS = 64,
    parameter ACTIVATION_WIDTH = 8,

    localparam SIGN_SELECTION_WIDTH = ACTIVATION_WIDTH + 1,
    localparam RESULT_WIDTH = SIGN_SELECTION_WIDTH + $clog2(NUM_OPERANDS)
)
(
    input logic clk,
    input logic reset_n,
    input logic valid_in,
    input logic signed [ACTIVATION_WIDTH - 1:0] activations [0:NUM_OPERANDS-1],
    input logic weights [0:NUM_OPERANDS-1],
    output logic signed [RESULT_WIDTH-1:0] result,
    output logic valid_out
);

logic signed [SIGN_SELECTION_WIDTH-1:0] sign_selection_output[0:NUM_OPERANDS-1];

for(genvar i = 0;i< NUM_OPERANDS ; i++)
begin : sign_selection_instantiation
    sign_select
    #(.ACTIVATION_WIDTH(ACTIVATION_WIDTH))
    lane
    (
        .activation(activations[i]),
        .weight(weights[i]),
        .product(sign_selection_output[i])
    );
end

pipelined_adder_tree
#(.NUM_OPERANDS(NUM_OPERANDS), .INPUT_WIDTH(SIGN_SELECTION_WIDTH))
adder
(
    .clk(clk),
    .reset_n(reset_n),
    .valid_in(valid_in),
    .operands(sign_selection_output),
    .result(result),
    .valid_out(valid_out)
);

endmodule
