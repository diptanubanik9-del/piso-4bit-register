`timescale 1ns/1ps

module tb_piso_4bit;
    reg clk;
    reg rst_n;
    reg load;
    reg [3:0] d;
    wire ser_out;

    // Instantiate UUT
    piso_4bit uut (
        .clk(clk), .rst_n(rst_n), .load(load), .d(d), .ser_out(ser_out)
    );

    // 50MHz Clock Generation
    always #10 clk = ~clk;

    initial begin
        // Initialize
        clk = 0; rst_n = 0; load = 0; d = 4'b0000;
        #15 rst_n = 1;

        // 1. Parallel Load data word '1101'
        #5;  load = 1; d = 4'b1101; 
        
        // 2. Clear load enable to start shifting serially
        #20; load = 0; // On clock edges, 1, 1, 0, and 1 will appear sequentially on ser_out

        #80; $finish;
    end
endmodule
