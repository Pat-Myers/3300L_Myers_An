`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2026 02:12:26 PM
// Design Name: 
// Module Name: first_sseg_driver_test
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


module first_sseg_driver_test(num,sseg,AN1,DP1);
input [2:0] num;
output [6:0] sseg;
output [7:0] AN1;
output DP1;

first_sseg_driver test(num,{0,num},1'b0,sseg,AN1,DP1);

endmodule
