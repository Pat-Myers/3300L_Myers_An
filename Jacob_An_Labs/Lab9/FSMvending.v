`timescale 1ns / 1ps

module FSMvending(clk, reset_n, Q, D, N, dis, r5, r10, r20, W, Payed, Change);
input Q, D, N, dis;
input clk, reset_n;
output reg r5, r10, r20, W;
output reg [7:0] Payed, Change;

reg[3:0] state, nstate;

always@( posedge clk, negedge reset_n)
begin
    if (!reset_n)
        state <= 4'b0000;
    else
        state <= nstate;
end
always@(*)
begin
//reset values to be changed in case statement
nstate = 4'b0000;
    r5 = 0;
    r10 = 0;
    r20 = 0;
    W = 0;
    Payed = 8'd0;
    Change = 8'd0;
    
case(state)
4'b0000:
    case({Q,D,N})
    3'b001:
        nstate = 4'b0001;
    3'b010:
        nstate = 4'b0010;
    3'b100:
        nstate = 4'b0101;
    default:
        nstate = state;
    endcase
4'b0001:
    begin
    Payed = 8'd5;
    case({Q,D,N})
    3'b001:
        nstate = 4'b0010;
    3'b010:
        nstate = 4'b0011;
    3'b100:
        nstate = 4'b0110;
    default:
        nstate = state;
    endcase
    end
4'b0010:
    begin
    Payed = 8'd10;
    case({Q,D,N})
    3'b001:
        nstate = 4'b0011;
    3'b010:
        nstate = 4'b0100;
    3'b100:
        nstate = 4'b0111;
    default:
        nstate = state;
    endcase
    end
4'b0011:
    begin
    Payed = 8'd15;
    case({Q,D,N})
    3'b001:
        nstate = 4'b0100;
    3'b010:
        nstate = 4'b0101;
    3'b100:
        nstate = 4'b1000;
    default:
        nstate = state;
    endcase
    end
4'b0100:
    begin
    Payed = 8'd20;
    case({Q,D,N})
    3'b001:
        nstate = 4'b0101;
    3'b010:
        nstate = 4'b0110;
    3'b100:
        nstate = 4'b1001;
    default:
        nstate = state;
    endcase
    end
4'b0101:
    begin
    Payed = 8'd25;
    W = 1;
    if (!dis)
        nstate = state;
    end
4'b0110:
    begin
    Payed = 8'd30;
    Change = 8'd5;
    r5 = 1;
    W = 1;
    if (!dis)
        nstate = state;
    end
4'b0111:
    begin
    Payed = 8'd35;
    Change = 8'd10;
    r10 = 1;
    W = 1;
    if (!dis)
        nstate = state;
    end
4'b1000:
    begin
    Payed = 8'd40;
    Change = 8'd15;
    r5 = 1;
    r10 = 1;
    W = 1;
    if (!dis)
        nstate = state;
    end
4'b1001:
    begin
    Payed = 8'd45;
    Change = 8'd20;
    r20 = 1;
    W = 1;
    if (!dis)
        nstate = state;
    end
default:
    begin
    nstate = 4'b0000;
    r5 = 0;
    r10 = 0;
    r20 = 0;
    Payed = 8'd0;
    Change = 8'd0;
    end
endcase
end


endmodule
