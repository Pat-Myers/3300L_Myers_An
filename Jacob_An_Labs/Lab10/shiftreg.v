`timescale 1ns / 1ps

module shiftreg(clk, reset_n, enable, SI, Q);
input clk, reset_n, enable, SI;
output reg[4:0] Q;

always@(posedge clk, negedge reset_n)
begin
if (!reset_n) begin
            Q <= 5'b0;
        end else if (enable) begin
            Q <= {SI, Q[4:1]};
        end
end
endmodule
