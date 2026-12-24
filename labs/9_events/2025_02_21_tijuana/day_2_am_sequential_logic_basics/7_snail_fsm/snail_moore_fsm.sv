module snail_moore_fsm
(
    input  clock,
    input  reset,
    input  enable,
    input  a,
    output y
);

    typedef enum bit [1:0]
    {
        S0 = 2'd0,
        S1 = 2'd1,
        S2 = 2'd2
    }
    state_e;

    state_e state, next_state;

    // მდგომარეობის რეგისტრი

    always_ff @ (posedge clock)
        if (reset)
            state <= S0;
        else if (enable)
            state <= next_state;

    // შემდეგი მდგომარეობის ლოგიკა

    always_comb
    begin
        next_state = state;

        case (state)
        S0: if (~ a) next_state = S1;
        S1: if (  a) next_state = S2;

        // S2: next_state = a ? S0 : S1;

        S2: if (a)
                next_state = S0;
            else
                next_state = S1;

        endcase
    end

    // output-ის ლოგიკა მიმდინარე მდგომარეობის მიხედვით

    assign y = (state == S2);

endmodule
