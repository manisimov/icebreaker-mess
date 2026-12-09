module blink(clk, led);
   input wire clk;
   output reg led;

   reg [23:0] counter = 0;

   always @(posedge clk)
   begin
      counter <= counter + 1;
      if (counter == 24'h7FFFFF)
      begin
         led <= ~led;
         counter <= 0;
      end
   end
endmodule

