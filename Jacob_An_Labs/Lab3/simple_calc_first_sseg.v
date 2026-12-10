`timescale 1ns / 1ps

module simple_calc_first_sseg(x,y,op_sel,digit_sel,DP2,sseg4,carry_out,overflow, neg, DP3, AN2);
input [3:0] x,y;
input [1:0] op_sel; 
input [1:0] digit_sel;
input DP2;
output [6:0] sseg4;
output carry_out, overflow;
output neg;
output DP3;
output reg [7:0] AN2;
wire [11:0] result;
wire [4:0] muxresult;
simple_calc calc(x,y,op_sel,result,carry_out,overflow, neg);
mux_4x1_nbit mux4bit(result[3:0],result[7:4],result[11:8],4'b0,digit_sel, muxresult);
first_sseg_driver segg3(digit_sel, muxresult, DP2, sseg4, 8'b0, DP3);

always@(*)
begin 
case(digit_sel)
2'b00: AN2 = 8'b11111110;
2'b01: AN2 = 8'b11111101;
2'b10: AN2 = 8'b11111011;
2'b11: AN2 = 8'b11110111;
endcase
end

endmodule
