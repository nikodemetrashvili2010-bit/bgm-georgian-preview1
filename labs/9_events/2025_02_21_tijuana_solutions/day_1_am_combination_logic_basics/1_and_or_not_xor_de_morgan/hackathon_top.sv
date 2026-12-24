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

    assign led [0] = key [0] & key [1];

    // სავარჯიშო 1: შეცვალეთ ზემოთ მოცემული კოდი.
    // led [0]-ს მიანიჭეთ OR ოპერაციის (|) შედეგი.

    wire a = key [2];  // ახალი კონსტრუქცია: wire
    wire b = key [3];

    assign led [1] = a ^ b; // XOR ნიშნავს eXclusive OR-ს

    // სავარჯიშო 2: შექმენით დე მორგანის კანონების ილუსტრაცია:
    //
    // ~ (a & b) == ~ a | ~ b
    // ~ (a | b) == ~ a & ~ b
    //
    // https://es.wikipedia.org/wiki/Leyes_de_De_Morgan

    // START_SOLUTION

    assign led [2] = ~ (a &   b);
    assign led [3] = ~  a | ~ b;  // იგივე, რაც led [2]
    assign led [4] = ~ (a |   b);
    assign led [5] = ~  a & ~ b;  // იგივე, რაც led [5]

    // END_SOLUTION

endmodule
