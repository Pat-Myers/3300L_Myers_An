`timescale 1ns / 1ps

module Top(clk, reset_n, b, sseg, AN, DP, button, LED, debugled, tx);
input clk, reset_n, b, button;
output DP;
output [7:0] AN;
output [6:0] sseg;
output LED;
output [14:0] debugled;
output tx;
wire dash, dot;
wire lg, wg;
wire [4:0] symbol;
wire [3:0] symbol_count;
wire [7:0] addr, data;
wire [2:0] addrcount;
wire wg_delayed;
wire [7:0] dout;
wire full, empty, pos;

shiftreg register(clk, ~(~reset_n|(lg|wg)), dash^dot, dash, symbol);
udl_counter counter(clk, ~(~reset_n|(lg|wg)), dash^dot, 1'b1, (symbol_count >= 4'd5), 4'b0, symbol_count);
morse_decoder morse(clk, reset_n, b, dot, dash, lg, wg);
assign debugled[14:10] = symbol;
assign debugled[9:2] = data;


assign addrcount = symbol_count;
assign addr = wg ? 8'b1110_0000 : { addrcount, symbol[0], symbol[1], symbol[2], symbol[3], symbol[4]};
assign LED = empty;
DFF buffer(clk, reset_n, wg, wg_delayed);
synch_rom ROM(clk, addr, data);
button but(.clk(clk), .reset_n(reset_n), .noisy(button), .p_edge(pos));

uart final(.clk(clk), .reset_n(reset_n),.rd_uart(1'b0),.w_data(data),.wr_uart(~full&(lg|wg|wg_delayed)),.tx_full(full),.TIMER_FINAL_VALUE(650),.tx(tx));


//uncomment for LAB 11
//fifo_generator_0 your_instance_name (
//  .clk(clk),      // input wire clk
//  .srst(~reset_n),    // input wire srst
//  .din(data),      // input wire [7 : 0] din
//  .wr_en(~full&(lg|wg|wg_delayed)),  // input wire wr_en
//  .rd_en(pos),  // input wire rd_en
//  .dout(dout),    // output wire [7 : 0] dout
//  .full(full),    // output wire full
//  .empty(empty)  // output wire empty
//);

//sseg_driver driver(clk, reset_n,
//                    {1'b1,{3'b0,dout[7]},1'b1},
//                    {1'b1,{3'b0,dout[6]},1'b1},
//                    {1'b1,{3'b0,dout[5]},1'b1},
//                    {1'b1,{3'b0,dout[4]},1'b1},
//                    {1'b1,{3'b0,dout[3]},1'b1},
//                    {1'b1,{3'b0,dout[2]},1'b1},
//                    {1'b1,{3'b0,dout[1]},1'b1},
//                    {1'b1,{3'b0,dout[0]},1'b1},
//                    sseg, AN, DP);
endmodule
