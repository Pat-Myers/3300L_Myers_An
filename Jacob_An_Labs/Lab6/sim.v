`timescale 1ns / 1ps

module sim();
reg clk, reset_n;
//wire [6:0] sseg;
//wire [7:0] AN;
//wire DP;
//stopwatch uut(clk, reset_n, sseg,AN,DP);
wire [3:0] Q;
wire [2:0] Q2;
wire [2:0] Q3;
wire done;
wire donem;
wire donen;
timer_99 uut(clk,reset_n,1'b1, Q, done);
timer_59 uut2(clk, reset_n, done, Q2, donem);
timer_59 uut3(clk, reset_n, donem, Q3, donen); 

initial begin
clk = 0;
forever begin
        #5 clk = ~clk; // Repeat indefinitely
end
end

initial begin
reset_n=0;
#13 reset_n = 1;
end 

endmodule
