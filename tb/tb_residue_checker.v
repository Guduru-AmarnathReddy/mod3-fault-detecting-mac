// Tests residue_checker against the full total's remainder
module tb_residue_checker;
    reg         clk = 0;
    reg         clear;
    reg  [7:0]  a, b;
    wire [1:0]  pred;
    reg  [23:0] total;
    integer     i, errors;

    residue_checker dut (.clk(clk), .clear(clear), .a(a), .b(b), .pred(pred));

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
            if (pred !== total % 3) begin
                $display("FAIL: test=%0d pred=%0d expected=%0d", i, pred, total % 3);
                errors = errors + 1;
            end
        end

        $display("Tests = 200, Errors = %0d", errors);
        $finish;
    end
endmodule
