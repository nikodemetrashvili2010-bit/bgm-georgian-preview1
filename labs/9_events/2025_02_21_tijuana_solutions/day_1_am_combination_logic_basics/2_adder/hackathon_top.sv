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

    // ორი 4-ბიტიანი რიცხვის ჯამი 5-ბიტიანი რიცხვია
    //
    //      1010
    //    + 1011
    //    ------
    //     10101  5 ბიტი, carry-ის გამო
    //
    //     led [4:0] ნიშნავს { led [4], led [3], led [2], led [1], led [0] }
    //     ამ კონსტრუქციას "bit slice" ჰქვია.

    assign led [4:0] = key [7:4] + key [3:0];

    // არითმეტიკა ლოგიკური ოპერაციებით
    //
    //    0      0      1      1   key [4]
    //  + 0    + 1    + 0    + 1   key [0]
    //  ---    ---    ---    ---
    //    0      1      1     10
    //                        ||
    //                        |+-- led [6]
    //                        +--- led [7]
    //
    // https://es.wikipedia.org/wiki/Sistema_binario

    // სავარჯიშო: შეამოწმეთ, რომ ქვემოთ მოცემული კოდი
    // იგივეს აკეთებს, რასაც:
    //
    // assign led [7:6] = key [4] + key [0];

    // START_SOLUTION

    assign led [7] = key [4] & key [0];
    assign led [6] = key [4] ^ key [0];

    // END_SOLUTION

endmodule
