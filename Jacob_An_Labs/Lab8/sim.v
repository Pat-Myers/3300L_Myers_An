`timescale 1ns / 1ps

module sim();
reg clk, reset_n, a, b;
wire in, out;
InOutFSM uut(clk, reset_n, a, b, in, out);

initial begin clk = 0;
forever begin #1 clk = ~clk;
end
end

initial begin
reset_n = 0; a =0; b = 0;
#2 reset_n = 1;
#8 a = 1;
#4 b = 1;
#2 a = 0;
#2 b = 0;
#8 b = 1;
#4 a = 1;
#2 b = 0;
#2 a = 0;

end

endmodule
