`timescale 1ns / 1ps

module reg_file(WE,D,adr_w,adr_r,Q);
input WE;
input [3:0] D;
input [6:0] adr_w;
input [6:0] adr_r;
output [3:0] Q;
parameter n = 7;
wire [((2**n)-1):0] addressW;
wire [((2**n)-1):0] addressR;
wire [((2**n)-1):0] Q_int0;
wire [((2**n)-1):0] Q_int1;
wire [((2**n)-1):0] Q_int2;
wire [((2**n)-1):0] Q_int3;
decoder_generic decoder7bw(adr_w, 1, addressW);
decoder_generic decoder7br(adr_r, 1, addressR);

generate
    genvar k;
    for (k=0; k < 2**n; k = k + 1)
    begin
        simple_register_load srl(WE,addressW[k],D,{Q_int0[k],Q_int1[k],Q_int2[k],Q_int3[k]});
        assign Q = (addressR[k])? {Q_int0[k],Q_int1[k],Q_int2[k],Q_int3[k]} : 4'bz;
    end
endgenerate 

endmodule
