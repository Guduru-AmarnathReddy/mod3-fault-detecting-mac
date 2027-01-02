// Fault injection: flips bits in the MAC total and checks the error flag
module tb_fault;
    reg         clk = 0;
    reg         clear;
    reg  [7:0]  a, b;
    wire [23:0] acc;
    wire        error;
    integer     i, j, t;
    integer     s_total, s_det, d_total, d_det, shown;
    reg  [23:0] good;

    mac_safe dut (.clk(clk), .clear(clear), .a(a), .b(b), .acc(acc), .error(error));

    always #5 clk = ~clk;

    task load_random;
        integer n;
        begin
            @(negedge clk); clear = 1;
            @(negedge clk); clear = 0;
            for (n = 0; n < 10; n = n + 1) begin
                a = $urandom;
                b = $urandom;
                @(negedge clk);
            end
        end
    endtask

    initial begin
        s_total = 0; s_det = 0; d_total = 0; d_det = 0; shown = 0;

        // Test 1: flip one bit
        for (i = 0; i < 24; i = i + 1)
            for (t = 0; t < 10; t = t + 1) begin
                load_random;
                dut.u_mac.acc = dut.u_mac.acc ^ (24'd1 << i);
                #1;
                s_total = s_total + 1;
                if (error === 1'b1) s_det = s_det + 1;
            end

        // Test 2: flip two bits
        for (i = 0; i < 24; i = i + 1)
            for (j = i + 1; j < 24; j = j + 1)
                for (t = 0; t < 10; t = t + 1) begin
                    load_random;
                    good = dut.u_mac.acc;
                    dut.u_mac.acc = good ^ (24'd1 << i) ^ (24'd1 << j);
                    #1;
                    d_total = d_total + 1;
                    if (error === 1'b1) d_det = d_det + 1;
                    else if (shown < 3) begin
                        $display("ESCAPE: bits %0d,%0d good=%0d bad=%0d", i, j, good, acc);
                        shown = shown + 1;
                    end
                end

        $display("Single-bit: detected %0d of %0d", s_det, s_total);
        $display("Two-bit:    detected %0d of %0d", d_det, d_total);
        $finish;
    end
endmodule
