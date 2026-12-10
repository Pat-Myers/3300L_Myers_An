`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/05/2026 11:42:12 AM
// Design Name: 
// Module Name: sim
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sim();
reg Q, D, N, dis, clk;
wire r5, r10, r20, W;
wire [7:0] Payed, Change;

FSMvending uut(clk, reset_n, Q, D, N, dis, r5, r10, r20, W, Payed, Change);

initial begin clk = 0;
forever begin #2 clk = !clk;
end
end

initial begin
Q = 0; D = 0; N = 0; dis = 0;
#8 Q = 1;
#4 begin Q = 0; dis = 1; end
#4 dis = 0;
#6 D = 1;
#5 begin D = 0; Q = 1; end
end

endmodule
