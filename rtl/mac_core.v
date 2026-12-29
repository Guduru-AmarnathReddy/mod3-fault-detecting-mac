// 8-bit multiply-accumulate unit
module mac_core (
    input             clk,
    input             clear,
    input      [7:0]  a,
    input      [7:0]  b,
    output reg [23:0] acc
);
    always @(posedge clk)
        if (clear) acc <= 24'd0;
        else       acc <= acc + a * b;
endmodule
