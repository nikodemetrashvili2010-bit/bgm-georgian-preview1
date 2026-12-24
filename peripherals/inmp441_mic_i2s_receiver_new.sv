`ifdef UNDEFINED

// INMP441 ციფრული მიკროფონია, რომელიც I2S მონაცემებს გასცემს.

// ეს მოდული clock-ს იღებს და 24-ბიტიან მნიშვნელობას გასცემს.
// INMP441 64-ბიტიან word-ებს გასცემს, პირველი 24 ბიტი მარცხენა არხია.
// დანარჩენ ბიტებს არ ვიყენებთ.
// დეტალები ნახეთ აქ: https://invensense.tdk.com/wp-content/uploads/2015/02/INMP441.pdf
// შენიშვნა: ასინქრონული reset აქ ჩვენი ერთ-ერთი FPGA დაფისთვის არის საჭირო.

`include "config.svh"

module inmp441_mic_i2s_receiver
# (
    parameter clk_mhz = 50
)
(
    input               clk, // clock-ი
    input               rst, // reset
    output              lr, // რომელი I2S არხის მონაცემები გვინდა, მარცხენა თუ მარჯვენა
    output logic        ws, // I2S word select (მარცხენა ან მარჯვენა არხი)
    output logic        sck, // I2S clock-ი
    input               sd, // I2S მონაცემები
    output logic [23:0] value // 24-ბიტიანი მნიშვნელობა
);

    assign lr = 1'b0; // მარცხენა არხი (მარჯვენას არ ვიყენებთ)

    //------------------------------------------------------------------------

    // SCK-ის სიხშირე არის clock-ის სიხშირის 1/(2*sck_clock_divisor).
    // INMP441-ს სჭირდება SCK 0.5-3.2 MHz და WS 7.8-50 KHz
    // ჩვენ SCK-ს 3 MHz-ზე მეტს არ ვიღებთ, WS-ს კი 46.9 KHz-ზე მეტს
    // მაგალითად:
    //   clk 50 MHz -> 9 ციკლი -> sck 2.777 MHz, ws 43.4 KHz
    //   clk 27 MHz -> 5 ციკლი -> sck 2.7 MHz, ws 42.2 KHz
    localparam int sck_clock_divisor = $ceil(1.0 * clk_mhz / 3 / 2);
    logic [$clog2(sck_clock_divisor) - 1:0] cnt; // მთვლელი, რომლითაც SCK იქმნება
    logic       sck_posedge; // SCK-ის posedge
    logic       sck_negedge; // SCK-ის negedge

    always_ff @ (posedge clk or posedge rst)
        if (rst) begin
            cnt <= '0;
            sck_posedge <= '0;
            sck_negedge <= '0;
        end else
            if (cnt == sck_clock_divisor - 1'b1) // SCK ყოველ N ციკლში იცვლება
            begin
                sck <= ~ sck;
                cnt <= '0;
                if (~ sck)
                    sck_posedge <= '1;
                else
                    sck_negedge <= '1;
            end
            else
            begin
                cnt <= cnt + 1'b1;
                sck_posedge <= '0;
                sck_negedge <= '0;
            end

    //------------------------------------------------------------------------

    logic [5:0] cnt_sd; // ბიტის ნომერი 64-ბიტიან word-ში, რომელიც SD-ზე მოდის
    logic [23:0] shift; // აქ 24-ბიტიანი მნიშვნელობა გროვდება

     // SCK-ის posedge-ზე SD-ს ვკითხულობთ და, თუ საჭიროა, 1 ბიტს ვინახავთ
    always_ff @ (posedge clk or posedge rst)
        if (rst)
        begin
            cnt_sd <= '0;
            shift <= '0;
        end
        else if (sck_posedge)
        begin
            cnt_sd <= cnt_sd + 1'b1;
            // INMP441: SD-ზე 64-ბიტიანი word-ი მოდის, valid 24 ბიტი არის 2-25 და 34-57
            if (cnt_sd >= 6'd2 && cnt_sd <= 6'd25 || cnt_sd >= 6'd34 && cnt_sd <= 6'd57)
                shift <= {shift [22:0], sd}; // SD-დან 1 ბიტს ვიღებთ
        end

    // SCK-ის negedge-ზე WS-ს ვაახლებთ და 24-ბიტიან მნიშვნელობას გავცემთ
    always_ff @ (posedge clk or posedge rst)
        if (rst)
            ws <= '0;
        else if (sck_negedge)
        begin
            ws <= cnt_sd[5]; // 0-31-ზე 0, 32-63-ზე 1
            if (cnt_sd == 6'd0 || cnt_sd == 6'd31)
                if (ws == lr) // მხოლოდ იმ არხს ვინახავთ, რომელიც მოვითხოვეთ
                    // თუ პინები ცუდად არის მირჩილული, უცნაური მნიშვნელობები შეიძლება მოვიდეს,
                    // სწორი მნიშვნელობები დაახლოებით 100K-მდეა
                    if (shift[23-:6] == '0 || shift[23-:6] == '1)
                        value <= shift; // 24-ბიტიან მნიშვნელობას ვინახავთ
        end

endmodule

`endif
