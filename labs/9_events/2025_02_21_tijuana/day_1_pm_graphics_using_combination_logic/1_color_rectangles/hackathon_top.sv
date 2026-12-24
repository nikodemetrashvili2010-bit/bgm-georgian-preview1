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


        // 63 ყველაზე დიდი 6-ბიტიანი რიცხვია, 6'b111111

        // სავარჯიშო 2: დაამატეთ ლურჯი მართკუთხედი,
        // რომელიც ორივე მართკუთხედს ნაწილობრივ ფარავს

    end

endmodule
