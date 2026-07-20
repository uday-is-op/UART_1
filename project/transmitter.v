module transmitter (
    input        clk,
    input        rst,
    input        wr_en,
    input        tx_en,
    input  [7:0] data_in,
    output reg   tx,
    output       busy
);

parameter IDLE  = 2'b00;
parameter START = 2'b01;
parameter DATA  = 2'b10;
parameter STOP  = 2'b11;

reg [1:0] state;
reg [7:0] data;
reg [2:0] index;

always @(posedge clk) begin
    if (rst) begin
        state <= IDLE;
        tx    <= 1'b1;
        data  <= 8'd0;
        index <= 3'd0;
    end
    else if (tx_en) begin
        case (state)

            IDLE: begin
                tx <= 1'b1;
                if (wr_en) begin
                    data  <= data_in;
                    index <= 3'd0;
                    state <= START;
                end
            end

            START: begin
                tx    <= 1'b0;
                state <= DATA;
            end

            DATA: begin
                tx <= data[index];

                if (index == 3'd7)
                    state <= STOP;
                else
                    index <= index + 1'b1;
            end

            STOP: begin
                tx    <= 1'b1;
                state <= IDLE;
            end

            default: begin
                tx    <= 1'b1;
                state <= IDLE;
            end

        endcase
    end
end

assign busy = (state != IDLE);

endmodule