module test;
    reg clk = 0;
    reg reset;
    reg pin_input;
    wire [4:0] leds;

    always #5 clk = !clk;

    fsm f(.clk(clk), .in_event(pin_input), .rst(reset), .out_pattern(leds));

    initial begin
     $dumpfile("wave.vcd");
     $dumpvars(0, test);
    end

    initial begin
        #5;
        #10 reset=1;pin_input = 0;
        #10 reset=0;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #20;
        #10 pin_input = 1; #10 pin_input = 0;
        #30 $stop;
    end
endmodule
