// Predicts the mod-3 remainder of the MAC total
module residue_checker (
    input            clk,
    input            clear,
    input      [7:0] a,
    input      [7:0] b,
    output reg [1:0] pred
);
    wire [1:0] ra, rb;
    wire [3:0] sum;

    mod3 u_a (.x(a), .r(ra));
    mod3 u_b (.x(b), .r(rb));

    assign sum = ra * rb + pred;

    always @(posedge clk)
        if (clear) pred <= 2'd0;
        else       pred <= sum % 3;
endmodule
