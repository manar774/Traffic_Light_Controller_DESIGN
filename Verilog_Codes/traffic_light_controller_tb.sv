module traffic_light_controller_tb;

    parameter CLK_FREQ = 1_000;  // Scaled down to 1 kHz for faster simulation (1 "second" = 1,000 cycles)


    // Signals
    logic clk;
    logic rst;
    logic [11:0] leds;
    int error_count, correct_count;
    logic [11:0] leds_expected;

    // Instantiate DUT
    traffic_light_controller #(
        .CLK_FREQ(CLK_FREQ)
    ) dut (
        .clk(clk),
        .rst(rst),
        .leds(leds)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period for 100 MHz simulation
    end

    integer i;
    initial begin
        // Initialize signals
        rst = 0;
        error_count = 0;
        correct_count = 0;

        // Assert reset
        assert_reset();

        // Simulate for two full cycles (10s NS_GREEN + 3s NS_YELLOW + 10s EW_GREEN + 3s EW_YELLOW)
        for (i = 0; i < 26 * CLK_FREQ; i = i + 1) begin  // 26 "seconds" for two cycles
            @(negedge clk);
            check_result();
        end

        // Final reset and display results
        rst = 0;
        @(negedge clk);
        $display("error_count=%0d, correct_count=%0d", error_count, correct_count);
        $stop;
    end

    // Task to assert reset
    task assert_reset();
        rst = 1;
        check_result();
        rst = 0;
        @(negedge clk);  // Ensure reset is applied for at least one cycle
    endtask : assert_reset

    // Function to model expected behavior (golden model)
    function [11:0] golden_model(input [1:0] state, input [3:0] timer);
        case (state)
            2'b00: golden_model = 12'b001_001_100_100;  // NS_GREEN: W: R, E: R, S: G, N: G
            2'b01: golden_model = 12'b001_001_010_010;  // NS_YELLOW: W: R, E: R, S: Y, N: Y
            2'b10: golden_model = 12'b100_100_001_001;  // EW_GREEN: W: G, E: G, S: R, N: R
            2'b11: golden_model = 12'b010_010_001_001;  // EW_YELLOW: W: Y, E: Y, S: R, N: R
            default: golden_model = 12'b001_001_100_100;  // Default to NS_GREEN
        endcase
    endfunction : golden_model

    // Task to check result
    task check_result();
        leds_expected = golden_model(dut.cs, dut.timer);
        repeat (1) @(negedge clk);  // Wait one cycle to allow output to stabilize

        if (leds !== leds_expected) begin
            error_count = error_count + 1;
            $display("Incorrect result at time %0t: leds=%b, expected=%b, state=%b, timer=%d", $time, leds, leds_expected, dut.cs, dut.timer);
        end else begin
            correct_count = correct_count + 1;
        end
    endtask : check_result

    // Monitoring
    initial begin
        $monitor("Time=%0t clk=%b rst=%b leds=%b leds_expected=%b state=%b",
                 $time, clk, rst, leds, leds_expected, dut.cs);
    end

endmodule