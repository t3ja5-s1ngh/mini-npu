module controller(
    input clk,
    input rst,
    input start,

    output reg clear_acc,
    output reg en,
    output reg done
);

localparam START   = 2'b00;
localparam COMPUTE = 2'b01;
localparam DONE    = 2'b10;
localparam TOTAL_CYCLES = 8;

wire [1:0] state;
reg [1:0] next_state;
reg [3:0] counter;

register #(.width(2)) state_reg (
    .clk(clk),
    .rst(rst),
    .en(1'b1),
    .d(next_state),
    .q(state)
);

always @(*) begin
    next_state = state;
    case (state)

        START:
            if (start)
                next_state = COMPUTE;


        COMPUTE:
            if (counter == TOTAL_CYCLES)
                next_state = DONE;

        DONE:
            if (start)
                next_state = START;

    endcase
end

initial begin
    en=1;
    done=0;
    clear_acc=1;
end

always @(*) begin
    clear_acc = 0;
    done      = 0;
    en        = 1;

    case (state)
        START:
            clear_acc = 1;

        COMPUTE:
	    clear_acc=0;
	       

        DONE:
            done = 1;
    endcase
end


always @(posedge clk) begin
    if (rst)
        counter <= 0;

    else begin
        case (state)

            START:
                counter <= 0;

            COMPUTE:
                counter <= counter + 1;

        endcase
    end
end

always @(posedge clk) begin
    $display("time=%0t state=%b counter=%0d next=%b done=%b",
             $time, state, counter, next_state, done);
end

endmodule
