module multiplier_4bit (
    input  [3:0] a, b,
    output [7:0] product
);
    wire [3:0] p0, p1, p2, p3;

    assign p0 = a & {4{b[0]}};
    assign p1 = a & {4{b[1]}};
    assign p2 = a & {4{b[2]}};
    assign p3 = a & {4{b[3]}};

    assign product = p0 +
                     (p1 << 1) +
                     (p2 << 2) +
                     (p3 << 3);
endmodule

