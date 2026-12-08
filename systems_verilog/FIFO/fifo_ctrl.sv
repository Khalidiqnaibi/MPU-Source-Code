module fifo_ctrl
#(parameter DEPTH = 4, localparam COUNT_WIDTH = $clog2(DEPTH + 1))
(
    input logic reset_n,
    input logic [COUNT_WIDTH -1 :0]count,
    input logic input_valid, 
    input logic output_ready, 

    output logic full,
    output logic empty,
    output logic input_ready,
    output logic output_valid,
    output logic push,
    output logic pop
);

assign full = count == DEPTH;
assign empty = count == 0;

assign input_ready = !full & reset_n;
assign output_valid = !empty & reset_n;

assign push = input_valid & input_ready;
assign pop = output_valid & output_ready;

endmodule