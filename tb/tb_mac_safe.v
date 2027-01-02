// Checks mac_safe total and confirms no false alarms
module tb_mac_safe;
    reg         clk = 0;
    reg         clear;
    reg  [7:0]  a, b;
    wire [23:0] acc;
    wire        error;
    reg  [23:0] total;
    integer     i, errors;

    mac_safe dut (.clk(clk), .clear(clear), .a(a), .b(b), .acc(acc), .error(error));

    always #5 clk = ~clk;

    initial begin
        errors = 0;
        @(negedge clk); clear = 1; a = 0; b = 0;
        @(negedge clk); clear = 0; total = 0;

        for (i = 0; i < 200; i = i + 1) begin
            a = $urandom;
            b = $urandom;
            total = total + a * b;
            @(negedge clk);
            if (acc !== total || error !== 1'b0) begin
                $display("FAIL: test=%0d acc=%0d expected=%0d error=%b", i, acc, total, error);
                errors = errors + 1;
            end
        end

        $display("Tests = 200, Errors = %0d", errors);
        $finish;
    end
endmodule
