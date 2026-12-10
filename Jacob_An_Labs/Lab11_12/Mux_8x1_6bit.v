`timescale 1ns / 1ps

module Mux_8x1_6bit(I0,I1,I2,I3,I4,I5,I6,I7,S,f);
input [5:0] I0, I1, I2, I3, I4, I5, I6, I7;
input [2:0] S;
output reg [5:0] f;

always@(S)
begin
case(S)
3'b000: f = I0;
3'b001: f = I1;
3'b010: f = I2;
3'b011: f = I3;
3'b100: f = I4;
3'b101: f = I5;
3'b110: f = I6;
3'b111: f = I7;
endcase 
end

endmodule
