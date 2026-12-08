module sync_fifo
#(parameter DEPTH = 4, parameter WIDTH = 8, localparam ADDRESS_WIDTH = DEPTH > 1 ? $clog2(DEPTH) : 1,localparam COUNT_WIDTH = $clog2(DEPTH + 1))
(
    input logic clk,
    input logic reset_n,
    input logic [WIDTH - 1 : 0] input_data,
    input logic input_valid,
    input logic output_ready,

    output logic [WIDTH - 1 : 0] output_data,
    output logic input_ready,
    output logic output_valid,
    output logic full,
    output logic empty
);

logic [COUNT_WIDTH - 1 : 0] count_infifo;
logic fifo_controller_push,fifo_controller_pop;
logic [ADDRESS_WIDTH - 1 : 0] read_address, write_address;



occupancy_counter #(.DEPTH(DEPTH)) counter (
    .clk(clk),
    .reset_n(reset_n),
    .push(fifo_controller_push),
    .pop(fifo_controller_pop),
    .count(count_infifo)
);

fifo_ctrl #(.DEPTH(DEPTH)) fifo_controller(
    .input_valid(input_valid),
    .output_ready(output_ready),
    .count(count_infifo),
    .reset_n(reset_n),

    .push(fifo_controller_push),
    .pop(fifo_controller_pop),
    .input_ready(input_ready),
    .output_valid(output_valid),
    .full(full),
    .empty(empty)
);

fifo_mem #(.WIDTH(WIDTH),.DEPTH(DEPTH)) fifo_memory(
    .clk(clk),
    .wr_en(fifo_controller_push),
    .wr_addr(write_address),
    .rd_addr(read_address),
    .wr_data(input_data),
    .rd_data(output_data)
);

circular_ptr #(.DEPTH(DEPTH)) read_ptr (
    .clk(clk),
    .reset_n(reset_n),
    .enable(fifo_controller_pop),
    .ptr(read_address)
);

circular_ptr #(.DEPTH(DEPTH)) write_ptr(
    .clk(clk),
    .reset_n(reset_n),
    .enable(fifo_controller_push),
    .ptr(write_address)
);

endmodule
