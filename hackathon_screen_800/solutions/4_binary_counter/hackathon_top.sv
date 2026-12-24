// Board configuration: tang_nano_9k_lcd_800_480_tm1638_hackathon
// ამ მოდულში პარამეტრები ცოტაა და ტიპების წესებს მკაცრად არ ვიცავთ

module hackathon_top
(
    input  logic       clock,
    input  logic       slow_clock,
    input  logic       reset,

    input  logic [7:0] key,
    output logic [7:0] led,

    // დინამიკური შვიდსეგმენტიანი ეკრანი

    output logic [7:0] abcdefgh,
    output logic [7:0] digit,

    // LCD ეკრანის ინტერფეისი

    input  logic [9:0] x,
    input  logic [8:0] y,

    output logic [4:0] red,
    output logic [5:0] green,
    output logic [4:0] blue,

    inout  logic [3:0] gpio
);

    //------------------------------------------------------------------------
    // მთვლელი ნელი, 1 Hz clock-ით (წამში ერთხელ)

    wire reset_from_key = key [0];

    logic [31:0] counter;

    always_ff @ (posedge slow_clock)
        if (reset_from_key)
            counter <= 0;
        else
            counter <= counter + 1;

    assign led = counter [7:0];

    //------------------------------------------------------------------------
    //  output-ი შვიდსეგმენტიან ეკრანზე

    /*
    seven_segment_display # (.w_digit (8)) i_7segment
    (
        .clk      ( clock    ),
        .rst      ( reset    ),
        .number   ( counter  ),
        .dots     ( '0       ),  // ეს ჩანაწერი ნიშნავს: "ყველა ბიტი 0"
        .abcdefgh ( abcdefgh ),
        .digit    ( digit    )
    );
    */

    //------------------------------------------------------------------------
    // free running მთვლელი 27 MHz clock-ით.
    // ზემოთ მოცემული კოდი გადააქციეთ კომენტარად, ქვემოთ მოცემულს კი მოუხსენით კომენტარი.
    //
    // სავარჯიშო 1:
    //
    // როგორ შეცვლით LED-ების ციმციმის სიჩქარეს?
    // LED-ებზე გამოსატანად სცადეთ ბიტების სხვადასხვა დიაპაზონი.

    /*

    logic [31:0] counter;

    always_ff @ (posedge clock)
        if (reset)
            counter <= 0;
        else
            counter <= counter + 1;

    assign led = counter [31:24];  // სცადეთ აქ [23:16]

    */

    // assign led = counter >> 20;  // სცადეთ shift-ის სხვა გზა

    // სცადეთ "else"-ის შემდეგ "if (key)" დაამატოთ.

    //------------------------------------------------------------------------
    // სავარჯიშო 2: ღილაკით მართული მთვლელი.
    // ზემოთ მოცემული კოდი გადააქციეთ კომენტარად.
    // ქვემოთ მოცემულ კოდს მოუხსენით კომენტარი და დაასინთეზეთ.
    // დააჭირეთ ღილაკს და ნახეთ, როგორ იზრდება მთვლელი.
    //
    // შეცვალეთ დიზაინი, მაგალითად:
    //
    // 1. ერთი ღილაკი მთვლელს ზრდის, მეორე ამცირებს.
    //
    // 2. ორი მთვლელი, რომლებსაც სხვადასხვა ღილაკი მართავს
    // და LED-ების სხვადასხვა ჯგუფზე ჩანს.

    // START_SOLUTION

    /*

    wire k = | key;  // რომელიმე ღილაკი დაჭერილია

    logic k_previous;

    always_ff @ (posedge clock)
        if (reset)
            k_previous <= 0;
        else
            k_previous <= k;

    wire k_pressed = k & ~ k_previous;

    always_ff @ (posedge clock)
        if (reset)
            led <= 0;
        else if (k_pressed)
            led <= led + 1;
    */

    // END_SOLUTION

endmodule
