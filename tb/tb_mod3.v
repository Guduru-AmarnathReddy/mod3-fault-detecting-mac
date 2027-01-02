// Tests mod3 with all 8-bit inputs
module tb_mod3;
    reg  [7:0] x;
    wire [1:0] r;
    integer i, errors, expected;

    mod3 #(.WIDTH(8)) dut (.x(x), .r(r));

    initial begin
        errors = 0;
        for (i = 0; i < 256; i = i + 1) begin
            x = i;
            #1;
            expected = i - (i / 3) * 3;
            if (r !== expected) begin
                $display("FAIL: x=%0d r=%0d expected=%0d", i, r, expected);
                errors = errors + 1;
            end
        end
        $display("Tests = 256, Errors = %0d", errors);
        $finish;
    end
endmodule
