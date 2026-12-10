`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/02/2021 08:49:46 PM
// Design Name: 
// Module Name: simple_register_load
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


module simple_register_load_w_reset
    #(parameter N = 1)(
        input clk,
        input load,
        input reset_n,
        input [N - 1:0] I,
        output reg [N - 1:0] Q        
    );
    
    always@(posedge clk, negedge reset_n)
    begin
    if (!reset_n)
        Q <= 0;
    else if (load)
        Q <= I;
    else
        Q <= 0;
    end  
    
endmodule
