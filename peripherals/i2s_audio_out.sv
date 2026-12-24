// PCM5102A-ს XSMT პინი 3.3v-ს უნდა შეუერთდეს,
// FLT, DEMP და FMT პინები კი GND-ს.
//
// Digilent Pmod AMP3-ზე JP3 jumper-ი დაყენებულია, რეჟიმი I2S-ია.

module i2s_audio_out
# (
    parameter clk_mhz             = 50,
              in_res              = 16,  // ხმის sample-ის ბიტების რაოდენობა

              // სტანდარტული I2S-ისთვის align_right = 0,
              // ანუ მნიშვნელობა LRCLK სიგნალის მიმართ მარცხნივ არის გასწორებული,
              // MSB - Most Significant Bit Justified.

              // PT8211 DAC-ისთვის align_right = 1,
              // ანუ მნიშვნელობა LRCLK სიგნალის მიმართ მარჯვნივ არის გასწორებული,
              // LSB - Least Significant Bit Justified.

              align_right         = 0,

              // სტანდარტული I2S-ისთვის offset_by_one_cycle = 1,
              // ანუ მნიშვნელობის გადაცემა LRCLK სიგნალზე
              // 1 clock ციკლით გვიან იწყება

              // PT8211 DAC-ისთვის offset_by_one_cycle = 0,
              // ანუ მნიშვნელობის გადაცემა LRCLK სიგნალის შეცვლისთანავე იწყება.

              offset_by_one_cycle = 1,

              // input სიგნალს ვაორმაგებთ, თუ მაქსიმუმზე მეტი ხმა გვჭირდება.
              // ამ დროს სიგნალი გადაიტვირთება და დამახინჯდება

              loud                = 0
)
(
    input                 clk,
    input                 reset,
    input  [in_res - 1:0] data_in,
    output                mclk,
    output                bclk,
    output                lrclk,  // LRCLK - 32 ბიტი L, 32 ბიტი R
    output                sdata
);

    // რამდენი ბიტი იგზავნება LRCLK-ის ნახევარ პერიოდში

    localparam W_OUT_VALUE = 32;

    // სტანდარტული სიხშირეებია 12.288 MHz, 3.072 MHz და 48 KHz.
    // ჩვენ ცოტა უფრო მაღალ სიხშირეებს ვიყენებთ,
    // მაგრამ იგივე თანაფარდობით: 256:64:1.

    // clk_mhz-ს ამ დიაპაზონებად ვაჯგუფებთ:
    // (12-19), (20-35), (36-67), (68-131).

    localparam MCLK_BIT  =  (clk_mhz <= 12) ? 0 : $clog2 (clk_mhz - 4) - 4,
               BCLK_BIT  =  MCLK_BIT + 2,
               LRCLK_BIT =  BCLK_BIT + 6;

    logic   [LRCLK_BIT   - 1:0] clk_div;
    logic   [W_OUT_VALUE - 1:0] shift;
    logic   [W_OUT_VALUE - 1:0] data_aligned;
    logic signed [in_res - 1:0] data_in_loud;

    generate

        if (MCLK_BIT)
        begin : gen_MCLK_BIT
            assign mclk = clk_div [MCLK_BIT - 1];
        end
        else
        begin : gen_not_MCLK_BIT
            assign mclk = clk;
        end

    endgenerate

    assign bclk  = clk_div [BCLK_BIT    - 1];
    assign lrclk = clk_div [LRCLK_BIT   - 1];
    assign sdata = shift   [W_OUT_VALUE - 1];

    // input სიგნალს ვაორმაგებთ, გადატვირთვით (თუ loud = 1)

    always_ff @(posedge clk or posedge reset)
        if (reset)
            data_in_loud <= '0;
        else if ((data_in [in_res - 2] ^ data_in [in_res - 1]) && loud)
            data_in_loud <= {data_in [in_res - 1],
            {(in_res - 1) {~ data_in [in_res - 1]}}};
        else
            data_in_loud <= {data_in [in_res - 1],
                            {data_in [in_res - 2:0] <<< loud}};

    // მონაცემებს LRCLK-ის (მას ზოგჯერ WS ჰქვია) მიმართ მარჯვნივ ვასწორებთ
    // ან მარცხნივ, ანუ MSB-დან ვიწყებთ.

    assign data_aligned
        = align_right ?
              W_OUT_VALUE' (data_in_loud)
            : { data_in_loud, { W_OUT_VALUE - in_res { 1'b0 } } };

    always_ff @ (posedge clk or posedge reset)
        if (reset)
            clk_div <= '0;
        else
            clk_div <= clk_div + 1'd1;

    always_ff @ (posedge clk or posedge reset)
    begin
        if (reset)
        begin
            shift <= '0;
        end
        else
        begin
            if ( clk_div [LRCLK_BIT - 2:0]
                 ==
                 { { LRCLK_BIT - BCLK_BIT - 1
                         { ! offset_by_one_cycle } },

                   { BCLK_BIT { 1'b1 } } } )
            begin
                shift <= data_aligned;
            end
            else if (clk_div [BCLK_BIT - 1:0] == '1)
            begin
                // shift, რომ მონაცემები ბიტ-ბიტად გავიდეს
                shift <= shift << 1;
            end
        end
    end

endmodule
