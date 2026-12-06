module fifo_mem
#(parameter int WIDTH = 8, parameter int DEPTH = 4, localparam ADDRESS_WIDTH = DEPTH > 1 ? $clog2(DEPTH) : 1)
(
    input logic clk,
    input logic wr_en,
    input logic [ADDRESS_WIDTH-1:0] wr_addr,
    input logic [ADDRESS_WIDTH-1:0] rd_addr,
    input logic [WIDTH-1:0] wr_data,
    output logic [WIDTH-1:0] rd_data
);

logic [WIDTH-1:0] data[0:DEPTH-1];

always_ff @ (posedge clk)
begin
    if(wr_en)
    begin
        data[wr_addr] <= wr_data;
    end
end

assign rd_data = data[rd_addr];
endmodule
