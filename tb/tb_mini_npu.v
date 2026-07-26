`timescale 1ns/1ps

module tb_mini_npu;

reg clk;
reg rst;
reg start;

reg [7:0] a0, a1, a2;
reg [7:0] w0, w1, w2;

wire done;

wire [19:0] c00, c01, c02;
wire [19:0] c10, c11, c12;
wire [19:0] c20, c21, c22;

//----------------------------------------------------
// DUT
//----------------------------------------------------

mini_npu dut (
    .clk(clk),
    .rst(rst),
    .start(start),

    .a0(a0),
    .a1(a1),
    .a2(a2),

    .w0(w0),
    .w1(w1),
    .w2(w2),

    .done(done),

    .c00(c00),
    .c01(c01),
    .c02(c02),
    .c10(c10),
    .c11(c11),
    .c12(c12),
    .c20(c20),
    .c21(c21),
    .c22(c22)
);

//----------------------------------------------------
// Clock
//----------------------------------------------------

always #5 clk = ~clk;

//----------------------------------------------------
// Test
//----------------------------------------------------

initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0, tb_mini_npu);

    clk   = 0;
    rst   = 1;
    start = 0;

    a0 = 0; a1 = 0; a2 = 0;
    w0 = 0; w1 = 0; w2 = 0;

    //------------------------------
    // Reset
    //------------------------------
    #10;
    rst = 0;

    //------------------------------
    // Start pulse (2 cycles)
    //------------------------------
    @(posedge clk);
    start <= 1;

    @(posedge clk);
    @(posedge clk);
    start <= 0;
    @(posedge clk);
    start <= 1;

    //------------------------------
    // Stream inputs
    //------------------------------

    // Cycle 0
    a0 <= 8'd1;
    a1 <= 0;
    a2 <= 0;

    w0 <= 8'd1;
    w1 <= 0;
    w2 <= 0;

    // Cycle 1
    @(posedge clk);
    a0 <= 8'd2;
    a1 <= 8'd4;
    a2 <= 0;

    w0 <= 8'd2;
    w1 <= 8'd4;
    w2 <= 0;

    // Cycle 2
    @(posedge clk);
    a0 <= 8'd3;
    a1 <= 8'd5;
    a2 <= 8'd7;

    w0 <= 8'd3;
    w1 <= 8'd5;
    w2 <= 8'd7;

    // Cycle 3
    @(posedge clk);
    a0 <= 0;
    a1 <= 8'd6;
    a2 <= 8'd8;

    w0 <= 0;
    w1 <= 8'd6;
    w2 <= 8'd8;

    // Cycle 4
    @(posedge clk);
    a0 <= 0;
    a1 <= 0;
    a2 <= 8'd9;

    w0 <= 0;
    w1 <= 0;
    w2 <= 8'd9;

    // Flush
    @(posedge clk);
    a0 <= 0;
    a1 <= 0;
    a2 <= 0;

    w0 <= 0;
    w1 <= 0;
    w2 <= 0;

    //------------------------------
    // Wait for completion
    //------------------------------
    wait(done);

    @(posedge clk);

    $display("--------------------------------------");
    $display("Result Matrix");
    $display("--------------------------------------");
    $display("C00 = %d", c00);
    $display("C01 = %d", c01);
    $display("C02 = %d", c02);
    $display("C10 = %d", c10);
    $display("C11 = %d", c11);
    $display("C12 = %d", c12);
    $display("C20 = %d", c20);
    $display("C21 = %d", c21);
    $display("C22 = %d", c22);

    #20;
    $finish;

end

endmodule
