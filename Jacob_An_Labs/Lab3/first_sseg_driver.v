`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2026 01:54:11 PM
// Design Name: 
// Module Name: first_sseg_driver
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


module first_sseg_driver(active_digit,num,DP_ctrl,sseg,AN,DP);
input [2:0] active_digit; //never used
input [3:0] num;
input DP_ctrl;
output [6:0] sseg;
output [7:0] AN;
output DP;
wire [7:0] decoderOut;

decoder_generic decode(num, 1'b1, decoderOut);
hex2sseg sseg2(num, sseg);

assign AN = ~decoderOut;
assign DP = DP_ctrl;

endmodule
