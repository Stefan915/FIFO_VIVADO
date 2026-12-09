module tb;

    parameter na = 4;
    parameter nd = 8;
    
    reg clk, clear, push, pop;
    reg [nd - 1 : 0] diw;
    wire full, empty, error;
    wire [nd - 1 : 0] dor;
    wire [na : 0] ndata;
    
    integer i;
    
    fifo fifo_inst( .clk(clk), .clear(clear), .push(push), .pop(pop), .diw(diw), .dor(dor), 
                    .full(full), .empty(empty), .error(error), .ndata(ndata));
                    
    initial begin
        #0 clk <= 1'b0;
        forever #5 clk <= ~clk;
    end
    
    initial begin
        #0 clear = 1'b1;
        #20 clear = 1'b0; push = 1'b1; pop = 1'b0;
        for(i = 0; i < (1 << na)+4; i = i + 1) begin
            diw = i;
            #10;
        end
        push = 1'b0; pop = 1'b1;
        #180;
        push = 1'b1; pop = 1'b0;
        for(i = 0; i < ((1 << na) / 2); i = i + 1) begin
            diw = i * 2;
            #10;
        end 
        push = 1'b1; pop = 1'b0;
        #40 pop = 1'b1;
    end 
            
    
    initial
        #600 $finish;         


endmodule