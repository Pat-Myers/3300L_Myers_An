`timescale 1ns / 1ps

module bin2bcd(bin,bcd);
input[7:0] bin;
output [11:0] bcd;
wire [3:0] out1, out2, out3, out4, out5;

//referencing the diagram this is the bottom 5 add_3
add_3 adder1({0,bin[7:5]},out1);
add_3 adder2({out1[2:0], bin[4]},out2);
add_3 adder3({out2[2:0], bin[3]},out3);
add_3 adder4({out3[2:0], bin[2]},out4);
add_3 adder5({out4[2:0], bin[1]},bcd[4:1]);

//this will be the upper two add_3
add_3 adder6({0,out1[3],out2[3],out3[3]},out5);
add_3 adder7({out5[2:0],out4[3]},bcd[8:5]);

//other wires
assign bcd[11:10] = 2'd0;
assign bcd[0] = bin[0];
assign bcd[9] = out5[3];
endmodule
