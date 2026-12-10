`timescale 1ns / 1ps

module sseg_driver(clk, reset_n,I0,I1,I2,I3,I4,I5,I6,I7, sseg, AN, DP);
input clk;
input reset_n;
input [5:0] I0,I1,I2,I3,I4,I5,I6,I7;
output [6:0] sseg;
output [7:0] AN;
output DP;
wire done;
wire [2:0] index;
wire null;
wire [3:0] null2;
wire [5:0] muxout;
timer_parameter tp(clk, reset_n, 1'b1, done);
timer_parameter_counter tpc(done, reset_n, 1'b1, index, null);
Mux_8x1_6bit mux(I0,I1,I2,I3,I4,I5,I6,I7,index,muxout);
decoder_generic d8x3(index,muxout[5],AN);
hex2sseg h2s(muxout[4:1], sseg);
assign DP = muxout[0];
endmodule
