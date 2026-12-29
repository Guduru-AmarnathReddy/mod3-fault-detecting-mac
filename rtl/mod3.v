// Remainder of x divided by 3
module mod3 #(parameter WIDTH = 8) (
    input  [WIDTH-1:0] x,
    output [1:0]       r
);
    assign r = x % 3;
endmodule
