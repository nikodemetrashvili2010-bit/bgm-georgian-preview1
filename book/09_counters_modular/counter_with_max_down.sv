module counter_with_max_down
# (
    parameter max   = 0,
              width = $clog2 (max + 1)
)
(
    input                      clk,
    input                      rst,
    output logic [width - 1:0] cnt
);

    // "if (rst | cnt == max)" ჯობია არ დაწეროთ,
    // რადგან ზოგ lint პროგრამას ეს არ მოსწონს

    always_ff @ (posedge clk)
        if (rst)
            cnt <= '0;
        else if (cnt == '0)
            cnt <= width' (max);
        else
            cnt <= cnt - 1'd1;

endmodule
