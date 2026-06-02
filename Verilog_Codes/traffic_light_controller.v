module traffic_light_controller #(
    parameter CLK_FREQ = 100_000_000  // FPGA clock frequency (e.g., 100 MHz)
) (
    input wire clk,
    input wire rst,
    output reg [11:0] leds  // LED[11:0]: W_G[11], W_Y[10], W_R[9], E_G[8], E_Y[7], E_R[6], S_G[5], S_Y[4], S_R[3], N_G[2], N_Y[1], N_R[0]
);

    // FSM states
    localparam NS_GREEN = 2'b00;
    localparam NS_YELLOW = 2'b01;
    localparam EW_GREEN = 2'b10;
    localparam EW_YELLOW = 2'b11;

    reg [1:0] cs;  // Current state
    reg [1:0] ns;  // Next state
    reg [3:0] timer;  // Countdown timer (0-9 used, max 15 possible)
    reg [3:0] next_timer;  // Next timer
    reg [31:0] clk_counter;  // Clock divider counter
    wire sec_tick;  // 1-second tick

    // Clock divider: Generate sec_tick every second
    assign sec_tick = (clk_counter == CLK_FREQ - 1);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            clk_counter <= 0;
        end else begin
            if (clk_counter == CLK_FREQ - 1) begin
                clk_counter <= 0;
            end else begin
                clk_counter <= clk_counter + 1;
            end
        end
    end

    // Block 1: Next state and next timer logic (combinational)
    always @(*) begin
        case (cs)
            NS_GREEN: begin
                if (timer == 0) begin
                    ns = NS_YELLOW;
                    next_timer = 3 - 1;
                end else begin
                    ns = NS_GREEN;
                    next_timer = timer - 1;
                end
            end
            NS_YELLOW: begin
                if (timer == 0) begin
                    ns = EW_GREEN;
                    next_timer = 10 - 1;
                end else begin
                    ns = NS_YELLOW;
                    next_timer = timer - 1;
                end
            end
            EW_GREEN: begin
                if (timer == 0) begin
                    ns = EW_YELLOW;
                    next_timer = 3 - 1;
                end else begin
                    ns = EW_GREEN;
                    next_timer = timer - 1;
                end
            end
            EW_YELLOW: begin
                if (timer == 0) begin
                    ns = NS_GREEN;
                    next_timer = 10 - 1;
                end else begin
                    ns = EW_YELLOW;
                    next_timer = timer - 1;
                end
            end
            default: begin
                ns = NS_GREEN;
                next_timer = 10 - 1;
            end
        endcase
    end

    // Block 2: Register current state and timer (sequential)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cs <= NS_GREEN;
            timer <= 10 - 1;  // Initialize to 9 (for 10 seconds)
        end else if (sec_tick) begin
            cs <= ns;
            timer <= next_timer;
        end
    end

    // Block 3: Output logic (combinational)
    always @(*) begin
        case (cs)
            NS_GREEN: leds = 12'b001_001_100_100;  // W: R, E: R, S: G, N: G
            NS_YELLOW: leds = 12'b001_001_010_010;  // W: R, E: R, S: Y, N: Y
            EW_GREEN: leds = 12'b100_100_001_001;  // W: G, E: G, S: R, N: R
            EW_YELLOW: leds = 12'b010_010_001_001;  // W: Y, E: Y, S: R, N: R
            default: leds = 12'b001_001_100_100;  // Default to NS_GREEN
        endcase
    end

endmodule