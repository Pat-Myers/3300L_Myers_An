`timescale 1ns / 1ps

module accumulator(clk,mode,but, x, reset_n, seg, an);
input clk, mode, but;
input [3:0]x;
input reset_n;
output [6:0] seg;
output [7:0] an;
wire [3:0] internalsum;
wire [3:0] S_next;
wire button;
wire null1;
wire null2;
wire rn;

assign an = 8'b1111_1110;

button buttin(clk, but, button);
button buttinR(clk, reset_n, rn);
simple_register_load_w_reset acc(clk, button, rn, S_next, internalsum);
adder_subtractor addsub(internalsum, x, mode, S_next, null1,null2);
hex2sseg sseg(internalsum,seg);

endmodule
