`timescale 1ns / 1ps

module flipflop (D, E, Clock, Q);
input D, Clock, E;
output reg Q;
always @(posedge Clock)
if (E)
Q = D;
else
Q = Q;
endmodule
