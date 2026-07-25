module tb_mini_npu;

reg clk;
reg rst;
reg start;

reg [7:0] a0;
reg [7:0] a1;
reg [7:0] a2;

reg [7:0] w0;
reg [7:0] w1;
reg [7:0] w2;

wire done;

wire [19:0] c00;
wire [19:0] c01;
wire [19:0] c02;
wire [19:0] c10;
wire [19:0] c11;
wire [19:0] c12;
wire [19:0] c20;
wire [19:0] c21;
wire [19:0] c22;

mini_npu top(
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

always #10 clk = ~clk;

initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0, tb_mini_npu);

    clk   = 0;
    rst   = 1;
    start = 0;

    a0 = 0;
    a1 = 0;
    a2 = 0;

    w0 = 0;
    w1 = 0;
    w2 = 0;

    #10;
    rst = 0;

    start = 1;

// Cycle 1
#50
a0=1; a1=0; a2=0;
w0=1; w1=0; w2=0;
#10;

// Cycle 2
a0=2; a1=4; a2=0;
w0=2; w1=4; w2=0;
#10;

// Cycle 3
a0=3; a1=5; a2=7;
w0=3; w1=5; w2=7;
#10;

// Cycle 4
a0=0; a1=6; a2=8;
w0=0; w1=6; w2=8;
#10;

// Cycle 5
a0=0; a1=0; a2=9;
w0=0; w1=0; w2=9;
#10;

// Flush
a0=0; a1=0; a2=0;
w0=0; w1=0; w2=0;

start = 0;

    wait(done);

    #40;

    $display("C00 = %d", c00);
    $display("C01 = %d", c01);
    $display("C02 = %d", c02);

    $display("C10 = %d", c10);
    $display("C11 = %d", c11);
    $display("C12 = %d", c12);

    $display("C20 = %d", c20);
    $display("C21 = %d", c21);
    $display("C22 = %d", c22);

    #40;
    $finish;

end

endmodule
