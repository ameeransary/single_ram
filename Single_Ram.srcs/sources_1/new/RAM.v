`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.10.2025 12:39:47
// Design Name: 
// Module Name: RAM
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


module RAM(input [15:0]Din,
input [2:0]Address,
input CLK,Write,EN, 
output reg [15:0]Dout);
reg[15:0]Ram[7:0];
initial begin
Dout<=0;
end
always@(posedge CLK)
begin
if(EN)
begin
if(Write)
Ram[Address]<=Din;
else
Dout<=Ram[Address];
end
end
endmodule
