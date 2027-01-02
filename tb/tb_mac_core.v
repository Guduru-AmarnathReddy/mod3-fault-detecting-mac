// Tests mac_core with 200 random input pairs
module tb_mac_core;
    reg         clk = 0;
    reg         clear;
    reg  [7:0]  a, b;
    wire [23:0] acc;
    reg  [23:0] expected;
    integer     i, errors;

    mac_core dut (.clk(clk), .clear(clear), .a(a), .b(b), .acc(acc));

    always #5 clk = ~clk;

    initial begin
        errors = 0;
        @(negedge clk); clear = 1; a = 0; b = 0;
        @(negedge clk); clear = 0; expected = 0;

        for (i = 0; i < 200; i = i + 1) begin
            a = $urandom;
            b = $urandom;
            expected = expected + a * b;
            @(negedge clk);
            if (acc !== expected) begin
                $display("FAIL: test=%0d acc=%0d expected=%0d", i, acc, expected);
                errors = errors + 1;
            end
        end

        $display("Tests = 200, Errors = %0d", errors);
        $finish;
    end
endmodule
