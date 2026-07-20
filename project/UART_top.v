`timescale 1ns / 1ps

module uart_top(
    input clk,
    input rst,

    // TX
    input [7:0] tx_data,
    input tx_start,
    output tx_busy,
    output tx,

    // RX
    input rx,
    output [7:0] rx_data,
    output rx_done,
    input rx_clr
);

wire tx_en;
wire rx_en;

baudrate_gen baud_gen(
    .clk(clk),
    .rst(rst),
    .tx_en(tx_en),
    .rx_en(rx_en)
);

transmitter tx_unit(
    .clk(clk),
    .rst(rst),
    .wr_en(tx_start),
    .tx_en(tx_en),
    .data_in(tx_data),
    .tx(tx),
    .busy(tx_busy)
);

receiver rx_unit(
    .clk(clk),
    .rst(rst),
    .rx(rx),
    .rdy_clr(rx_clr),
    .clk_en(rx_en),
    .rdy(rx_done),
    .data_out(rx_data)
);

endmodule