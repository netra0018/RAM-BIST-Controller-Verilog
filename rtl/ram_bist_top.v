
module ram_bist_top (
    input wire clk,
    input wire rst,
    input wire start,
    input wire fault_enable,
    input wire [3:0] fault_addr,
    output wire done,
    output wire pass
);

    wire [3:0] addr;
    wire [7:0] data_in;
    wire [7:0] ram_data;
    wire [7:0] faulty_data;
    wire ram_we;

    ram memory (
        .clk(clk),
        .we(ram_we),
        .addr(addr),
        .din(data_in),
        .dout(ram_data)
    );

    fault_injector injector (
        .ram_data(ram_data),
        .addr(addr),
        .fault_enable(fault_enable),
        .fault_addr(fault_addr),
        .faulty_data(faulty_data)
    );

    bist_controller controller (
        .clk(clk),
        .rst(rst),
        .start(start),
        .ram_data(faulty_data),
        .addr(addr),
        .ram_data_in(data_in),
        .ram_we(ram_we),
        .done(done),
        .pass(pass)
    );

endmodule
