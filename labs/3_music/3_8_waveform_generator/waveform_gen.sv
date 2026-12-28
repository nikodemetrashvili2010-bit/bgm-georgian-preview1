module waveform_gen
# (
    parameter clk_mhz        = 50,
              y_width        = 16,      // ხმის sample-ის ბიტების რაოდენობა
              waveform_width = 4,
              y_max          = 21844,   // ამპლიტუდა, < 30000, რომ არ გადაივსოს
              freq           = 440      // სიხშირე
)
(
    input                         clk,
    input                         rst,
    input        [           2:0] octave,
    input        [           3:0] waveform, // სიგნალის ფორმა
    output logic [y_width  - 1:0] y
);

    // clk_mhz-ს ამ დიაპაზონებად ვაჯგუფებთ:
    // (12-19), (20-35), (36-67), (68-131).
    // Sampling_rate = clk (mhz) / 32  ( < 36 mhz)
    //               = clk (mhz) / 64  (36-67 mhz)
    //               = clk (mhz) / 128 ( > 67 mhz)

    localparam CLK_BIT  =  $clog2 (clk_mhz - 4);
    localparam CLK_DIV_DATA_OFFSET = {{CLK_BIT - 1 {1'b0}}, 1'b1};

    //  სამკუთხა სიგნალის გენერატორის ვერტიკალური ნაბიჯი

    localparam   [y_width - 1:0] step = ((y_max / clk_mhz) * freq *
                 (clk_mhz < 36 ? 1 : (clk_mhz > 67 ? 4 : 2))) / 7808;

    logic        [CLK_BIT - 1:0] clk_div;
    logic        [          0:0] down = '0;

    logic signed [y_width - 1:0] yt   = '0;
    logic        [y_width - 1:0] ys;
    logic        [y_width - 1:0] yq;

    always_ff @(posedge clk or posedge rst)
        if (rst)
            clk_div <= '0;
        else
            clk_div <= clk_div + 1'b1;

    //  სამკუთხა სიგნალის გენერატორი ( signed ფორმატი )
    //  ერთი sample-ი L და R აუდიო არხებისთვის

    always_ff @(posedge clk)
        if ((clk_div == CLK_DIV_DATA_OFFSET)
              && (((yt < - $signed (y_max)) &&   down) ||
                  ((yt >   $signed (y_max)) && ~ down)))
            down <= ~ down;
        else if ((clk_div == CLK_DIV_DATA_OFFSET) && ! down)
            yt   <= yt +   $signed (step);
        else if ((clk_div == CLK_DIV_DATA_OFFSET) &&   down)
            yt   <= yt -   $signed (step);

    //  სიგნალის არჩევა

    always_ff @(posedge clk or posedge rst)
    begin
        if (rst)
            y <= '0;
        else
        case (waveform)
            'b0001: y <= ys; // სინუსური
            'b0010: y <= yt; // სამკუთხა
            'b0100: y <= yq; // მართკუთხა
           default: y <= '0;
        endcase
    end

    sinus
    # (
        .y_width  ( y_width )
    )
    i_sinus
    (
        .clk      ( clk     ),
        .rst      ( rst     ),
        .y_max    ( y_max   ),
        .yt       ( yt      ),
        .ys       ( ys      )
    );

    square
    # (
        .y_width  ( y_width )
    )
    i_square
    (
        .y_max    ( y_max   ),
        .yt       ( yt      ),
        .yq       ( yq      )
    );

endmodule

    //  სინუსური სიგნალის გენერატორი სამკუთხა სიგნალიდან ( signed ფორმატი )

module sinus
# (
    parameter y_width = 24  // ხმის sample-ის ბიტების რაოდენობა
)
(
    input                        clk,
    input                        rst,
    input  logic [y_width - 1:0] y_max,
    input  logic [y_width - 1:0] yt,
    output logic [y_width - 1:0] ys
);
    localparam   [y_width - 1:0] MAX = '1;

    // მუშაობს როგორც სიგნალების ანალოგური გენერატორი ICL8038.
    // სინუსურ სიგნალს ასე ვიღებთ: სამკუთხა სიგნალს არაწრფივ
    // გარდამქმნელში ვატარებთ. რაც უფრო უახლოვდება სამკუთხა სიგნალი
    // მაქსიმუმს ან მინიმუმს, მით უფრო მცირდება გარდამქმნელის
    // გადაცემის კოეფიციენტი. სინუსის სიზუსტე 1%-ია.

    always_ff @(posedge clk) begin
    if     (yt > (MAX >> 1)) begin
        if       (yt >    MAX - (y_max >> 1) + (y_max >> 4)) // უარყოფითი ნახევარტალღა
            ys <= yt -  ((MAX - yt) >> 1) + ((MAX - yt) >> 5);
        else if  (yt >   (MAX - (y_max >> 1) - (y_max >> 3)))
            ys <= yt +  ((MAX - yt) >> 4) - (y_max >> 2);
        else if  (yt >    MAX - (y_max >> 1) - (y_max >> 2) - (y_max >> 4))
            ys <= MAX - ((MAX - yt) >> 1) - ((MAX - yt) >> 4) - (y_max >> 1);
        else
            ys <= MAX - ((MAX - yt) >> 3) - ((MAX - yt) >> 5) - y_max +
                                                (y_max >> 3) + (y_max >> 5);
    end
    else begin
        if        (yt < (y_max >> 1) - (y_max >> 4)) // < 0.4375  y_max
            ys <=  yt + (yt >> 1) - (yt >> 5);       //                 + 1.46875 yt
        else if   (yt < (y_max >> 1) + (y_max >> 3)) // < 0.625   y_max
            ys <=  yt - (yt >> 4) + (y_max >> 2);    //   0.25    y_max + 0.9375  yt
        else if   (yt < (y_max >> 1) +
                        (y_max >> 2) + (y_max >> 4)) // < 0.8125  y_max
         ys <= (yt >> 1) + (yt >> 4) + (y_max >> 1); //   0.5     y_max + 0.5625  yt
        else                                         //   0.84375 y_max + 0.15625 yt
            ys <= (yt >> 3) + (yt >> 5) +
                y_max - (y_max >> 3) - (y_max >> 5);
    end
    end

endmodule

    //  მართკუთხა სიგნალის გენერატორი სამკუთხა სიგნალიდან ( signed ფორმატი )

module square
# (
    parameter y_width = 24  // ხმის sample-ის ბიტების რაოდენობა
)
(
    input      [y_width - 1:0] y_max,
    input      [y_width - 1:0] yt,
    output     [y_width - 1:0] yq
);
    localparam [y_width - 1:0] MAX = '1;

    assign yq = (yt > (MAX >> 1)) ?
               ((yt > (MAX - (y_max >> 6))) ? MAX : (MAX - y_max)) :
              (((yt < (y_max >> 6))) ? '0 : y_max);

endmodule

    // ---------------------------------------------------------------------------
    //
    // სიგნალები ვექტორული გრაფიკის მსგავსად "იხატება": წინასწარ გამოთვლილი
    // sample-ების ცხრილი არ გვაქვს, მნიშვნელობა მუშაობის დროს გამოითვლება.
    // input-ი "waveform" ირჩევს, რა დაიხატოს:
    // 'b0001 - სინუსური, 'b0010 - სამკუთხა, 'b0100 - მართკუთხა.
    //
    // 1. სამკუთხა. ეს მარტივია: signed accumulator yt ყოველ sample-ზე ერთი და
    //    იმავე ნაბიჯით იზრდება ან მცირდება და -y_max-სა და +y_max-ს შორის
    //    მოძრაობს. ნაბიჯი სიხშირეს განსაზღვრავს, y_max კი ამპლიტუდას.
    //    ამპლიტუდა ნებისმიერი შეიძლება იყოს, მთავარია, შუალედური გამოთვლები
    //    არ გადაივსოს.
    //
    // 2. სინუსური. სამკუთხა სიგნალი y_max-თან ერთად "sinus" მოდულში შედის,
    //    ამიტომ სინუსი ნებისმიერ არჩეულ ამპლიტუდას მიჰყვება. გარდამქმნელი
    //    ბაძავს სიგნალების გენერატორის ანალოგურ ჩიპს ICL8038: სამკუთხა
    //    სიგნალის კუთხეებს არაწრფივი გარდამქმნელი ამრგვალებს, რომლის
    //    გაძლიერება პიკთან მიახლოებისას მცირდება (ორიგინალ ჩიპში ეს
    //    ანალოგურად კეთდება, ნახეთ სურათი ICL8038-ის datasheet-ში; იდეას ამ
    //    folder-ში ICL8038.jpg და Waves.jpg აჩვენებს).
    //
    //    ციფრულად სინუსს სწორი მონაკვეთებით ვაწყობთ (piecewise-linear
    //    approximation). დადებითი და უარყოფითი მხარე ცალ-ცალკე მუშავდება,
    //    if-ის სიმეტრიულ ტოტებში. თითოეული ნახევარტალღა 3 წერტილზე იყოფა, იქ,
    //    სადაც სამკუთხა სიგნალი y_max-ის 43.75%-ს, 62.5%-სა და 81.25%-ს
    //    აღწევს. სულ 4 მონაკვეთი გამოდის. მონაკვეთის შიგნით output-ს მხოლოდ
    //    shift-ებითა და შეკრებით ვითვლით: ყველა კოეფიციენტი 2-ის ხარისხების
    //    კომბინაციაა, ამიტომ აპარატურული multiplier-ი არ გვჭირდება. თან
    //    y_max-ის (input-ის ამპლიტუდის) ფიქსირებულ ნაწილს ვამატებთ, რომ
    //    მონაკვეთების საზღვრებზე დონე აღდგეს. მონაკვეთების გაძლიერება
    //    არის 1.46875, 0.9375, 0.5625 და 0.15625, ნახეთ კომენტარები
    //    კოეფიციენტებით sinus მოდულის ბოლოს. მიღებული სინუსის სიზუსტე
    //    ნებისმიერი ამპლიტუდისთვის დაახლოებით 1%-ია.
    //
    // 3. მართკუთხა. სამკუთხა სიგნალიდან მიიღება: "square" მოდულში მას
    //    ზღვართან ვადარებთ.
    //
    // ეს მოდული testbench-შიც გამოდგება სატესტო სიგნალის გენერატორად:
    // ჩასვით (ან დააკოპირეთ) tb.sv-ში და DUT-ს სიგნალი მისგან მიაწოდეთ,
    // მაგალითად, მიკროფონის ნაცვლად - ნახეთ labs/3_music/3_11_microphone_monitor.
    //
    // ---------------------------------------------------------------------------
