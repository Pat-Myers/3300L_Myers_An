`timescale 1ns / 1ps

module prior_encoder_test(s,f,z,AN);
input [15:0] s;
output [6:0] f;
output z;
output [7:0] AN;
assign AN = 8'b11111110;
wire [3:0] PEncoderOut;


priority_encoder_generic pencode16x4(s,z,PEncoderOut);
hex2sseg tosseg(PEncoderOut, f);

endmodule
