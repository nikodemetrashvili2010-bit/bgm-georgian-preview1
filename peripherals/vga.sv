// ასინქრონული reset აქ ჩვენი ზოგიერთი FPGA დაფისთვის არის საჭირო

`include "config.svh"

module vga
# (
    parameter N_MIXER_PIPE_STAGES = 0,

              HPOS_WIDTH          = 10,
              VPOS_WIDTH          = 10,

              // ჰორიზონტალური კონსტანტები

              H_DISPLAY           = 640,  // ეკრანის სიგანე
              H_FRONT             =  16,  // მარჯვენა საზღვარი (front porch)
              H_SYNC              =  96,  // ჰორიზონტალური sync-ის სიგანე
              H_BACK              =  48,  // მარცხენა საზღვარი (back porch)

              // ვერტიკალური კონსტანტები

              V_DISPLAY           = 480,  // ეკრანის სიმაღლე
              V_BOTTOM            =  10,  // ქვედა საზღვარი
              V_SYNC              =   2,  // ვერტიკალური sync-ის ხაზების რაოდენობა
              V_TOP               =  33,  // ზედა საზღვარი

              CLK_MHZ             =  50,  // clock-ის სიხშირე (50 ან 100 MHz)
              PIXEL_MHZ           =  25   // VGA-ს პიქსელის clock-ის სიხშირე, MHz
)
(
    input                           clk,
    input                           rst,
    output logic                    hsync,
    output logic                    vsync,
    output logic                    display_on,
    output logic [HPOS_WIDTH - 1:0] hpos,
    output logic [VPOS_WIDTH - 1:0] vpos,
    output logic                    pixel_clk
);

    // გამოთვლილი კონსტანტები

    localparam H_SYNC_START  = H_DISPLAY    + H_FRONT + N_MIXER_PIPE_STAGES,
               H_SYNC_END    = H_SYNC_START + H_SYNC  - 1,
               H_MAX         = H_SYNC_END   + H_BACK,

               V_SYNC_START  = V_DISPLAY    + V_BOTTOM,
               V_SYNC_END    = V_SYNC_START + V_SYNC  - 1,
               V_MAX         = V_SYNC_END   + V_TOP;

    // მთვლელების შემდეგ მნიშვნელობებს ვითვლით

    logic [HPOS_WIDTH - 1:0] d_hpos;
    logic [VPOS_WIDTH - 1:0] d_vpos;

    always_comb
    begin
        if (hpos == H_MAX)
        begin
            d_hpos = 1'd0;

            if (vpos == V_MAX)
                d_vpos = 1'd0;
            else
                d_vpos = vpos + 1'd1;
        end
        else
        begin
          d_hpos = hpos + 1'd1;
          d_vpos = vpos;
        end
    end

    // enable, რომლითაც 50 ან 100 MHz clock-იდან 25 MHz-ს ვიღებთ

    logic [3:0] clk_en_cnt;
    logic clk_en;

    assign pixel_clk = (CLK_MHZ >= 2 * PIXEL_MHZ) ? clk_en : clk;

    always_ff @ (posedge clk or posedge rst)
    begin
        if (rst)
        begin
            clk_en_cnt <= 3'b0;
            clk_en <= 1'b0;
        end
        else
        begin
            if (clk_en_cnt == (CLK_MHZ / PIXEL_MHZ) - 1)
            begin
                clk_en_cnt <= 3'b0;
                clk_en <= 1'b1;
            end
            else
            begin
                clk_en_cnt <= clk_en_cnt + 1;
                clk_en <= 1'b0;
            end
        end
    end

    // ყველა output-ი რეგისტრიდან გამოდის

    always_ff @ (posedge clk or posedge rst)
    begin
        if (rst)
        begin
            hsync       <= 1'b0;
            vsync       <= 1'b0;
            display_on  <= 1'b0;
            hpos        <= 1'b0;
            vpos        <= 1'b0;
        end
        else if (clk_en)
        begin
            hsync       <= ~ (    d_hpos >= H_SYNC_START
                               && d_hpos <= H_SYNC_END   );

            vsync       <= ~ (    d_vpos >= V_SYNC_START
                               && d_vpos <= V_SYNC_END   );

            display_on  <=   (    d_hpos <  H_DISPLAY
                               && d_vpos <  V_DISPLAY    );

            hpos        <= d_hpos;
            vpos        <= d_vpos;
        end
    end

endmodule
