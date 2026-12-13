//======================================================================
// uart_top.v
// UART 8N1: transmitter + receiver + byte counter.
// Synthesizable RTL (Verilog-2001). No delays, no initial blocks in DUT.
//
// Simulation testbench at the bottom, enabled with: -DSIM
//   iverilog -DSIM -o uart.vvp uart_top.v && vvp uart.vvp
//======================================================================
`timescale 1ns/1ps

module uart_top #(
    parameter integer CLK_HZ    = 50_000_000,
    parameter integer BAUD      = 115200,
    parameter integer DATA_BITS = 8
) (
    input  wire                  clk,
    input  wire                  rst_n,

    // transmit side
    input  wire [DATA_BITS-1:0]  tx_data,
    input  wire                  tx_valid,
    output wire                  tx_ready,
    output wire                  tx,

    // receive side
    input  wire                  rx,
    output reg  [DATA_BITS-1:0]  rx_data,
    output reg                   rx_valid,
    output reg   [3:0]           rx_errors,      // [0]=start, [1]=framing
    output reg   [7:0]           rx_byte_count
);

    // CLKS_PER_BIT must be an integer >= 4 for reliable mid-bit sampling
    localparam integer CLKS_PER_BIT = (CLK_HZ + BAUD/2) / BAUD;

    //------------------------------------------------------------------
    // Transmitter: shift out {stop, data, start} one bit per bit-period
    //------------------------------------------------------------------
    localparam [1:0] TX_IDLE  = 2'd0,
                     TX_SHIFT = 2'd1;

    reg [DATA_BITS+1:0] tx_frame;      // {stop, data[..0], start}
    reg [4:0]           tx_bits_left;
    reg [15:0]          tx_cnt;
    reg [1:0]           tx_state;
    reg                 tx_line;

    assign tx       = tx_line;
    assign tx_ready = (tx_state == TX_IDLE);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_state     <= TX_IDLE;
            tx_frame     <= {DATA_BITS+2{1'b1}};
            tx_bits_left <= 5'd0;
            tx_cnt       <= 16'd0;
            tx_line      <= 1'b1;
        end else begin
            case (tx_state)

                TX_IDLE: begin
                    tx_line <= 1'b1;
                    tx_cnt  <= 16'd0;
                    if (tx_valid) begin
                        tx_line      <= 1'b0;                    // start bit now
                        tx_frame     <= {1'b0, 1'b1, tx_data};   // rest, LSB first
                        tx_bits_left <= DATA_BITS + 1;           // data bits + stop
                        tx_state     <= TX_SHIFT;
                    end
                end

                TX_SHIFT: begin
                    if (tx_cnt == CLKS_PER_BIT-1) begin
                        tx_cnt   <= 16'd0;
                        tx_line  <= tx_frame[0];
                        tx_frame <= {1'b0, tx_frame[DATA_BITS+1:1]};
                        if (tx_bits_left == 1) begin
                            tx_bits_left <= 5'd0;
                            tx_state     <= TX_IDLE;
                        end else begin
                            tx_bits_left <= tx_bits_left - 5'd1;
                        end
                    end else begin
                        tx_cnt <= tx_cnt + 16'd1;
                    end
                end

                default: tx_state <= TX_IDLE;
            endcase
        end
    end

    //------------------------------------------------------------------
    // Receiver
    //------------------------------------------------------------------
    localparam [1:0] RX_IDLE  = 2'd0,
                     RX_START = 2'd1,
                     RX_DATA  = 2'd2,
                     RX_STOP  = 2'd3;

    reg [1:0]           rx_state;
    reg [DATA_BITS-1:0] rx_shift;
    reg [3:0]           rx_bit;
    reg [15:0]          rx_cnt;
    reg                 rx_sync_d;
    reg                 rx_sync;

    // two flip-flop synchronizer for the asynchronous rx pin
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_sync_d <= 1'b1;
            rx_sync   <= 1'b1;
        end else begin
            rx_sync_d <= rx;
            rx_sync   <= rx_sync_d;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_state      <= RX_IDLE;
            rx_shift      <= {DATA_BITS{1'b0}};
            rx_bit        <= 4'd0;
            rx_cnt        <= 16'd0;
            rx_data       <= {DATA_BITS{1'b0}};
            rx_valid      <= 1'b0;
            rx_errors     <= 4'd0;
            rx_byte_count <= 8'd0;
        end else begin
            rx_valid <= 1'b0;                 // one-cycle pulse

            case (rx_state)
                RX_IDLE: begin
                    rx_cnt <= CLKS_PER_BIT/2 - 1; // half a bit into the start bit
                    if (!rx_sync) rx_state <= RX_START;
                end

                RX_START: begin
                    if (rx_cnt != 0) begin
                        rx_cnt <= rx_cnt - 16'd1;
                    end else begin
                        rx_cnt <= CLKS_PER_BIT - 1;
                        if (rx_sync) begin    // glitch, not a real start bit
                            rx_errors[0] <= 1'b1;
                            rx_state     <= RX_IDLE;
                        end else begin
                            rx_bit   <= 4'd0;
                            rx_state <= RX_DATA;
                        end
                    end
                end

                RX_DATA: begin
                    if (rx_cnt != 0) begin
                        rx_cnt <= rx_cnt - 16'd1;
                    end else begin
                        rx_shift[rx_bit] <= rx_sync;
                        rx_cnt           <= CLKS_PER_BIT;
                        if (rx_bit == DATA_BITS-1) rx_state <= RX_STOP;
                        else                       rx_bit <= rx_bit + 4'd1;
                    end
                end

                RX_STOP: begin
                    if (rx_cnt != 0) begin
                        rx_cnt <= rx_cnt - 16'd1;
                    end else begin
                        rx_cnt <= CLKS_PER_BIT/2 - 1;
                        if (rx_sync) begin    // stop bit ok
                            rx_data       <= rx_shift;
                            rx_valid      <= 1'b1;
                            rx_byte_count <= rx_byte_count + 8'd1;
                            rx_errors[1]  <= 1'b0;
                        end else begin
                            rx_errors[1] <= 1'b1;
                        end
                        rx_state <= RX_IDLE;
                    end
                end

                default: rx_state <= RX_IDLE;
            endcase
        end
    end

endmodule

//======================================================================
// Self-checking testbench (simulation only)
//   iverilog -DSIM -o uart.vvp uart_top.v && vvp uart.vvp
//======================================================================
`ifdef SIM
module uart_tb;

    reg clk;
    reg rst_n;

    reg  [7:0] tx_data;
    reg        tx_valid;
    wire       tx_ready;
    wire       tx;

    wire [7:0] rx_data;
    wire       rx_valid;
    wire [3:0] rx_errors;
    wire [7:0] rx_byte_count;

    integer errors;

    // CLKS_PER_BIT = 160/10 = 16, close to a real baud/frequency ratio
    uart_top #(
        .CLK_HZ(160),
        .BAUD(10),
        .DATA_BITS(8)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .tx_data(tx_data),
        .tx_valid(tx_valid),
        .tx_ready(tx_ready),
        .tx(tx),
        .rx(tx),                 // loopback
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .rx_errors(rx_errors),
        .rx_byte_count(rx_byte_count)
    );

    always #5 clk = ~clk;

    task send_byte(input [7:0] data);
        begin
            @(posedge clk);
            while (!tx_ready) @(posedge clk);
            tx_data  <= data;
            tx_valid <= 1'b1;
            @(posedge clk);
            tx_valid <= 1'b0;
        end
    endtask

    task expect_byte(input [7:0] exp);
        integer timeout;
        begin
            timeout = 0;
            while (!rx_valid && timeout < 5000) begin
                @(posedge clk);
                timeout = timeout + 1;
            end
            if (!rx_valid) begin
                $display("FAIL: timeout waiting for byte %02h", exp);
                errors = errors + 1;
            end else if (rx_data !== exp) begin
                $display("FAIL: got %02h expected %02h", rx_data, exp);
                errors = errors + 1;
            end else begin
                $display("OK  : received %02h (count=%0d)", rx_data, rx_byte_count);
            end
        end
    endtask

    initial begin
        clk      = 1'b0;
        rst_n    = 1'b0;
        tx_data  = 8'h00;
        tx_valid = 1'b0;
        errors   = 0;

        repeat (4) @(posedge clk);
        rst_n <= 1'b1;
        repeat (5) @(posedge clk);

        send_byte(8'hA5);  expect_byte(8'hA5);
        send_byte(8'h3C);  expect_byte(8'h3C);
        send_byte(8'h00);  expect_byte(8'h00);
        send_byte(8'hFF);  expect_byte(8'hFF);

        if (errors == 0) $display("TEST PASSED (%0d bytes)", rx_byte_count);
        else             $display("TEST FAILED, %0d error(s)", errors);

        $finish;
    end

endmodule
`endif
