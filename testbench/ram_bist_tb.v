`timescale 1ns/1ps
module ram_bist_tb;

reg clk, rst, start, fault_enable;
reg [3:0] fault_addr;
wire done, pass;

ram_bist_top uut (
.clk(clk), .rst(rst), .start(start),
.fault_enable(fault_enable), .fault_addr(fault_addr),
.done(done), .pass(pass)
);

always #5 clk = ~clk;

initial begin
    clk=0; rst=1; start=0;
    fault_enable=0; fault_addr=5;

    #20 rst=0;
    #10 start=1;
    #10 start=0;
    wait(done);
    #10;
    if(pass) $display("TEST 1 PASSED: Normal RAM");
    else $display("TEST 1 FAILED");

    rst=1;
    #20 rst=0;
    #10 fault_enable=1;
    start=1;
    #10 start=0;
    wait(done);
    #10;
    if(!pass) $display("TEST 2 PASSED: RAM fault detected");
    else $display("TEST 2 FAILED: Fault not detected");

    $finish;
end

initial begin
    $dumpfile("ram_bist.vcd");
    $dumpvars(0,ram_bist_tb);
end

endmodule