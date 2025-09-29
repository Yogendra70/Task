`timescale 1ns/1ps
module tb_alu;

    reg [3:0] A, B;
    reg [2:0] op;
    wire [3:0] Y;
    wire carry, zero;

    // DUT instantiation
    alu uut (
        .A(A),
        .B(B),
        .op(op),
        .Y(Y),
        .carry(carry),
        .zero(zero)
    );

    initial begin
        // Monitor values
        $monitor("time=%0t | A=%b B=%b op=%b | Y=%b carry=%b zero=%b",
                  $time, A, B, op, Y, carry, zero);

        // Test Vectors
        A = 4'b0011; B = 4'b0101; op = 3'b000; #10; // Add
        A = 4'b1000; B = 4'b0011; op = 3'b001; #10; // Sub
        A = 4'b1010; B = 4'b1100; op = 3'b010; #10; // AND
        A = 4'b1010; B = 4'b1100; op = 3'b011; #10; // OR
        A = 4'b1010; B = 4'b1100; op = 3'b100; #10; // XOR
        A = 4'b1010; B = 4'b0000; op = 3'b101; #10; // NOT
        A = 4'b0011; B = 4'b0000; op = 3'b110; #10; // Shift Left
        A = 4'b1000; B = 4'b0000; op = 3'b111; #10; // Shift Right

        $finish;
    end
endmodule
