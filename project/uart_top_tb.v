`timescale 1ns/1ps

module uart_top_tb;

reg clk;
reg rst;

reg [7:0] tx_data;
reg tx_start;
wire tx_busy;
wire tx;


wire [7:0] rx_data;
wire rx_done;
reg rx_clr;

wire rx;
assign rx = tx;

uart_top dut(
    .clk(clk),
    .rst(rst),

    .tx_data(tx_data),
    .tx_start(tx_start),
    .tx_busy(tx_busy),
    .tx(tx),

    .rx(rx),
    .rx_data(rx_data),
    .rx_done(rx_done),
    .rx_clr(rx_clr)
);

// 50 MHz Clock
always #10 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    tx_data = 8'h00;
    tx_start = 0;
    rx_clr = 0;

    #100;
    rst = 0;

    
    @(posedge clk);
    tx_data = 8'hA5;
    tx_start = 1;

    @(posedge clk);
    tx_start = 0;

    wait(rx_done);

    $display("Time = %0t", $time);
    $display("Received = %h", rx_data);

    rx_clr = 1;
    @(posedge clk);
    rx_clr = 0;

    #10000;

    @(posedge clk);
    tx_data = 8'h3C;
    tx_start = 1;

    @(posedge clk);
    tx_start = 0;

    wait(rx_done);

    $display("Time = %0t", $time);
    $display("Received = %h", rx_data);

    #1000;

    $finish;

end
initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, uart_top_tb);
end
endmodule