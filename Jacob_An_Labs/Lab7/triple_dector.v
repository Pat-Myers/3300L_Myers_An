`timescale 1ns / 1ps

module triple_dector(clk,reset_n,x,y);
input clk,reset_n,x;
output reg y;
reg[2:0] Q, Qnext;

always@(posedge clk)
begin
    if (reset_n)
        Q <= Qnext;
    else
        Q <= 3'b0;
end

always@(*)
begin
y=1'b0;
Qnext = Q;

case(Q)
3'b000:
    begin
    if (x)
        Qnext = 3'b001;
    else 
        Qnext = 3'b100;
    end
3'b001:
    begin
    if (x)
        Qnext = 3'b010;
    else
        Qnext = 3'b100;
    end
3'b010:
    begin
    if (x)
        Qnext = 3'b011;
    else
        Qnext = 3'b100;
    end
3'b011:
    begin
    y = 1'b1;
    if (~x)
        Qnext = 3'b100;
    end
3'b100:
    begin
    if (~x)
        Qnext = 3'b101;
    else 
        Qnext = 3'b001;
    end
3'b101:
    begin
    if (~x)
        Qnext = 3'b110;
    else 
        Qnext = 3'b001;
    end
3'b110:
    begin
    y = 1'b1;
    if (x)
        Qnext = 3'b001;
    end
default:
    begin
        Qnext = 0;
    end
endcase
end
endmodule
