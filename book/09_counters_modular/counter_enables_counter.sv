module counter_enables_counter
(
    input               clk,
    input               rst,
    output logic [15:0] cnt
);

    logic [19:0] cnt_e;

    always_ff @ (posedge clk)
        if (rst)
            cnt_e <= '0;
        else
            cnt_e <= cnt_e + 1'd1;

    wire enable = (cnt_e == '0);

    // 2 ** 20 = (2 ** 10) * (2 ** 10) = 1024 * 1024 = დაახლოებით 1000000.
    // 27 MHz clock-ისთვის:
    // 27000000 / 2 ** 20 = cnt_e წამში დაახლოებით 27-ჯერ გადაივსება.

    always_ff @ (posedge clk)
        if (rst)
            cnt <= '0;
        else if (enable)
            cnt <= cnt + 1'd1;

endmodule
