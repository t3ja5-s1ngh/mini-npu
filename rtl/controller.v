module controller(
    input clk,
    input rst,
    input start,

    output reg clear_acc,
    output reg flow,
    output reg done
);

localparam IDLE    = 2'b00;
localparam CLEAR   = 2'b01;
localparam COMPUTE = 2'b10;
localparam DONE    = 2'b11;
localparam TOTAL_CYCLES = 7;

wire [1:0] state;
reg [1:0] next_state;
reg [3:0] counter;

register #(.width(2)) state_reg (
    .clk(clk),
    .rst(rst),
    .d(next_state),
    .q(state)
);

always @(*) begin
    next_state = state;

    case (state)

        IDLE:
            if (start)
                next_state = CLEAR;

        CLEAR:
            next_state = COMPUTE;

        COMPUTE:
            if (counter == TOTAL_CYCLES)
                next_state = DONE;

        DONE:
            if (!start)
                next_state = IDLE;

    endcase
end

always @(*) begin
    clear_acc = 0;
    flow = 0;
    done = 0;

    case(state)

        CLEAR:
            clear_acc=1;           

        COMPUTE:
            flow=1;

        DONE:
            done=1;

    endcase
end

always @(posedge clk) begin
    if (rst)
        counter <= 0;

    else begin
        case (state)

            CLEAR:
                counter <= 0;

            COMPUTE:
                counter <= counter + 1;

        endcase
    end
end

endmodule
