module top (clk, state_button, reset_button, leds);
    input wire clk;
    input wire state_button;
    input wire reset_button;
    output wire [4:0] leds;

    wire reset_button_neg;
    assign reset_button_neg = ~reset_button;

    // blink test pattern
   reg blink_value;

   reg [23:0] counter = 0;
   always @(posedge clk)
   begin
      counter <= counter + 1;
      if (counter == 24'h0FFFFF)
      begin
         blink_value <= ~blink_value;
         counter <= 0;
      end
   end

    wire [4:0] test_pattern;
    assign test_pattern = {5{blink_value}};

    wire debounced;
    debouncer d(.clk(clk), .pin(state_button), .rst(reset_button_neg), .debounced(debounced));
    fsm f(.clk(clk), .in_event(debounced), .rst(reset_button_neg), .in_pattern(test_pattern),.out_pattern(leds));
endmodule
