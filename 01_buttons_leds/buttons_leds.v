module buttons(leds ,buttons, led_r, led_g, ubutton);
   output wire [4:0] leds;
   input wire [2:0] buttons;
   output wire       led_r;
   output wire       led_g;
   input wire ubutton;

   assign leds[0] = buttons[0];
   assign leds[1] = buttons[1];
   assign leds[2] = buttons[2];
   assign leds[3] = buttons[0] & buttons[1];
   assign leds[4] = buttons[1] & buttons[2];
   assign led_r   = ~(buttons[1] & (~ubutton));
   assign led_g   = ~(buttons[0] & (~ubutton));
endmodule
