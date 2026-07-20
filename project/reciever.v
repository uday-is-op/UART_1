module receiver (
    input clk,
    input rst,
    input rx,
    input rdy_clr,
    input clk_en,          

    output reg rdy,
    output reg [7:0] data_out
);

parameter START_STATE = 2'b00;
parameter DATA_STATE  = 2'b01;
parameter STOP_STATE  = 2'b10;

reg [1:0] state;
reg [3:0] sample;
reg [2:0] index;
reg [7:0] temp_register;

always @(posedge clk) begin
    if (rst) begin
        state         <= START_STATE;
        sample        <= 4'd0;
        index         <= 3'd0;
        temp_register <= 8'd0;
        data_out      <= 8'd0;
        rdy           <= 1'b0;
    end
    else begin

        if (rdy_clr)
            rdy <= 1'b0;

        if (clk_en) begin
            case (state)

                // Wait for start bit
                START_STATE: begin
                    if (rx == 1'b0) begin
                        sample <= sample + 1'b1;

                        if (sample == 4'd15) begin
                            state         <= DATA_STATE;
                            sample        <= 4'd0;
                            index         <= 3'd0;
                            temp_register <= 8'd0;
                        end
                    end
                    else begin
                        sample <= 4'd0;
                    end
                end

                DATA_STATE: begin
                    sample <= sample + 1'b1;

                    if (sample == 4'd8)
                        temp_register[index] <= rx;

                    if (sample == 4'd15) begin
                        sample <= 4'd0;

                        if (index == 3'd7)
                            state <= STOP_STATE;
                        else
                            index <= index + 1'b1;
                    end
                end

                
                STOP_STATE: begin
                    sample <= sample + 1'b1;

                    if (sample == 4'd15) begin
                        sample   <= 4'd0;
                        state    <= START_STATE;
                        data_out <= temp_register;
                        rdy      <= 1'b1;
                    end
                end

                default: begin
                    state <= START_STATE;
                end

            endcase
        end
    end
end

endmodule