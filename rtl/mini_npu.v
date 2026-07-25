module mini_npu(
    input clk,
    input rst,
    input start,

    input [7:0] a0,
    input [7:0] a1,
    input [7:0] a2,

    input [7:0] w0,
    input [7:0] w1,
    input [7:0] w2,

    output done,

    output [19:0] c00,
    output [19:0] c01,
    output [19:0] c02,
    output [19:0] c10,
    output [19:0] c11,
    output [19:0] c12,
    output [19:0] c20,
    output [19:0] c21,
    output [19:0] c22
);

wire clear_acc;
wire en;

controller controlpath (
    .clk(clk),
    .rst(rst),
    .start(start),

    .clear_acc(clear_acc),
    .en(en),
    .done(done)
);

systolic_array datapath (
    .clk(clk),
    .rst(clear_acc),
    .en(en),

    .a0(a0),
    .a1(a1),
    .a2(a2),

    .w0(w0),
    .w1(w1),
    .w2(w2),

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

endmodule
