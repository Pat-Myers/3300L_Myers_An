`timescale 1ns / 1ps

module InOutFSM(clk, reset_n, a, b, in, out);
input clk, reset_n, a ,b;
output in, out;
wire inhold, outhold;
reg[2:0] state;
wire [2:0] nstate;

assign nstate[0] = (a&~b&~state[2]&~state[1])|(a&~state[2]&state[0])|(b&state[2]&state[0])|(b&state[1]&state[0]);
assign nstate[1] = (~a&b&~state[2]&~state[0])|(~a&b&~state[1]&~state[0])|(a&~b&state[2]&~state[0])|(a&b&state[0]);
assign nstate[2] = (~a|~state[0])&(a|b)&(a|state[0])&(b|state[2])&(state[2]|state[1]);

always@(posedge clk, negedge reset_n)
begin
    if (!reset_n)
    state <= 3'b000;
    else
    begin
    state[0] <= nstate[0]; 
    state[1] <= nstate[1];
    state[2] <= nstate[2];
    end
end

assign inhold = (state[2]&~state[1]&state[0]&~a&~b);
assign outhold = (state[2]&state[1]&~state[0]&~a&~b);

assign in = inhold;
assign out = outhold;
//EdgeDetector CarIn(clk, reset_n, inhold, in);
//EdgeDetector CarOut(clk, reset_n, outhold, out);

//assign in = inhold & ~outhold;
//assign out = ~inhold & outhold;
endmodule



module EdgeDetector(clk, reset_n, T, pulse);
input clk, reset_n, T;
output pulse;
reg[1:0] state;
wire [1:0] nstate;
assign nstate[1] = state[1]|(T&state[0]);
assign nstate[0] = T&~state[0]&~state[1];
assign pulse = state[0]&~state[1];

//assign nstate[0] = (T&~state[1])|(~state[1]&state[0]);
//assign nstate[1] = state[0]|(T&state[1]);
//assign pulse = state[0];

always@(posedge clk, negedge reset_n)
begin
    if (!reset_n)
    state <= 2'b00;
    else
    begin
    state[0] <= nstate[0]; 
    state[1] <= nstate[1];
    end
end
endmodule 