`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 09:17:58
// Design Name: 
// Module Name: uart_rx_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

`timescale 1ns/1ps

module uart_rx_tb;

    parameter CLK_FREQ = 50_000_000;
    parameter BAUD     = 115200;

    localparam BIT_CNT = CLK_FREQ / BAUD;

    localparam CLK_PERIOD = 20;

    reg clk;
    reg rst_n;
    reg rx;

    wire [7:0] rx_data;
    wire       rx_valid;

    reg [7:0] expected_data;
    reg [7:0] received_data;

    reg received_flag;

    integer pass_count;
    integer fail_count;

    // DUT
    uart_rx #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD(BAUD)
    ) DUT (
        .clk(clk),
        .rst_n(rst_n),
        .rx(rx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    // Clock generation: 50 MHz
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    // Monitor receiver output
    always @(posedge clk) begin

        if (rx_valid) begin

            received_data = rx_data;
            received_flag = 1'b1;

        end

    end

    // UART transmitter task
    task send_uart_byte(input [7:0] data);

        integer i;

        begin

            // Start bit
            @(negedge clk);
            rx = 1'b0;

            repeat(BIT_CNT)
                @(negedge clk);

            // Data bits: LSB first
            for (i = 0; i < 8; i = i + 1) begin

                rx = data[i];

                repeat(BIT_CNT)
                    @(negedge clk);

            end

            // Stop bit
            rx = 1'b1;

            repeat(BIT_CNT)
                @(negedge clk);

        end

    endtask

    // Test task
    task check_uart_byte(input [7:0] data);

        integer timeout;

        begin

            expected_data = data;
            received_flag = 0;
            received_data = 0;

            $display("----------------------------------");
            $display("Transmitting : 0x%02h", data);

            send_uart_byte(data);

            timeout = 0;

            // Wait for receiver valid signal
            while (!received_flag && timeout < 20) begin

                @(posedge clk);
                timeout = timeout + 1;

            end

            if (received_flag && received_data == expected_data) begin

                $display("Expected     : 0x%02h", expected_data);
                $display("Received     : 0x%02h", received_data);
                $display("RESULT       : PASS");

                pass_count = pass_count + 1;

            end

            else begin

                $display("Expected     : 0x%02h", expected_data);
                $display("Received     : 0x%02h", received_data);
                $display("RESULT       : FAIL");

                fail_count = fail_count + 1;

            end

            // Inter-frame idle time
            repeat(BIT_CNT)
                @(negedge clk);

        end

    endtask

    // Main test sequence
    initial begin

        clk = 0;
        rst_n = 0;
        rx = 1'b1;

        expected_data = 0;
        received_data = 0;
        received_flag = 0;

        pass_count = 0;
        fail_count = 0;

        // Reset
        repeat(5)
            @(negedge clk);

        rst_n = 1;

        repeat(5)
            @(negedge clk);

        $display("\nUART RX VERIFICATION STARTED");
        $display("Clock Frequency : %0d Hz", CLK_FREQ);
        $display("Baud Rate       : %0d", BAUD);
        $display("Bit Cycles      : %0d", BIT_CNT);

        // Test cases
        check_uart_byte(8'hA5);
        check_uart_byte(8'h55);
        check_uart_byte(8'hAA);
        check_uart_byte(8'h00);
        check_uart_byte(8'hFF);

        // Final result
        $display("\n========== TEST SUMMARY ==========");

        $display("TOTAL TESTS : %0d", pass_count + fail_count);
        $display("PASSED      : %0d", pass_count);
        $display("FAILED      : %0d", fail_count);

        if (fail_count == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: SOME TESTS FAILED");

        $display("==================================\n");

        $finish;

    end

endmodule