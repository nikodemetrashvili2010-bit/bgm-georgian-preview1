module convert
# (
    parameter  w_in  = 24, // input სიგნალის ბიტების რაოდენობა
               w_out = 16, // output სიგნალის ბიტების რაოდენობა
               lev   = 17, // input სიგნალის ბიტი, რომელიც output-ის MSB-ს შეესაბამება,
                           // რაც უფრო პატარაა lev, მით უფრო ხმამაღალია output-ი
               agc   = 1   // დონის ავტომატური რეგულირება ჩართულია
)
(
    input                             clk,
    input                             rst,
    input  logic signed [w_in  - 1:0] in,  // input სიგნალი
    output logic signed [w_out - 1:0] out, // output სიგნალი
    output logic                      led, // აჩვენებს, რომ output სიგნალი შევზღუდეთ
    output logic        [        2:0] vol  // ხმის დონის ინდიკატორი, თუ 2-5-ია, lev გაზარდეთ
);

    logic signed [w_in  - 1:0] ina; // input სიგნალი დონის ავტომატური რეგულირების შემდეგ
    logic        [w_in  - 1:0] ing; // input სიგნალის საშუალო დონე რეგულირების შემდეგ
    logic        [        2:0] gk;  // input სიგნალის შესუსტების კოეფიციენტი
    logic        [        1:0] gka; // კოეფიციენტის 1-ლი ნაწილი, input სიგნალის shift-ით
    logic        [        1:0] gkb; // კოეფიციენტის მე-2 ნაწილი, input სიგნალის shift-ით
    logic        [       24:0] cnt; // სინქრონიზაციის მთვლელი

    assign vol = gk;

    // input სიგნალის დონისა და ბიტების რაოდენობის გარდაქმნა
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            out <= '0;
            led <= '0;
        end
        // თუ input-ის დონე ზღვარს აჭარბებს, output სიგნალს ვზღუდავთ
        else if (ina [w_in - 1 : lev] != {(w_in - lev) {ina [w_in - 1]}}) begin
            out <= {ina [w_in - 1], {w_out - 1 { ~ ina [w_in - 1]}}};
            led <= '1;              // აჩვენებს, რომ output სიგნალი შევზღუდეთ
        end
        else begin
        // თუ input სიგნალიდან იმაზე ნაკლებ ბიტს ვიღებთ, ვიდრე output-ის სიგანეა,
        // ბოლოში ნიშნის ბიტებით ვავსებთ.
            out <= {lev < (w_out - 1) ? ina [lev : 0]   : ina [lev -: w_out],
                   {lev < (w_out - 1) ? w_out - 1 - lev : 0 {ina [w_in - 1]}}};
            led <= '0;              // შეზღუდვა აღარ არის, led-ს ვაქრობთ
        end
    end

generate

if (agc) begin : agc_y  // დონის ავტომატური რეგულირება ჩართულია

    // სინქრონიზაციის მთვლელი
    always_ff @(posedge clk or posedge rst)
        if (rst)
            cnt <= '0;
        else
            cnt <= cnt + 1'b1;

    // Rectifier-ი და დაბალი სიხშირის (anti-aliasing) ფილტრი, რომ input სიგნალის დონე შევაფასოთ
    always_ff @(posedge clk or posedge rst)
        if (rst)
            ing <= '0;
        else if ( & cnt[8:0] )
            ing <= ing - (ing >>> 8) + ((ina [w_in - 1] ? - ina : ina) >>> 8);

    // input სიგნალის შესუსტების მთვლელი hysteresis-ით
    always_ff @(posedge clk or posedge rst)
        if (rst)
            gk <= '0;
        // თუ საშუალო დონე ზღვარს აჭარბებს, მთვლელი პერიოდულად იზრდება
        else if ( | ing [lev -: 4] && & cnt[20:0] && (gk < 5))
            gk <= gk + 1'b1;
        // თუ დონე მინიმუმზე ნაკლებია, ხმას ისევ ვუწევთ
        else if ( ~| ing [lev -: 5] && & cnt && gk)
            gk <= gk - 1'b1;

    // shift-ის კოეფიციენტებს მაშინ ვწერთ, როცა input სიგნალი ნულზე გადის,
    // რომ output სიგნალში ტკაცუნი არ ისმოდეს
    always_ff @(posedge clk or posedge rst)
        if (rst) begin
            gka <= '0;
            gkb <= '0;
        end
        else if (in [w_in - 1] != ina [w_in - 1]) begin
            gka <= {gk[2], gk[1]};
            gkb <= {gk[0], {gk[0] & (gk[1] | gk[2])}};
        end

    // ხმას input სიგნალის shift-ით ვარეგულირებთ, როცა gkb = 0, მეორე ნაწილი გამორთულია
    // input სიგნალი მრავლდება კოეფიციენტზე: 1, 0.75, 0.5, 0.375, 0.25 ან 0.125
    always_ff @(posedge clk or posedge rst)
        if (rst)
            ina <= '0;
        else
            ina <= (in >>> gka) - (gkb ? (in >>> gkb) : 1'sb0);

end

else begin : agc_n  // დონის ავტომატური რეგულირება გამორთულია

    assign ina = in;
    assign gk  = '0;

end

endgenerate

endmodule
