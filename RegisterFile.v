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

module RegisterFile(
    input wire [31:0] I,
    input wire Clock,
    input wire [2:0] FunSel,
    input wire [2:0] OutASel,
    input wire [2:0] OutBSel,
    input wire [3:0] RegSel,
    input wire [3:0] ScrSel,
    output reg [31:0] OutA, OutB
);

    wire [31:0] R1_Q, R2_Q, R3_Q, R4_Q;
    wire [31:0] S1_Q, S2_Q, S3_Q, S4_Q;

    Register32bit R1(.I(I), .FunSel(FunSel), .Clock(Clock), .E(RegSel[3]), .Q(R1_Q));
    Register32bit R2(.I(I), .FunSel(FunSel), .Clock(Clock), .E(RegSel[2]), .Q(R2_Q));
    Register32bit R3(.I(I), .FunSel(FunSel), .Clock(Clock), .E(RegSel[1]), .Q(R3_Q));
    Register32bit R4(.I(I), .FunSel(FunSel), .Clock(Clock), .E(RegSel[0]), .Q(R4_Q));

    Register32bit S1(.I(I), .FunSel(FunSel), .Clock(Clock), .E(ScrSel[3]), .Q(S1_Q));
    Register32bit S2(.I(I), .FunSel(FunSel), .Clock(Clock), .E(ScrSel[2]), .Q(S2_Q));
    Register32bit S3(.I(I), .FunSel(FunSel), .Clock(Clock), .E(ScrSel[1]), .Q(S3_Q));
    Register32bit S4(.I(I), .FunSel(FunSel), .Clock(Clock), .E(ScrSel[0]), .Q(S4_Q));

    always @* begin
        case(OutASel)
            3'b000: OutA = R1_Q;
            3'b001: OutA = R2_Q;
            3'b010: OutA = R3_Q;
            3'b011: OutA = R4_Q;
            3'b100: OutA = S1_Q;
            3'b101: OutA = S2_Q;
            3'b110: OutA = S3_Q;
            3'b111: OutA = S4_Q;
        endcase
        
        case(OutBSel)
            3'b000: OutB = R1_Q;
            3'b001: OutB = R2_Q;
            3'b010: OutB = R3_Q;
            3'b011: OutB = R4_Q;
            3'b100: OutB = S1_Q;
            3'b101: OutB = S2_Q;
            3'b110: OutB = S3_Q;
            3'b111: OutB = S4_Q;
        endcase
    end
endmodule
