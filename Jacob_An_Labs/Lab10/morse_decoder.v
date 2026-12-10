`timescale 1ns / 1ps

module morse_decoder(clk, reset_n, b, dot, dash, lg, wg);
input clk, reset_n, b;
output reg dot, dash, lg, wg;

wire singleint;
wire [3:0] count;
wire load; //reset counter 

timer_parameter_50ms single(clk, reset_n, 1'b1, singleint);
udl_counter interval(clk, reset_n, (singleint&(count < 12))||load, 1'b1, load, 4'b0, count); //resets counter on edges.

wire pos, neg;
button but(.clk(clk), .reset_n(reset_n), .noisy(b), .p_edge(pos), .n_edge(neg), ._edge(load));

always@(posedge clk, negedge reset_n)
begin
if (!reset_n)
    begin
    dot <= 0;
    dash <= 0;
    lg <= 0;
    wg <= 0;
    end
else
begin
    dot <= 0;
    dash <= 0;
    lg <= 0;
    wg <= 0;
    if (neg)
        begin
        if ((count <= 4'd2))
            dot <= 1;
        else
            dash <= 1;
        end
    else if (pos)
        begin 
        if ((count <= 4'd3))
            lg <= 1;
        else
            wg <= 1;
        end
    end
end
endmodule
