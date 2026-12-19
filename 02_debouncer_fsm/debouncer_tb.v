module test;
    reg clk = 0;
    reg switch, reset;
    wire debounced;
    /* Make a regular pulsing clock. */
    always #5 clk = !clk;

    debouncer #(.COUNT_CYCLES(12)) d(.clk(clk), .pin(switch), .rst(reset), .debounced(debounced));

    initial begin
     $dumpfile("wave.vcd");
     $dumpvars(0, test);
    end

  initial begin
      # 10 reset=1;
      # 10 reset=0;switch=1;
      # 10 switch=1;
      # 150 switch=0;
      # 70 switch=1;
      # 20 switch=0;
      # 150;
      # 30 $stop;
  end
endmodule
