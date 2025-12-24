module calculator_tb;
    reg [3:0] A, B;
    reg [1:0] sel;
    wire [7:0] result;

    calculator_top DUT (A, B, sel, result);

    initial begin
        A = 4'd8; B = 4'd2;

        sel = 2'b00; #10;
        sel = 2'b01; #10;
        sel = 2'b10; #10;
        sel = 2'b11; #10;

        #10 $stop;
    end
endmodule

