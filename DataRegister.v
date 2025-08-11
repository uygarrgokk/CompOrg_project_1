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

module DataRegister(
    input wire Clock,
    input wire E,
    input wire [1:0] FunSel,
    input wire [7:0] I,
    output reg [31:0] DROut
);

always @(posedge Clock) begin
    if (E) begin
        case (FunSel)
            2'b00: begin
                DROut[31:8]  <= {24{I[7]}};
                DROut[7:0]   <= I;
            end
            2'b01: begin
                DROut[31:8]  <= 24'b0;
                DROut[7:0]   <= I;
            end
            2'b10: begin
                DROut[31:8]  <= DROut[23:0];
                DROut[7:0]   <= I;
            end
            2'b11: begin
                DROut[23:0]  <= DROut[31:8];
                DROut[31:24] <= I;
            end
        endcase
    end
end


endmodule