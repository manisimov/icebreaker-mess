module fsm (clk, in_event, rst, in_pattern, out_pattern);
    input wire clk;
    input wire in_event;
    input wire rst;
    input wire [4:0] in_pattern;
    output reg [4:0] out_pattern;

    reg [3:0] state;
    reg [3:0] next_state;
    // [1] state register
    always @(posedge clk)
    begin
        if (rst) begin
            state <= 0;
        end else if (in_event) begin
            state <= next_state;
        end
    end

    // [2] next state logic
    always @(*)
    begin
        case (state)
          0: if (in_event) next_state = 1;
             else next_state = 0;
          1: if (in_event) next_state = 2;
             else next_state = 1;
          2: if (in_event) next_state = 3;
             else next_state = 2;
          3: if (in_event) next_state = 4;
             else next_state = 3;
          4: if (in_event) next_state = 5;
             else next_state = 4;
          5: if (in_event) next_state = 0;
             else next_state = 5;
          default: next_state = 0;
        endcase
    end

    // [3] output logic
    always @(*)
    begin
        case (state)
          0: out_pattern = 5'b00001;
          1: out_pattern = 5'b00010;
          2: out_pattern = 5'b00100;
          3: out_pattern = 5'b01000;
          4: out_pattern = 5'b10000;
          5: out_pattern = in_pattern;
          default: out_pattern = 5'b00000;
        endcase
    end
endmodule
