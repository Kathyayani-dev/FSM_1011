# code for sequence detector
  ...
  module seq_detector_1011 (
    input  wire clk,
    input  wire rstn,
    input  wire in,
    output reg  out
);

    // State encoding (Moore FSM)
    parameter S0     = 3'b000; // Initial state
    parameter S1     = 3'b001; // Saw '1'
    parameter S10    = 3'b010; // Saw '10'
    parameter S101   = 3'b011; // Saw '101'
    parameter S1011  = 3'b100; // Saw '1011' (Output high here)

    reg [2:0] current_state, next_state;

    // State Register (Sequential)
    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            current_state <= S0;
        else
            current_state <= next_state;
    end

    // Next State Logic (Combinational)
    always @(*) begin
        case (current_state)
            S0: begin
                if (in) next_state = S1;
                else    next_state = S0;
            end
            S1: begin
                if (in) next_state = S1;
                else    next_state = S10;
            end
            S10: begin
                if (in) next_state = S101;
                else    next_state = S0;
            end
            S101: begin
                if (in) next_state = S1011;
                 else    next_state = S10;
            end
            S1011: begin
                if (in) next_state = S1;
                else    next_state = S10;
            end
            default: next_state = S0;
        endcase
    end

    // Output Logic (Moore: depends only on current state)
    always @(*) begin
        if (current_state == S1011)
            out = 1'b1;
        else
            out = 1'b0;
    end

endmodule
...
