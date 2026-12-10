`timescale 1ns / 1ps

module Odd_ones_and_two_zeros(clk,reset_n,x,y);
input clk, x, reset_n;
output reg y;
reg[2:0] Q, Qnext;
 
always@(posedge clk)
begin
    if (reset_n)
        Q <= Qnext;
    else
        Q <= 0;
end

always@(*)
begin
y= 1'b0;
Qnext = Q;  

case (Q)
3'b000:
    begin
    if (x)
        Qnext = 3'b001;
    else
        Qnext = 3'b010;
    end  
3'b001:
    begin
    if(x)
        Qnext = 3'b000;
    else
        Qnext = 3'b101;
    end
3'b010:
    begin
    if (x)
        Qnext = 3'b001;
    else
        Qnext = 3'b011;
    end
3'b011:
    begin
    if(x)
        Qnext = 3'b100;
    end
3'b100:
    begin
    y = 1'b1;
    if (x)
        Qnext = 3'b011;
    end
3'b101:
    begin
    if (x)
        Qnext = 3'b000;
    else
        Qnext = 3'b100;
    end
default:
    begin
    Qnext = 3'b000;
    end
endcase
end
endmodule
