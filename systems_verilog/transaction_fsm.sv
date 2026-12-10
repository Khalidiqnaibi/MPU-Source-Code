typedef enum logic [1:0] {
    IDLE,
    REQUEST,
    WAIT_RESPONSE,
    DONE
} state_t;

module transaction_fsm
(
    input logic clk,
    input logic reset_n,
    input logic start,
    input logic request_ready,
    input logic response_valid,
    input logic output_ready,

    output logic request_valid,
    output logic busy,
    output logic output_valid
);

state_t current_state, next_state;

always_ff @ (posedge clk) begin
    if(!reset_n)
        begin
            current_state <= IDLE;
        end
    else
        begin
            current_state <= next_state;
        end
end

always_comb begin
    next_state = current_state;

    case (current_state)
    IDLE: if(start) next_state = REQUEST;
    REQUEST: if(request_ready) next_state = WAIT_RESPONSE;
    WAIT_RESPONSE: if(response_valid) next_state = DONE;
    DONE: if(output_ready) next_state = IDLE;
    default: next_state = IDLE;
    endcase
end

assign busy = (current_state != IDLE);
assign output_valid = (current_state == DONE);
assign request_valid = (current_state == REQUEST);

endmodule
