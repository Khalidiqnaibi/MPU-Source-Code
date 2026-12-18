module control_pipeline
#(parameter int STAGE = 6)
(
    input logic clk,
    input logic reset_n,
    input logic first_in,
    output logic first_out
);

    logic [STAGE - 1:0] first_pipeline;

    always_ff @ (posedge clk)
    begin
       if(!reset_n) first_pipeline <= '0;
       else
       begin

        for(int i = 0; i<STAGE;i++)
        begin
            if(i == 0) first_pipeline[i] <= first_in;
            else
            begin
                first_pipeline[i] <= first_pipeline[i-1];
            end
        end
       end
    end

    assign first_out = first_pipeline[STAGE-1];
endmodule