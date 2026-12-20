module tb_alu_4bit;

    reg  [3:0] a, b;
    reg  [2:0] sel;
    wire [3:0] result;
    wire carry_out, zero;

    // Instantiate the ALU
    alu_4bit uut (
        .a(a),
        .b(b),
        .sel(sel),
        .result(result),
        .carry_out(carry_out),
        .zero(zero)
    );

    initial begin
        $monitor("Time=%0t | sel=%b | A=%b (%0d), B=%b (%0d) | Result=%b (%0d) | Carry=%b | Zero=%b",
                 $time, sel, a, a, b, b, result, result, carry_out, zero);

        // Test inputs: A = 10 (1010), B = 6 (0110)
        a = 4'b1010; 
        b = 4'b0110;

        sel = 3'b000; #10; // Add: 10 + 6 = 16 (Result=0000, Carry=1, Zero=1)
        sel = 3'b001; #10; // Sub: 10 - 6 = 4  (Result=0100, Carry=0, Zero=0)
        sel = 3'b010; #10; // AND: 1010 & 0110 = 0010
        sel = 3'b011; #10; // OR : 1010 | 0110 = 1110
        sel = 3'b100; #10; // XOR: 1010 ^ 0110 = 1100
        sel = 3'b101; #10; // NOT: ~1010 = 0101
        sel = 3'b110; #10; // SHL: 1010 << 1 = 0100
        sel = 3'b111; #10; // SHR: 1010 >> 1 = 0101

        $finish;
    end

endmodule


