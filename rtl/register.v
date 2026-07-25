module register #(
    parameter width = 8 )(
    input clk,
    input rst,
    input en,
    input [width-1:0] d,
    output [width-1:0] q
);

genvar i;

generate 
    for (i=0;i<width;i=i+1)
    begin 
        dff flipflop (
            .clk(clk),
            .rst(rst),
	    .en(en),
            .d(d[i]),
            .q(q[i])
            );
    end
endgenerate

endmodule
