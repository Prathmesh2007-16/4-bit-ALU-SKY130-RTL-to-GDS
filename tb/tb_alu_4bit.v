`timescale 1ns/1ps

module tb_alu_4bit;

    reg [3:0] A, B;
    reg [2:0] ALU_SEL;

    wire [3:0] RESULT;
    wire CARRY;

    alu_4bit DUT (
        .A(A),
        .B(B),
        .ALU_SEL(ALU_SEL),
        .RESULT(RESULT),
        .CARRY(CARRY)
    );

    initial begin

        $dumpfile("alu_4bit.vcd");
        $dumpvars(0, tb_alu_4bit);

        $monitor("TIME=%0t | SEL=%b | A=%d | B=%d | RESULT=%d | CARRY=%b",
                  $time, ALU_SEL, A, B, RESULT, CARRY);

        A = 4'd9;
        B = 4'd5;

        ALU_SEL = 3'b000; #10;
        ALU_SEL = 3'b001; #10;
        ALU_SEL = 3'b010; #10;
        ALU_SEL = 3'b011; #10;
        ALU_SEL = 3'b100; #10;
        ALU_SEL = 3'b101; #10;
        ALU_SEL = 3'b110; #10;
        ALU_SEL = 3'b111; #10;

        $finish;

    end

endmodule
