module calculator_top (
    input  [3:0] A, B,
    input  [1:0] sel,
    output reg [7:0] result
);
    wire [3:0] add_sum, sub_diff, div_q;
    wire [7:0] mul_out;
    wire add_cout, sub_borrow;

    ripple_adder_4bit ADD (A, B, 1'b0, add_sum, add_cout);
    subtractor_4bit   SUB (A, B, sub_diff, sub_borrow);
    multiplier_4bit   MUL (A, B, mul_out);
    divider_4bit      DIV (A, B, div_q);

    always @(*) begin
        case (sel)
            2'b00: result = {4'b0000, add_sum};
            2'b01: result = {4'b0000, sub_diff};
            2'b10: result = mul_out;
            2'b11: result = {4'b0000, div_q};
            default: result = 8'b0;
        endcase
    end
endmodule

