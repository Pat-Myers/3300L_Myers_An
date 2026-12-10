`timescale 1ns / 1ps

module VendingMachine(clk, reset_n, Q, D, N, dis, r5, r10, r20, W, sseg, AN, DP, ledq, ledd, ledn, red, green);
input clk, reset_n;
input Q, D, N, dis;
output r5, r10, r20, W;
output [6:0] sseg;
output [7:0] AN;
output DP;
output ledq, ledd, ledn;
output red, green;
wire[7:0] PayAmount, ChangeAmount;

wire bQ;
wire bD;
wire bN;
wire bdis;
button Qbutton(.clk(clk), .reset_n(reset_n), .noisy(Q), .n_edge(bQ));
button Dbutton(.clk(clk), .reset_n(reset_n), .noisy(D), .n_edge(bD));
button Nbutton(.clk(clk), .reset_n(reset_n), .noisy(N), .n_edge(bN));
button disbutton(.clk(clk), .reset_n(reset_n), .noisy(dis), .debounced(bdis));

FSMvending vending(clk, reset_n, bQ, bD, bN, bdis, r5, r10, r20, W, PayAmount, ChangeAmount);

wire[11:0] Pbcd, Cbcd;
bin2bcd Payed(PayAmount, Pbcd);
bin2bcd Change(ChangeAmount, Cbcd);

sseg_driver driver(clk, reset_n,6'b0,6'b0,{W,Cbcd[7:4],1'b1},{W,Cbcd[3:0],1'b1},6'b0,6'b0,{1'b1,Pbcd[7:4],1'b1},{1'b1,Pbcd[3:0],1'b1}, sseg, AN, DP);

rgb_driver rgb(.clk(clk), .reset_n(reset_n), .green_duty({8{W}}), .red_duty({8{(~W)}}), .red_LED(red), .green_LED(green));

assign ledq = Q;
assign ledd = D;
assign ledn = N;
endmodule
