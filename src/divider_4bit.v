module divider_4bit (
    input  [3:0] a, b,
    output reg [3:0] q
);
    always @(*) begin
        if (b == 0)
            q = 4'b0000;
        else
            q = a / b;
    end
endmodule

