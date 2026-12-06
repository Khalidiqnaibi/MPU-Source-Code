module register_module
#(parameter WIDTH = 8)
(
    input logic [WIDTH-1:0] data_in,
    input logic enable,
    input logic reset,
    input logic clk,
    output logic [WIDTH-1:0] data_out
);

always_ff @( posedge clk ) begin
    if(reset) data_out <= `0;
    else if (enable) data_out <= data_in;
end

endmodule
