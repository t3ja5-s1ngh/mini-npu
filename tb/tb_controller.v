module tb_controller ;
reg clk, rst, start;

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_controller);

    clk = 0;
    rst = 1;
    start = 0;

    #12;
    rst = 0;

    #10;
    start = 1;

    #10;
    start = 0;

    #100;
    $finish;
end

controller dut (
.clk(clk),
.rst(rst),
.start(start)
);

endmodule
