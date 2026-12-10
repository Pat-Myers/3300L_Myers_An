`timescale 1ns / 1ps

module Top(clk, reset_n, b, sseg, AN, DP, out);
input clk, reset_n, b;
output DP;
output [7:0] AN;
output [6:0] sseg;
output [4:0] out;
wire dash, dot;
wire lg, wg;
wire [4:0] registerout;
wire [3:0] Dcount;
assign out = registerout;

shiftreg register(clk, reset_n, dash^dot, dash, registerout);
udl_counter counter(clk, reset_n, dash^dot, 1'b1, (Dcount >= 4'd4), 4'b0, Dcount);
morse_decoder morse(clk, reset_n, b, dot, dash, lg, wg);

sseg_driver driver(clk, reset_n,{1'b1,Dcount,1'b1},6'b0,6'b0,{4'b1000,registerout[4],1'b1},{4'b1000,registerout[3],1'b1},{4'b1000,registerout[2],1'b1},{4'b1000,registerout[1],1'b1},{4'b1000,registerout[0],1'b1}, sseg, AN, DP);
endmodule
