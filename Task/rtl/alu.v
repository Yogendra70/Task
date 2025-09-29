module alu (
    input  [3:0] A, B,       // 4-bit inputs
    input  [2:0] op,         // operation select
    output reg [3:0] Y,      // 4-bit result
    output reg carry,        // carry out (for addition/subtraction)
    output reg zero          // zero flag
);

    always @(*) begin
        carry = 0;
        case (op)
            3'b000: {carry, Y} = A + B;   // Addition
            3'b001: {carry, Y} = A - B;   // Subtraction
            3'b010: Y = A & B;            // AND
            3'b011: Y = A | B;            // OR
            3'b100: Y = A ^ B;            // XOR
            3'b101: Y = ~A;               // NOT (on A)
            3'b110: Y = A << 1;           // Shift Left
            3'b111: Y = A >> 1;           // Shift Right
            default: Y = 4'b0000;
        endcase
        zero = (Y == 4'b0000);            // Zero flag
    end
endmodule