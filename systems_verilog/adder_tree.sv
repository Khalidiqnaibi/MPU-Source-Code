module adder_tree
#(
    parameter int NUM_OPERANDS = 64,
    parameter int INPUT_WIDTH = 9,

    localparam int LEVELS = $clog2(NUM_OPERANDS),
    localparam int RESULT_WIDTH = INPUT_WIDTH + $clog2(NUM_OPERANDS)
)
(
    input logic signed [INPUT_WIDTH - 1 : 0] operands [0:NUM_OPERANDS - 1],
    output logic signed [RESULT_WIDTH - 1 : 0] result
);

for (genvar level = 0; level <= LEVELS; level++)
begin : genlevel
    localparam COUNT = NUM_OPERANDS >> level;
    localparam SUM_WIDTH = INPUT_WIDTH + level;
    logic signed [SUM_WIDTH-1:0] sums [0:COUNT-1];

    if(level == 0)
    begin
        for(genvar j = 0; j < COUNT; j++)
        begin
            assign sums[j] = operands[j];
        end
    end
    else
    begin
        for(genvar i = 0; i < COUNT; i++)
        begin
            assign sums[i] = genlevel[level-1].sums[2*i] + genlevel[level-1].sums[2*i + 1];
        end
    end
end

assign result = genlevel[LEVELS].sums[0];

endmodule
