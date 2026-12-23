// ამ ვარიანტში კომბინაციური path-ი საერთოდ არ არის,
// მაგრამ მონაცემებს back-to-back ვერ ატარებს.
//
// თუ სრული სიჩქარე გჭირდებათ, გამოიყენეთ ერთ-ერთი ამათგანი:
//
// 1. Flow control register-ი კომბინაციური path-ით.
// მინუსი: timing-ის პრობლემა გრძელ pipeline-ებში.
//
// 2. 2 სიღრმის FIFO (ან ნებისმიერი სხვა FIFO).
// მინუსი: ფართობი და ენერგიის ხარჯი.
//
// 3. ე.წ. skid buffer-ი (იგივე double buffer-ი),
// რომელიც 2 სიღრმის FIFO-ს ტოლფასია.
// მინუსი: ფართობი და ენერგიის ხარჯი.

// ასინქრონული reset აქ ჩვენი ერთ-ერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

module fcr_2_single_half_perf_no_comb_path
# (
    parameter w = 0
)
(
    input                  clk,
    input                  rst,

    input                  up_vld,
    output                 up_rdy,
    input        [w - 1:0] up_data,

    output logic           down_vld,
    input                  down_rdy,
    output logic [w - 1:0] down_data
);

    always_ff @ (posedge clk)
        if (up_rdy)
            down_data <= up_data;

    always_ff @ (posedge clk or posedge rst)
        if (rst)
            down_vld <= 1'b0;
        else if (up_rdy)
            down_vld <= up_vld;
        else if (down_rdy)
            down_vld <= '0;

    assign up_rdy = ~ down_vld;

endmodule
