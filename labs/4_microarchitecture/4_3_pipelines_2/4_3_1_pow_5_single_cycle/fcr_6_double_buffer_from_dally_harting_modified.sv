// ასინქრონული reset აქ ჩვენი ერთ-ერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

// ეს კოდი იური პანჩულმა გადაამუშავა,
// საწყისი ვერსია კი აქედან არის:
//
// Digital Design: A Systems Approach
// ავტორები: William James Dally და R. Curtis Harting
// 2012
//
// შეცვალა Arseniy Lyskov-მა

// ეს 2 სიღრმის FIFO-ს ტოლფასია

module fcr_6_double_buffer_from_dally_harting_modified
# (
    parameter w = 0
)
(
    input                  clk,
    input                  rst,

    input                  up_vld,
    output logic           up_rdy,
    input        [w - 1:0] up_data,

    output logic           down_vld,
    input                  down_rdy,
    output logic [w - 1:0] down_data
);

    logic           enable;
    logic           buf_vld;
    logic [w - 1:0] buf_data;

    assign enable = down_rdy | ~down_vld;

    always_ff @ (posedge clk)
    begin
        if (up_rdy & ~ down_rdy)
            buf_data <= up_data;

        if (enable)
            down_data <= up_rdy ? up_data : buf_data;
    end

    always_ff @ (posedge clk or posedge rst)
        if (rst)
        begin
            buf_vld  <= 1'b0;
            down_vld <= 1'b0;
            up_rdy   <= 1'b1;
        end
        else
        begin
            if (up_rdy & ~ down_rdy)
                buf_vld  <= up_vld;

            if (enable)
                down_vld <= up_rdy ? up_vld : buf_vld;

            up_rdy <= enable;
        end

endmodule
