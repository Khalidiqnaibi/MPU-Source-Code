module circular_ptr
#(parameter int DEPTH = 4, localparam ADDRESS_WIDTH = DEPTH > 1 ? $clog2(DEPTH) : 1)
(
    input logic clk,
    input logic reset_n,
    input logic enable,
    output logic [ADDRESS_WIDTH-1:0] ptr
);

always_ff @ (posedge clk)
begin
    if(!reset_n) ptr <= '0;
    else if (enable)
    begin
        if(ptr == DEPTH - 1) ptr <= '0;
        else ptr <= ptr + 1;
    end
end

endmodule