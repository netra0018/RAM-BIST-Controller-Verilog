module bist_controller (
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] ram_data,
    output wire [3:0] addr,
    output wire [7:0] ram_data_in,
    output wire ram_we,
    output reg done,
    output reg pass
);

    reg [1:0] state;
    reg [3:0] count;

    localparam IDLE = 2'b00,
               WRITE = 2'b01,
               READ = 2'b10,
               DONE = 2'b11;

    assign addr = count;
    assign ram_data_in = 8'hAA;
    assign ram_we = (state == WRITE);

    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE;
            count <= 0;
            done <= 0;
            pass <= 1;
        end else begin
            case (state)

                IDLE: begin
                    if (start) begin
                        count <= 0;
                        state <= WRITE;
                    end
                end

                WRITE: begin
                    if (count == 15) begin
                        count <= 0;
                        state <= READ;
                    end else begin
                        count <= count + 1;
                    end
                end

                READ: begin
                    if (ram_data != 8'hAA)
                        pass <= 0;

                    if (count == 15) begin
                        done <= 1;
                        state <= DONE;
                    end else begin
                        count <= count + 1;
                    end
                end

                DONE: begin
                    done <= 1;
                end

            endcase
        end
    end

endmodule