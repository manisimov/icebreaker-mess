module debouncer #(parameter COUNT_CYCLES = 120000) (clk, pin, rst, debounced);
    input wire clk;
    input wire pin;
    input wire rst;
    output reg debounced;

    // [1] Synchronize async input pin with two flip-flops
    reg sync_tmp, pin_synced;
    always @(posedge clk)
    begin
        if (rst) begin
            sync_tmp <= 1'b0;
            pin_synced <= 1'b0;
        end else begin
            sync_tmp <= pin;
            pin_synced <= sync_tmp;
        end
    end

    // [2] clock counter of stable signal
    reg [31:0] cnt;
    reg pin_stable;
    always @(posedge clk)
    begin
        if (rst) begin
            cnt <= 0;
            pin_stable <= 1'b0;
        end else if (pin_stable != pin_synced) begin
            if (cnt == COUNT_CYCLES - 1) begin
                pin_stable <= pin_synced;
                cnt <= 0;
            end else begin
                cnt <= cnt + 1'b1;
            end
        end else begin
            cnt <= 0;
        end
    end

    // [3] make one cycle pulse from pin_stable
    //     3-a delay pin_stable for one cycle
    reg pin_stable_d; // d - delayed
    always @(posedge clk)
    begin
        if (rst) begin
            pin_stable_d <= 1'b0;
        end else begin
            pin_stable_d <= pin_stable;
        end
    end
    //    3-b edge detector of pin_stable
    always @(posedge clk)
    begin
        if (rst) begin
            debounced <= 1'b0;
        end else begin
            debounced <= pin_stable & ~pin_stable_d;
        end
    end
endmodule
