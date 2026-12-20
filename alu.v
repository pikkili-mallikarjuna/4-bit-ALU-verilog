module alu_4bit (
    input  [3:0] a,         // 4-bit Operand A
    input  [3:0] b,         // 4-bit Operand B
    input  [2:0] sel,       // 3-bit Operation Select
    output reg [3:0] result,   // 4-bit ALU Output
    output reg carry_out,   // Carry / Borrow flag
    output zero             // Zero flag (High when result is 0000)
);
    // Zero flag is high whenever the 4-bit result is 0
    assign zero = (result == 4'b0000);
    always @(*) begin
        // Default values to prevent unintended latches
        carry_out = 1'b0;
        result    = 4'b0000;

        case (sel)
            3'b000: {carry_out, result} = a + b;        // Addition
            3'b001: {carry_out, result} = a - b;        // Subtraction (carry_out = borrow)
            3'b010: result = a & b;                  // Bitwise AND
            3'b011: result = a | b;            // Bitwise OR
            3'b100: result = a ^ b;                     // Bitwise XOR
            3'b101: result = ~a;                        // Bitwise NOT (Invert A)
            3'b110: result = a << 1;                    // Logical Shift Left A by 1
            3'b111: result = a >> 1;                    // Logical Shift Right A by 1
            default: result = 4'b0000;
        endcase
    end

endmodule
