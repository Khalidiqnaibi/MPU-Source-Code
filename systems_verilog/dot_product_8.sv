module dot_product_8
#(parameter int ACTIVATION_WIDTH = 8)
(
    input logic signed [ACTIVATION_WIDTH-1:0] activations [7:0],
    input logic weights [7:0],
    output logic signed [ACTIVATION_WIDTH + 3 : 0] result
);

logic signed [ACTIVATION_WIDTH:0] products [0:7];
logic signed [ACTIVATION_WIDTH+1:0] level1 [0:3];
logic signed [ACTIVATION_WIDTH+2:0] level2 [0:1];

for(genvar i = 0; i < 8;i++)
begin
    sign_select
    #(.ACTIVATION_WIDTH(ACTIVATION_WIDTH))
    lane
    (.activation(activations[i]),
    .weight(weights[i]),
    .product(products[i]));
end

for(genvar j = 0; j < 4; j++)
begin
    assign level1[j] = products[2*j] + products[2*j + 1];
end

for(genvar j = 0; j < 2;j++)
begin
    assign level2[j] = level1[2*j] + level1[2*j + 1];
end

assign result = level2[0] + level2[1];

endmodule
