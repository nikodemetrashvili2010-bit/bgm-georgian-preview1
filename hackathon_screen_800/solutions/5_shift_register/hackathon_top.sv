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
    // shift register-ის მაგალითი ნელი, 1 Hz clock-ით

    wire button_on = | key;

    logic [7:0] shift_reg;

    always_ff @ (posedge slow_clock)
        if (reset)
            shift_reg <= 8'b11111111;
        else
            shift_reg <= { button_on, shift_reg [7:1] };
            // ან შეგიძლიათ ასე დაწეროთ:
            // shift_reg <= (button_on << 7) | (shift_reg >> 1);

    assign led = shift_reg;

    //------------------------------------------------------------------------
    // ვარიანტი, სადაც enable strobe გენერატორიდან მოდის

    /*
    wire enable;
    strobe_gen # (.clk_mhz (27), .strobe_hz (10))
    i_strobe_gen (.clk (clock), .rst (reset), .strobe (enable));

    wire button_on = | key;

    logic [7:0] shift_reg;

    always_ff @ (posedge clock)
        if (reset)
            shift_reg <= 8'b11111111;
        else if (enable)
            shift_reg <= { button_on, shift_reg [7:1] };
            // ან შეგიძლიათ ასე დაწეროთ:
            // shift_reg <= (button_on << 7) | (shift_reg >> 1);

    assign led = shift_reg;
    */

    //------------------------------------------------------------------------
    // ვარიანტი, სადაც enable მთვლელიდან მოდის

    /*
    logic [31:0] counter;

    always_ff @ (posedge clock)
        if (reset)
            counter <= 0;
        else
            counter <= counter + 1;

    wire enable = (counter [22:0] == 0);
    // აქ სცადეთ სხვა დიაპაზონები, მაგალითად "counter [20:0] == 0"

    wire button_on = | key;

    logic [7:0] shift_reg;

    always_ff @ (posedge clock)
        if (reset)
            shift_reg <= 8'b11111111;
        else if (enable)
            shift_reg <= { button_on, shift_reg [7:1] };
            // ან შეგიძლიათ ასე დაწეროთ:
            // shift_reg <= (button_on << 7) | (shift_reg >> 1);

    assign led = shift_reg;
    */

    //------------------------------------------------------------------------
    // სავარჯიშო 1: სინათლე საპირისპირო მიმართულებით ამოძრავეთ.

    // START_SOLUTION
    // END_SOLUTION

    //------------------------------------------------------------------------
    // სავარჯიშო 2: სინათლე წრეზე ამოძრავეთ.
    // სხვა ღილაკით მოძრავი სინათლე ისევ ჩამქრალ მდგომარეობაში დააბრუნეთ.

    // START_SOLUTION
    // END_SOLUTION

    //------------------------------------------------------------------------
    // სავარჯიშო 3: shift register-ის მდგომარეობა შვიდსეგმენტიან ეკრანზე
    // ისე აჩვენეთ, რომ სინათლე წრეზე მოძრაობდეს.

    // START_SOLUTION
    // END_SOLUTION

endmodule
