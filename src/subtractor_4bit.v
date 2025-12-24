module subtractor_4bit (
    input  [3:0] a, b,
    output [3:0] diff,
    output borrow
);
    wire cout;

    ripple_adder_4bit SUB (
        a, ~b, 1'b1,
        diff, cout
    );

    assign borrow = ~cout;
endmodule

