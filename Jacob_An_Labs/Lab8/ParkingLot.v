`timescale 1ns / 1ps

module ParkingLot(clk, reset_n, a, b, sseg, AN, DP, led1, led2);
input clk;
input reset_n;
input a,b;
output [6:0] sseg;
output [7:0] AN;
output DP;
output led1, led2;
wire[7:0] holdresult;
wire [11:0] bcd;
wire int;
wire outt;
wire insignal;
wire outsignal;

//button btnin(clk,a,int);
//button btnout(clk,b,outt);


InOutFSM FSM(clk, reset_n, a, b, insignal, outsignal);

assign led1 = a;
assign led2 = b;
udl_counter udl(clk, reset_n, ((outsignal&~(holdresult == 8'b00000000))|(insignal&~(holdresult == 8'b11111111))) , insignal ,1'b0, 1'b0, holdresult);
bin2bcd b2b(holdresult,bcd);
sseg_driver driver(clk, reset_n,6'b0,6'b0,6'b0,6'b0,6'b0,{1'b1,bcd[11:8],1'b1},{1'b1,bcd[7:4],1'b1},{1'b1,bcd[3:0],1'b1}, sseg, AN, DP);
endmodule
