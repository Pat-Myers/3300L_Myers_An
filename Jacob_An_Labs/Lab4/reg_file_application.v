`timescale 1ns / 1ps

module reg_file_application(clk,D,address,toggle,but,seg,an);
input clk;
input [3:0] D;
input [7:0] address;
input toggle;
input but;
output [6:0] seg;
output [7:0] an;
wire button;
reg [7:0] addressW;
reg [7:0] addressR;
wire [3:0] Q;
always@(toggle)
begin
if (toggle)
begin
addressR = address;
addressW = 0;
end
else
begin
addressR = 0;
addressW = address;
end
end
assign an = 8'b1111_1110;

button in(clk,but,button);
reg_file mem(button,D,addressW,addressR, Q);
hex2sseg sseg(Q,seg);
endmodule
