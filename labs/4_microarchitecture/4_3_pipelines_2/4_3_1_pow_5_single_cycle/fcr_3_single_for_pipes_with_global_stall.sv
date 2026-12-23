// ეს flow-controlled register-ი მაშინ გამოდგება,
// თუ დიზაინერს უნდა, რომ მთელი pipeline-ი
// ყოველთვის ერთად ჩერდებოდეს
// და მისი ნაწილები ცალკე არ მოძრაობდეს.

// ასინქრონული reset აქ ჩვენი ერთ-ერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

module fcr_3_single_for_pipes_with_global_stall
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

    assign up_rdy = down_rdy;

endmodule
