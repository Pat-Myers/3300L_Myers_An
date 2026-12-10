`timescale 1ns / 1ps

module sim();
//reg clk;
//reg [5:0] I0, I1, I2, I3, I4, I5, I6, I7;
//wire [5:0] out;
//reg [2:0] S;
//Mux_8x1_6bit uut(I0,I1,I2,I3,I4,I5,I6,I7,S,out);
//initial begin
//I0 = 1; I1 =2; I2 = 3; I3 = 4; I4 = 5; I5 = 6; I6 = 7; I7 = 8; S = 3'b000;
//#1 S = 3'b001;
//#1 S = 3'b010;
//#1 S = 3'b011;
//#1 S = 3'b100;
//#1 S = 3'b101;
//#1 S = 3'b110;
//#1 S = 3'b111;
//end




//reg clk, reset_n;
//reg [7:0] x;
//wire [6:0] sseg;
//wire [7:0] AN;
//wire DP;
//counter_application uut(clk, reset_n,x, sseg, AN, DP);
//initial begin
//reset_n=0; x= 7'd123;
//#10reset_n=1;
//end


//im chunk
reg clk, reset_n;
reg [11:0] bcd;
wire [6:0] sseg;
wire [7:0] AN;
wire DP;
sseg_driver uut(clk, reset_n,{1'b1,bcd[11:8],1'b0},{1'b1,bcd[7:4],1'b0},{1'b1,bcd[3:0],1'b0},6'b0,6'b0,6'b100011,6'b100101,6'b100111, sseg, AN, DP);
initial begin
bcd = 12'd123;reset_n=1;
#20 reset_n = 0;
#10 reset_n = 1;
end

//reg clk, reset_n;
//wire [2:0] Q;
//wire done;
//reg enable;
//timer_parameter_counter uut(clk, reset_n,enable,Q ,done);


initial begin
clk = 0;
forever begin
        #5 clk = ~clk; // Repeat indefinitely
end
end

//initial begin
//reset_n=0; enable = 1;
//#20 reset_n=1;
//#20 reset_n=0;
//#20 reset_n=1;
//#30000 reset_n=1;
//end
endmodule
