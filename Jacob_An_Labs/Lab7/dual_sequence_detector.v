`timescale 1ns / 1ps

module dual_sequence_detector(clk, reset_n, X, Y, state);
input clk, reset_n, X;
output Y;
wire [2:0]nstate;
output reg [2:0]state;

assign nstate[0] = ~X;
assign nstate[1] = (state[0]&X)|((~state[0])&(~X)&state[2])|((~state[0])&(~X)&state[1]);
assign nstate[2] = ((~state[0])&X)|(state[0]&(~X)&state[1]);

always@(posedge clk)
begin
    if (reset_n)
        state <= nstate;
    else
        state <= 3'b000;
end

assign Y = (state[0]&(~state[1])&state[2]&X)|((~state[0])&state[1]&(~state[2])&(~X));
endmodule
