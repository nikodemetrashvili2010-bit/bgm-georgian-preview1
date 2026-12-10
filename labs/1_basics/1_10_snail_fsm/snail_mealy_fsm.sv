// ასინქრონული reset აქ ჩვენი ზოგიერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

module snail_mealy_fsm
(
    input  clk,
    input  rst,
    input  en,
    input  a,
    output y
);

    typedef enum bit
    {
        S0 = 1'd0,
        S1 = 1'd1
    }
    state_e;

    state_e state, next_state;

    // მდგომარეობის რეგისტრი

    always_ff @ (posedge clk or posedge rst)
        if (rst)
            state <= S0;
        else if (en)
            state <= next_state;

    // შემდეგი მდგომარეობის ლოგიკა

    always_comb
    begin
        next_state = state;

        case (state)
        S0: if (~ a) next_state = S1;
        S1: if (  a) next_state = S0;
        endcase
    end

    // output-ის ლოგიკა მიმდინარე მდგომარეობისა და input-ების მიხედვით

    assign y = (a & state == S1);

endmodule
