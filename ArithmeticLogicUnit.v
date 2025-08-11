`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 
// Design Name: 
// Module Name: 
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ArithmeticLogicUnit (
    input wire [31:0] A,
    input wire [31:0] B,
    input wire [4:0] FunSel,
    input wire WF,
    input wire Clock,
    output reg [31:0] ALUOut,
    output reg [3:0] FlagsOut  // Z C N O
);

    wire mode16 = ~FunSel[4];
    wire [3:0] op = FunSel[3:0];

    reg [31:0] opA, opB;
    reg [31:0] result;
    reg carry;
    reg overflow;

    always @(*) begin
        if (mode16) begin
            opA = {{16{A[15]}}, A[15:0]};
            opB = {{16{B[15]}}, B[15:0]};
        end else begin
            opA = A;
            opB = B;
        end

        result = 32'b0;
        carry = 0;
        overflow = 0;

        case (op)
            4'b0000: result = opA;
            4'b0001: result = opB;
            4'b0010: result = ~opA;
            4'b0011: result = ~opB;
            4'b0100: begin
                {carry, result} = opA + opB;
                overflow = (~opA[31] & ~opB[31] & result[31]) | (opA[31] & opB[31] & ~result[31]);
            end
            4'b0101: begin
                {carry, result} = opA + opB + FlagsOut[2]; // C flag = FlagsOut[2]
                overflow = (~opA[31] & ~opB[31] & result[31]) | (opA[31] & opB[31] & ~result[31]);
            end
            4'b0110: begin
                {carry, result} = opA - opB;
                overflow = (opA[31] & ~opB[31] & ~result[31]) | (~opA[31] & opB[31] & result[31]);
            end
            4'b0111: result = opA & opB;
            4'b1000: result = opA | opB;
            4'b1001: result = opA ^ opB;
            4'b1010: result = ~(opA & opB);
            4'b1011: begin  // LSL
                result = opA << 1;
                carry = opA[31];
            end
            4'b1100: begin  // LSR
                result = opA >> 1;
                carry = opA[0];
            end
            4'b1101: begin  // ASR
                result = $signed(opA) >>> 1;
                carry = opA[0];
            end
            4'b1110: begin  // CSL (circular left shift)
                result = {opA[30:0], opA[31]};
                carry = opA[31];
            end
            4'b1111: begin  // CSR (circular right shift)
                result = {opA[0], opA[31:1]};
                carry = opA[0];
            end
        endcase

        ALUOut = result;
    end

    // Flag Update
    always @(posedge Clock) begin
        if (WF) begin
            FlagsOut[3] <= (ALUOut == 0);              // Z
            FlagsOut[2] <= carry;                      // C
            FlagsOut[1] <= mode16 ? ALUOut[15] : ALUOut[31]; // N
            FlagsOut[0] <= overflow;                   // O
        end
    end
endmodule
