`timescale 1ns / 1ps

module timer_parameter_50ms
    #(parameter FINAL_VALUE = 10000000, BITS = $clog2((FINAL_VALUE + 1)))(
    input clk,
    input reset_n,
    input enable,
//    output [BITS - 1:0] Q, // we don't care about the value of the counter
    output done
    );
    
//    localparam BITS = $clog2(FINAL_VALUE);
    
    reg [BITS - 1:0] Q_reg, Q_next;
    
    always @(posedge clk, negedge reset_n)
    begin
        if (!reset_n)
            Q_reg <= 0;
        else if(enable)
            Q_reg <= Q_next;
        else
            Q_reg <= Q_reg;
    end
    
    // Next state logic
    assign done = Q_reg == FINAL_VALUE;
//    assign Q = Q_reg; 
    
    always @(*)
        Q_next = done? 0: Q_reg + 1;
    
endmodule