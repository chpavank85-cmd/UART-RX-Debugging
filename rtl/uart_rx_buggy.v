`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 09:34:36
// Design Name: 
// Module Name: uart_rx_buggy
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

module uart_rx #(
    parameter CLK_FREQ = 50_000_000,
    parameter BAUD     = 115200
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       rx,

    output reg  [7:0] rx_data,
    output reg        rx_valid
);

    localparam BIT_CNT = CLK_FREQ / BAUD;

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;

    reg [15:0] cnt;
    reg [2:0]  idx;

    reg [7:0] shift_reg;

    reg rx_sync;
    reg rx_prev;

    // Two-flop synchronizer
    reg rx_meta;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
            rx_prev <= 1'b1;
        end
        else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
            rx_prev <= rx_sync;
        end
    end

    // UART receiver FSM
    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin
            state    <= IDLE;
            cnt      <= 0;
            idx      <= 0;
            shift_reg <= 0;
            rx_data  <= 0;
            rx_valid <= 0;
        end

        else begin

            rx_valid <= 1'b0;

            case (state)

                IDLE: begin
                    cnt <= 0;

                    if (rx_prev && !rx_sync) begin
                        state <= START;
                    end
                end

                // BUG: Waiting for a full bit period
                START: begin

                    if (cnt == BIT_CNT-1) begin

                        cnt   <= 0;
                        idx   <= 0;
                        state <= DATA;

                    end
                    else begin
                        cnt <= cnt + 1;
                    end

                end

                DATA: begin

                    if (cnt == BIT_CNT-1) begin

                        cnt <= 0;

                        shift_reg <= {rx_sync, shift_reg[7:1]};

                        idx <= idx + 1;

                        if (idx == 7) begin
                            state <= STOP;
                        end

                    end
                    else begin
                        cnt <= cnt + 1;
                    end

                end

                STOP: begin

                    if (cnt == BIT_CNT-1) begin

                        cnt <= 0;

                        if (rx_sync == 1'b1) begin
                            rx_data  <= shift_reg;
                            rx_valid <= 1'b1;
                        end

                        state <= IDLE;

                    end
                    else begin
                        cnt <= cnt + 1;
                    end

                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule

