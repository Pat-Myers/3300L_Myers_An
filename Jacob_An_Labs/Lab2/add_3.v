`timescale 1ns / 1ps

module add_3(A,S);
input [3:0] A;
output reg [3:0] S;

always@(A)
begin
case(A)
4'd0: S=4'd0;
4'd1: S=4'd1;
4'd2: S=4'd2;
4'd3: S=4'd3;
4'd4: S=4'd4;
4'd5: S=4'd8;
4'd6: S=4'd9;
4'd7: S=4'd10;
4'd8: S=4'd11;
4'd9: S=4'd12;
default: S=4'd0;
endcase 
end
endmodule
