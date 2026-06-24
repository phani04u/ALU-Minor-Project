`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.06.2026 10:24:42
// Design Name: 
// Module Name: alu_m1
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


module alu_m1(
input [3:0] a,
input [3:0] b,
input [1:0] opcode,
output reg [3:0] y
);

always @(*)
begin
case(opcode)
2'b00:
y = a+b;
2'b01:
y = a-b;
2'b10:
y = a&b;
2'b11:
y = a|b;
endcase
end
endmodule
