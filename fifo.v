`timescale 1ns / 1ps

module fifo(clk,clear,push,pop,diw,dor,full,empty,error,ndata);
    parameter n = 4;
    parameter m = 8;
    input push;
    input pop;
    input clear;
    input clk;
    output [m-1:0]dor;
    output [m-1:0]ndata;
    input [m-1:0]diw;
    output reg full;
    output reg empty;
    output reg error;
    
    reg [n-1:0]ptrr;
    reg [n-1:0]ptrw;
    wire wew;
    assign wew = push & !full & !clear;
    
    dpsram dpsram_inst(.clk(clk),.wew(wew),.addrw(ptrw),.diw(diw),.addrr(ptrr),.dor(dor));

    always@(posedge clk)
        begin
        
            if(clear)
                begin
                    ptrr  <= 0;
                    ptrw  <= 0;
                    empty <= 1;
                    full  <= 0;
                    error <= 0;
                   $display("Clear");
                end
            else 
                begin
                    if(pop && ~empty)
                        begin 
                            full  <= 0;
                            error <= 0;
                            ptrr  <= ptrr + 1;
                            if((ptrr+1) %(1<<n)== ptrw)
                                begin
                                    empty <= 1;
                                end
                        
                        end           
                    if(push)
                        begin
                            if(full)
                                begin
                                    error <= 1;
                                end
                            else if (~full)
                                begin
                                    empty <= 0;
                                    ptrw <= ptrw + 1;
                                    if((ptrw+1) %(1<<n) == ptrr)
                                        begin
                                            full = 1;
                                        end
                                end
                        end
                 end
        end
endmodule
