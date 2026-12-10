`timescale 1ns / 1ps

module sim();
reg X,clk,R;
wire dual_Y;
wire triple_Y;
wire odd_one_two_zero_Y;
wire [2:0]dual_state;

initial begin clk = 0;
forever begin #5 clk = ~clk;
end
end

dual_sequence_detector uut(clk, R, X, dual_Y,dual_state);
Odd_ones_and_two_zeros uut2(clk, R, X, odd_one_two_zero_Y);
triple_dector uut3(clk, R, X, triple_Y);
initial begin
R = 0; X = 0;
#6 begin R = 1; X = 0; end
#6 X = 0;  
#10 X = 1;
#10 X = 0;  
#10 X = 1;
#10 X = 0;  
#10 X = 0;  
#10 X = 1;
#10 X = 0;  
#10 X = 0;  
#10 X = 0;  
#10 X = 1;
#10 X = 0;  
#10 X = 0;  
#10 X = 1;  
#10 X = 1;
#10 X = 0;            
end

endmodule
