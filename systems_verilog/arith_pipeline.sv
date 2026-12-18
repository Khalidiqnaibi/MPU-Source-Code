module add_module(
    input logic [7:0] a, b,
    output logic [8:0] e
);

assign e = {a[7],a} + {b[7],b};

endmodule

module sub_module(
    input logic [8:0] e1,c,
    output logic [9:0] y
);

assign y = {e1[8],e1} - {c[8],c};
endmodule

module arith_pipeline(
    input logic signed [7:0] a,b,
    input logic signed [8:0] c,
    input logic clk,
    input logic reset,
    input logic valid_in,
    output logic valid_out,
    output logic [9:0] y
);

logic [8:0] e1,e2;
logic [9:0] y_immediate;
logic [8:0] D4C;
logic valid_intermediate;

add_module addition_module (.a(a), .b(b),.e(e1));
register_module #(.WIDTH(9)) register_1 (.data_in(e1),.enable(valid_in), .reset(reset), .clk(clk),.data_out(e2));
register_module #(.WIDTH(9)) register_forhabibiC  (.data_in(c), .data_out(D4C), .reset(reset), .clk(clk),.enable(valid_in));
sub_module subtraction_module(.e1(e2), .c(D4C), .y(y_immediate));
register_module #(.WIDTH(10)) register_2 (.data_in(y_immediate),.data_out(y),.clk(clk),.reset(reset),.enable(valid_intermediate));

always_ff @ (posedge clk) begin
    if(reset) begin
        valid_intermediate <= '0;
        valid_out <= '0;
    end
    else begin
        valid_intermediate <= valid_in;
        valid_out <= valid_intermediate;
    end
end

endmodule


