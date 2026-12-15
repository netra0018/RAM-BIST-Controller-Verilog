
`timescale 1ns/1ps

module ram_bist_tb;

    reg clk;
    reg rst;
    reg start;

    wire done;
    wire pass;

    ram_bist_top uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .done(done),
        .pass(pass)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        start = 0;

        #20;
        rst = 0;

        #10;
        start = 1;

        #10;
        start = 0;

        wait(done == 1);

        #10;
        if (pass)
            $display("TEST PASSED: RAM BIST successful");
        else
            $display("TEST FAILED: RAM BIST error");

        $finish;
    end

    initial begin
        #1000;
        $display("ERROR: Simulation timeout");
        $finish;
    end

    initial begin
        $dumpfile("ram_bist.vcd");
        $dumpvars(0, ram_bist_tb);
    end

endmodule
