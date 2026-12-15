
module fault_injector (
    input wire [7:0] ram_data,
    input wire [3:0] addr,
    input wire fault_enable,
    input wire [3:0] fault_addr,
    output wire [7:0] faulty_data
);

    assign faulty_data =
        (fault_enable && addr == fault_addr)
        ? (ram_data ^ 8'h01)
        : ram_data;

endmodule

