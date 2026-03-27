`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.10.2025 12:58:15
// Design Name: 
// Module Name: RAM_TB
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


module RAM_TB;
reg [15:0]Din;
reg [2:0]Address;
reg CLK=0,Write,EN;
wire [15:0]Dout;
always #5 CLK=~CLK;
RAM dut(.Din(Din),.Address(Address),.CLK(CLK),.Write(Write),.EN(EN),.Dout(Dout));
integer i;
initial
begin
EN=0; Din=0;Address=0;Write=0;
#10;
EN=1;
Write=1;
for(i=0;i<8;i=i+1)
begin
@(posedge CLK);
Din= $random%256 ;
Address=i;
end 
#10;
Write=0;
for(i=0;i<8;i=i+1)
begin
@(posedge CLK);Write=0;#5;
Address=i;
$display("Dout=%0d",Dout);
#20 $finish;
end
end
endmodule
