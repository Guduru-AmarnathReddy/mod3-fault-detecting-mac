// Top module: MAC with mod-3 fault detection
module mac_safe (
    input         clk,
    input         clear,
    input  [7:0]  a,
    input  [7:0]  b,
    output [23:0] acc,
    output        error
);
    wire [1:0] pred, acc_res;

    mac_core        u_mac (.clk(clk), .clear(clear), .a(a), .b(b), .acc(acc));
    residue_checker u_chk (.clk(clk), .clear(clear), .a(a), .b(b), .pred(pred));
    mod3 #(.WIDTH(24)) u_acc (.x(acc), .r(acc_res));

    assign error = (acc_res != pred);
endmodule
