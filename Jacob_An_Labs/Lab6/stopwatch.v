`timescale 1ns / 1ps

module stopwatch(clk, reset_n, toggle, sseg, AN, DP, led);
input clk, reset_n, toggle;
output [6:0] sseg;
output [7:0] AN;
output DP, led;
wire onecs,onesec,onemin,onehour, null;
reg [1:0] state;
wire [1:0] nstate;
wire on, T;
wire [6:0] centiseconds,hours;
wire [5:0] minutes, seconds; 
wire [11:0] bcdcs,bcds,bcdmin,bcdhr;
timer_sync onecentisecondclk(clk,reset_n, on,onecs);
timer_99 cs(clk,reset_n, onecs,centiseconds,onesec);
timer_59 sec(clk,reset_n, onesec,seconds,onemin);
timer_59 min(clk,reset_n, onemin,minutes,onehour);
timer_99 hr(clk,reset_n, onehour,hours, null);

bin2bcd bin2bcdcs({1'b0,centiseconds},bcdcs);
bin2bcd bin2bcds({2'b0,seconds},bcds);
bin2bcd bin2bcdmin({2'b0,minutes},bcdmin);
bin2bcd bin2bcdhr({1'b0,hours},bcdhr);

sseg_driver driver(clk,reset_n,{1'b1,bcdhr[7:4],1'b1},{1'b1,bcdhr[3:0],1'b0}
                               ,{1'b1,bcdmin[7:4],1'b1},{1'b1,bcdmin[3:0],1'b0}
                               ,{1'b1,bcds[7:4],1'b1},{1'b1,bcds[3:0],1'b0}
                               ,{1'b1,bcdcs[7:4],1'b1},{1'b1,bcdcs[3:0],1'b1}
                               , sseg, AN, DP);

//finite state machine
button debounce(clk, toggle, T);
assign nstate[1] = state[1]|(T&state[0]);
assign nstate[0] = T&~state[0]&~state[1];
assign on = state[0]^state[1];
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
assign led = on;

endmodule
