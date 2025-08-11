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

module MUX4_1 (
    input  wire [31:0] in1, in2, in3, in4,
    input  wire [1:0]  sel,
    output reg  [31:0] out
);
    always @(*) begin
        case (sel)
            2'b00: out = in1;
            2'b01: out = in2;
            2'b10: out = in3;
            2'b11: out = in4;
            default: out = 32'b0;
        endcase
    end
endmodule

module MUX2_1 (
    input  wire [31:0] in0, in1,
    input  wire        sel,
    output reg  [31:0] out
);
    always @(*) out = sel ? in1 : in0;
endmodule

module ArithmeticLogicUnitSystem (
    input  wire [2:0] RF_OutASel, RF_OutBSel, RF_FunSel,
    input  wire [3:0] RF_RegSel,  RF_ScrSel,

    input  wire [4:0] ALU_FunSel,
    input  wire       ALU_WF,

    input  wire [1:0] ARF_OutCSel, ARF_OutDSel, ARF_FunSel,
    input  wire [2:0] ARF_RegSel,

    input  wire       IR_LH, IR_Write,
    input  wire       Mem_WR, Mem_CS,
    input  wire [1:0] DR_FunSel,
    input  wire       DR_E,

    input  wire [1:0] MuxASel, MuxBSel, MuxCSel,
    input  wire       MuxDSel,

    input  wire       Clock,

    output wire [15:0] Address
);
    wire [31:0] OutA, OutB, ALUOut, MuxAOut, MuxBOut, MuxDOut, DROut;
    wire [15:0] OutC, OutD, IROut;
    wire [7:0]  MuxCOut, MemOut;
    wire [3:0]  FlagsOut;

    RegisterFile RF (
        .I     (MuxBOut),
        .Clock (Clock),
        .FunSel(RF_FunSel),
        .OutASel(RF_OutASel),
        .OutBSel(RF_OutBSel),
        .RegSel(RF_RegSel),
        .ScrSel(RF_ScrSel),
        .OutA  (OutA),
        .OutB  (OutB)
    );

    ArithmeticLogicUnit ALU (
        .A       (OutA),
        .B       (OutB),
        .FunSel  (ALU_FunSel),
        .WF      (ALU_WF),
        .Clock   (Clock),
        .ALUOut  (ALUOut),
        .FlagsOut(FlagsOut)
    );

    AddressRegisterFile ARF (
        .I       (MuxBOut[15:0]),
        .Clock   (Clock),
        .FunSel  (ARF_FunSel),
        .OutCSel (ARF_OutCSel),
        .OutDSel (ARF_OutDSel),
        .RegSel  (ARF_RegSel),
        .OutC    (OutC),
        .OutD    (OutD)
    );

    InstructionRegister IR (
        .I     (MemOut),
        .Clock (Clock),
        .Write (IR_Write),
        .LH    (IR_LH),
        .IROut (IROut)
    );

    DataRegister DR (
        .I      (MuxDOut[7:0]),
        .Clock  (Clock),
        .E      (DR_E),
        .FunSel (DR_FunSel),
        .DROut  (DROut)
    );

    Memory MEM (
        .Address(OutD),
        .Data   (MuxDOut[7:0]),
        .WR     (Mem_WR),
        .CS     (Mem_CS),
        .Clock  (Clock),
        .MemOut (MemOut)
    );

    MUX4_1 MuxA (
        .in1 (ALUOut),
        .in2 ({16'b0, OutC}),
        .in3 ({24'b0, MemOut}),
        .in4 ({24'b0, IROut[7:0]}),
        .sel (MuxASel),
        .out (MuxAOut)
    );

    MUX4_1 MuxB (
        .in1 (ALUOut),
        .in2 ({16'b0, OutC}),
        .in3 ({24'b0, MemOut}),
        .in4 ({24'b0, IROut[7:0]}),
        .sel (MuxBSel),
        .out (MuxBOut)
    );

    wire [31:0] MuxCOut32;
    MUX4_1 MuxC (
        .in1 ({24'b0, ALUOut[7:0]}),
        .in2 ({24'b0, ALUOut[15:8]}),
        .in3 ({24'b0, ALUOut[23:16]}),
        .in4 ({24'b0, ALUOut[31:24]}),
        .sel (MuxCSel),
        .out (MuxCOut32)
    );
    assign MuxCOut = MuxCOut32[7:0];

    MUX2_1 MuxD (
        .in0 (OutA),
        .in1 (DROut),
        .sel (MuxDSel),
        .out (MuxDOut)
    );

    assign Address = OutD;
endmodule
