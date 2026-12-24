// Board configuration: tang_nano_9k_lcd_480_272_tm1638_hackathon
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

    input  logic [8:0] x,
    input  logic [8:0] y,

    output logic [4:0] red,
    output logic [5:0] green,
    output logic [4:0] blue,

    inout  logic [3:0] gpio
);

    // START_SOLUTION
    logic [8:0] dx, dy;
    // END_SOLUTION

    always_comb
    begin
        red   = 0;
        green = 0;
        blue  = 0;

        if (x > 100 & x < 300 & y > 50 & y < 100)
            red = 31;

        // 31 ყველაზე დიდი 5-ბიტიანი რიცხვია, 5'b11111

        // სავარჯიშო 1: მოუხსენით კომენტარი კოდს, რომელიც ხატავს
        // მწვანე მართკუთხედს წითელი მართკუთხედის თავზე

        /*

        if (x > 150 & x < 350 & y > 70 & y < 120)
            green = 63;

        */

        // 63 ყველაზე დიდი 6-ბიტიანი რიცხვია, 6'b111111

        // სავარჯიშო 2: დაამატეთ ლურჯი მართკუთხედი,
        // რომელიც ორივე მართკუთხედს ნაწილობრივ ფარავს

        // START_SOLUTION

        if (x > 200 & x < 400 & y > 90 & y < 140)
            blue = 31;

        // END_SOLUTION

        // სავარჯიშო 3: ფერი ღილაკებით შეცვალეთ

        // START_SOLUTION

        if (x > 100 & x < 300 & y > 50 & y < 100)
            blue = key [0] ? 31 : 0;

        // END_SOLUTION

        // სავარჯიშო 4: პოზიცია ღილაკებით შეცვალეთ

        // START_SOLUTION

        dx = key [1] ? 50 : 0;
        dy = key [2] ? 70 : 0;

        if (x > 150 + dx & x < 170 + dx & y > 70 + dy & y < 90 + dy)
            green = 63;

        // END_SOLUTION

        // სავარჯიშო 5: დახატეთ წრე

        // START_SOLUTION

        if (x * x + y * y < 10000)
            red = 31;

        // END_SOLUTION
    end

endmodule
