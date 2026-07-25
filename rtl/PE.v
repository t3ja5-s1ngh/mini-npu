module PE (
    input [7:0] weight_in,
    input [7:0] act_in,
    input clk,
    input rst,
    input en,
    output [19:0] acc,
    output [7:0] weight_out,
    output [7:0] act_out
);

register #(.width(8)) weights (
    .clk(clk),
    .rst(rst),
    .en(en),
    .d(weight_in),
    .q(weight_out)
);

register #(.width(8)) activations (
    .clk(clk),
    .rst(rst),
    .en(en),
    .d(act_in),
    .q(act_out)
);

MAC core (
    .clk(clk),
    .rst(rst),
    .en(en),
    .a(weight_in),
    .b(act_in),
    .acc(acc)
);

endmodule

