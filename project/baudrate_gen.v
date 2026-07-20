module baudrate_gen(
    input clk,
    input rst,
    output tx_en,
    output rx_en
);

reg [12:0] tx_counter;
reg [8:0]  rx_counter;

always @(posedge clk) begin
    if (rst)
        tx_counter <= 13'd0;
    else if (tx_counter == 13'd5207)
        tx_counter <= 13'd0;
    else
        tx_counter <= tx_counter + 1'b1;
end

always @(posedge clk) begin
    if (rst)
        rx_counter <= 9'd324
;
    else if (rx_counter == 9'd324)
        rx_counter <= 9'd0;
    else
        rx_counter <= rx_counter + 1'b1;
end

assign tx_en = (tx_counter == 13'd0);
assign rx_en = (rx_counter == 9'd0);

endmodule