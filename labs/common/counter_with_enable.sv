// ასინქრონული reset აქ ჩვენი ერთ-ერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

module counter_with_enable
# (
    parameter w = 24
)
(
    input  clk,
    input  rst,
    input  enable,
    output logic [w - 1:0] cnt
);

    always_ff @ (posedge clk or posedge rst)
        if (rst)
            cnt <= '0;
        else if (enable)
            cnt <= cnt + 1'd1;

endmodule
