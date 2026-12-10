`timescale 1ns / 1ps

module Lab2Sim();
reg [7:0] bin;
wire [11:0] H;
bin2bcd uut(bin, H);
initial begin
bin = 8'd0;
#1 bin = 8'd123;
#1 bin = 8'd234;
#1 bin = 8'd156;
#1 bin = 8'd178;
#1 bin = 8'd90;
#1 bin = 8'd145;
#1 bin = 8'd225;
end
endmodule

//reg [3:0]m,q;
//wire [7:0]p;
//csa_multiplier uut(m,q,p);
//initial begin
//m=4'b0000;q=4'b0000;
//#10 begin m=4'b1111; q=4'b1010; end
//#10 begin m=4'b0101; q=4'b0101; end
//#10 begin m=4'b1100; q=4'b1101; end
//#10 begin m=4'b1111; q=4'b1010; end
//#10 begin m=4'b1111; q=4'b1111; end
//end
//endmodule 

//reg[3:0]a,b;
//reg[1:0]op;
//wire [11:0] resul;
//wire cout, over;
//simple_calc uut(a,b,op,resul,cout,over);
//initial begin
//a=4'b1101; b=4'b0011;op=2'b10;
//#1 begin a=4'b1111; b=4'b1111; end
//#1 op=2'b01;
//#1 op=2'b00;
//end
//endmodule 