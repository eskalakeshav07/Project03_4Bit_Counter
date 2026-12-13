// 4-bit counter testbench
module counter_tb;

    reg clk;
    reg reset;
    wire [3:0] count;

    always #5 clk = ~clk;

    counter uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, counter_tb);
        $monitor("Time=%t, clk=%b, reset=%b, count=%d", $time, clk, reset, count);

        clk = 0;
        reset = 1;
        #10;

        reset = 0;
        #10;

        repeat (20)
            #5;

        $finish;
    end

endmodule