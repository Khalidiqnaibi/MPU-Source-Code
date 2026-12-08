module occupancy_counter
#(parameter DEPTH = 4, localparam COUNT_WIDTH = $clog2(DEPTH + 1))
(
    input logic clk,
    input logic reset_n,
    input logic push,
    input logic pop,
    output logic [COUNT_WIDTH-1:0] count 
);

always_ff @(posedge clk) begin
    if(!reset_n) count <= '0;
    else
    begin
        case ({push,pop})
            2'b00: count <= count;
            2'b01: if(count == 0) count <= count; else count <= count - 1;
            2'b10: if(count == DEPTH) count <= count; else count <= count + 1;
            2'b11: count <= count; 
            default: count <= count;
        endcase
    end 
end

endmodule
