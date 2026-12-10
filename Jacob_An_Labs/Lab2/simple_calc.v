`timescale 1ns / 1ps

module simple_calc(x,y,op_sel,result,carry_out,overflow, neg);
input [3:0] x,y;
input [1:0] op_sel;
output [11:0] result;
output carry_out, overflow;
output neg;
wire [3:0] out;
wire [4:0] adderresult;
wire [7:0] internalresult, internalresult2;
wire [11:0] bcdout;
reg [3:0] twoc;

always@(*)
begin
if (neg == 1)
    twoc = ~out + 1;
else
    twoc = out;
end

adder_subtractor add_sub(x,y,op_sel[0], out, carry_out, overflow);
Mux_2x1_4bit modemux({carry_out,out}, {1'b0, twoc}, op_sel[0], adderresult); //this is a 5bit mux
csa_multiplier multiplier(x,y,internalresult);
Mux_2x1_12bit MainMux({3'd0, adderresult}, internalresult, op_sel[1], internalresult2); //this is a 8bit mux
bin2bcd bcd(internalresult2, result);
//and(neg, ~overflow, out[3]);
assign neg = out[3];
endmodule 