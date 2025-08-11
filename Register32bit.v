`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 
// Design Name: 
// Module Name: Register32bit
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

module Register32bit (
    input wire Clock,
    input wire E,
    input wire [2:0] FunSel,
    input wire [31:0] I,
    output reg [31:0] Q
);
    always @(posedge Clock) begin
        if (E) begin
            case (FunSel)
                3'b000: Q <= Q - 1;                  // Decrement
                3'b001: Q <= Q + 1;                  // Increment
                3'b010: Q <= I;                      // Load input I
                3'b011: Q <= 32'h00000000;           // Clear
                3'b100: Q <= {24'b0, I[7:0]};       // Store lower 8 bits of I
                3'b101: Q <= {16'b0, I[15:0]};      // Store lower 16 bits of I
                3'b110: Q <= {Q[23:0], I[7:0]};     // Shift Q left, store lower 8 bits of I
                3'b111: Q <= {{16{I[15]}}, I[15:0]}; // Sign-extend lower 16 bits of I
            endcase
        end
    end
endmodule