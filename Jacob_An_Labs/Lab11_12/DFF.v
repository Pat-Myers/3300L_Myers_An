`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/19/2026 12:53:05 PM
// Design Name: 
// Module Name: DFF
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


module DFF(clk, reset_n, D, Q);
input clk, reset_n, D;
output reg Q;

always@(posedge clk, negedge reset_n)
begin
    if (!reset_n)
        Q = 0;
    else
        Q = D;
end
endmodule
