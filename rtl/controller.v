module controller(
    input clk,
    input rst,
    input start,

    output reg clear_acc,
    output reg en,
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
    .en(1'b1),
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

initial begin
    en=1;
    done=0;
    clear_acc=0;
end

always @(*) begin

    case(state)

        CLEAR:
            clear_acc=1;           

        COMPUTE:
            clear_acc=0;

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
