module alu_4bit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [2:0] ALU_SEL,

    output reg  [3:0] RESULT,
    output reg        CARRY
);

    reg [4:0] TEMP;

    always @(*) begin

        RESULT = 4'b0000;
        CARRY  = 1'b0;
        TEMP   = 5'b00000;

        case (ALU_SEL)

            3'b000: begin
                TEMP = {1'b0, A} + {1'b0, B};
                RESULT = TEMP[3:0];
                CARRY = TEMP[4];
            end

            3'b001: begin
                TEMP = {1'b0, A} - {1'b0, B};
                RESULT = TEMP[3:0];
                CARRY = (A >= B);
            end

            3'b010: RESULT = A & B;

            3'b011: RESULT = A | B;

            3'b100: RESULT = A ^ B;

            3'b101: RESULT = ~A;

            3'b110: RESULT = A << 1;

            3'b111: RESULT = A >> 1;

            default: begin
                RESULT = 4'b0000;
                CARRY = 1'b0;
            end

        endcase

    end

endmodule
