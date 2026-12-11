module sign_select
#(parameter ACTIVATION_WIDTH = 8)
(
    input logic signed [ACTIVATION_WIDTH - 1:0] activation,
    input logic weight,
    output logic signed [ACTIVATION_WIDTH:0] product
);

logic signed [ACTIVATION_WIDTH:0] extended_activation;
logic signed [ACTIVATION_WIDTH:0] negated_activation;
assign extended_activation = {activation[ACTIVATION_WIDTH-1], activation};
assign negated_activation = ~({activation[ACTIVATION_WIDTH - 1],activation}) + 1'b1;
assign product = weight ? negated_activation : extended_activation;

endmodule