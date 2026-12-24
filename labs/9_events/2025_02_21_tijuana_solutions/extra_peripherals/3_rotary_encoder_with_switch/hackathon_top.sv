// Board configuration: tang_nano_9k_lcd_480_272_tm1638_hackathon
// განახლებული hackathon_top.sv
module hackathon_top
(
    input  logic       clock,
    input  logic       slow_clock,
    input  logic       reset,

    input  logic [7:0] key,
    output logic [7:0] led,

    output logic [7:0] abcdefgh,
    output logic [7:0] digit,

    input  logic [8:0] x,
    input  logic [8:0] y,

    output logic [4:0] red,
    output logic [5:0] green,
    output logic [4:0] blue,

    inout  logic [3:0] gpio
);

    // სავარჯიშო: დაამატეთ ultrasonic მოდულის
    // და შვიდსეგმენტიანი ეკრანის კონტროლერის instance-ები,
    // შეაერთეთ ერთმანეთთან და GPIO-სთან

    // START_SOLUTION

    // rotary encoder-ის A და B სიგნალებისთვის
    wire a, b;

    // A და B პირდაპირ gpio პინებს ვუერთებთ
    assign a = gpio[2];
    assign b = gpio[3];

    // გადამრთველს პირდაპირ gpio[0]-ს ვუერთებთ
    wire sw = gpio[0];  // პირდაპირ GPIO0-დან

    wire [15:0] value;
    wire sw_state;

    rotary_encoder i_rotary_encoder
    (
        .clk      ( clock       ),
        .reset    ( reset       ),
        .a        ( a           ),
        .b        ( b           ),
        .value    ( value       ),
        .sw       ( sw          ),  // პირდაპირ გადამრთველიდან
        .sw_state ( sw_state    )
    );

    seven_segment_display
    # (.w_digit (8))
    i_7segment
    (
        .clk      ( clock       ),
        .rst      ( reset       ),
        .number   ( 32' (value) ),
        .dots     ( {8{sw_state}} ),  // წერტილებს გადამრთველის მდგომარეობა მართავს
        .abcdefgh ( abcdefgh    ),
        .digit    ( digit       )
    );

    // გადამრთველის მდგომარეობა ყველა LED-ზე ჩანს
    assign led = {8{sw_state}};  // LED-ებს გადამრთველის მდგომარეობა მართავს

endmodule