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

module AddressRegisterFile(
    input wire [15:0] I,
    input wire [1:0] OutCSel,
    input wire [1:0] OutDSel,
    input wire [1:0] FunSel,
    input wire [2:0] RegSel,
    input wire Clock,
    output reg [15:0] OutC,
    output reg [15:0] OutD
);

    wire [15:0] PC_Q, AR_Q, SP_Q;
    reg PC_E, AR_E, SP_E;

    // Enable decoding (Table 7)
    always @(*) begin
        {PC_E, AR_E, SP_E} = 3'b000;
        case (RegSel)
            3'b001: AR_E = 1;
            3'b010: SP_E = 1;
            3'b011: begin SP_E = 1; AR_E = 1; end
            3'b100: PC_E = 1;
            3'b101: begin PC_E = 1; AR_E = 1; end
            3'b110: begin PC_E = 1; SP_E = 1; end
            3'b111: begin PC_E = 1; SP_E = 1; AR_E = 1; end
        endcase
    end

    Register16bit PC(.I(I), .E(PC_E), .FunSel(FunSel), .Clock(Clock), .Q(PC_Q));
    Register16bit AR(.I(I), .E(AR_E), .FunSel(FunSel), .Clock(Clock), .Q(AR_Q));
    Register16bit SP(.I(I), .E(SP_E), .FunSel(FunSel), .Clock(Clock), .Q(SP_Q));

    always @(*) begin
        case (OutCSel)
            2'b00: OutC = PC_Q;
            2'b01: OutC = SP_Q;
            2'b10: OutC = AR_Q;
            2'b11: OutC = AR_Q;
        endcase

        case (OutDSel)
            2'b00: OutD = PC_Q;
            2'b01: OutD = SP_Q;
            2'b10: OutD = AR_Q;
            2'b11: OutD = AR_Q;
        endcase
    end
endmodule
