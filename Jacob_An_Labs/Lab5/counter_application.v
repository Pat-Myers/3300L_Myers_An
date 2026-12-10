`timescale 1ns / 1ps

module counter_application(clk, reset_n,x,down,up,mid, sseg, AN, DP);
input clk;
input reset_n;
input [7:0] x;
input down,up,mid;
output [6:0] sseg;
output [7:0] AN;
output DP;
wire[7:0] holdresult;
wire [11:0] bcd;
wire upt;
wire downt;
wire uplogic;
wire downlogic;
button btndown(clk,down,downt);
button btnup(clk,up,upt);
assign uplogic = upt&(~downt);
assign downlogic = upt|downt|mid;
udl_counter udl(clk, reset_n, downlogic,uplogic,mid,x,holdresult);

bin2bcd b2b(holdresult,bcd);
sseg_driver driver(clk, reset_n,6'b0,6'b0,6'b0,6'b0,6'b0,{1'b1,bcd[11:8],1'b1},{1'b1,bcd[7:4],1'b1},{1'b1,bcd[3:0],1'b1}, sseg, AN, DP);
endmodule
