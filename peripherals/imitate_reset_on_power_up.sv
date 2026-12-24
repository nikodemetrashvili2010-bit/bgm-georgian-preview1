`include "config.svh"

module imitate_reset_on_power_up
(
    input  clk,
    output rst
);

    /*
    // გაითვალისწინეთ: flop-ის საწყისი მნიშვნელობა მხოლოდ FPGA-ზე მუშაობს, ASIC-ზე არა

    logic [25:0] rst_cnt = '1;
    assign rst = | rst_cnt;

    always_ff @ (posedge clk)
        if (rst)
            rst_cnt <= rst_cnt - 1'b1;

    */

    // სხვა იმპლემენტაცია - CDC-სთვის ან ნელი clock-ისთვის არ გამოდგება

    logic  rst_r = 1'b1;
    assign rst   = rst_r;

    always_ff @ (posedge clk)
        rst_r <= 1'b0;

endmodule
