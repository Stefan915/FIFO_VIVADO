`timescale 1ns / 1ps

module dpsram(clk, wew, addrw, diw, addrr, dor);
    parameter n=4;
    parameter m=8;
    
    input clk;
    input wew;
    input [n-1:0]addrw;
    input [n-1:0]addrr;
    input [m-1:0]diw;
    output [m-1:0]dor;
    reg [m-1:0]mem[0:(1<<n)-1];
    assign dor = mem[addrr];
    
    always@(posedge clk)
    begin
        if(wew)
        begin
            mem[addrw]<=diw;
            $display("set ",diw," at ",addrw);
        end
       // dor <= mem[addrr];
    end
endmodule
