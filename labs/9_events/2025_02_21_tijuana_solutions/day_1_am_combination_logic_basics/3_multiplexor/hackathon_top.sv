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

    // წაიკითხეთ თეორია: https://es.wikipedia.org/wiki/Multiplexor

    //------------------------------------------------------------------------

    assign sel = key [2];
    assign a   = key [1];
    assign b   = key [0];

    //------------------------------------------------------------------------

    // ხუთი სხვადასხვა იმპლემენტაცია

    always_comb  // კომბინაციური always ბლოკი
    begin
        if (sel == 1)     // თუ sel == 1
            led [0] = a;  //    led [0]-ზე "a"-ს მნიშვნელობა გადის
        else
            led [0] = b;  //    led [0]-ზე "b"-ს მნიშვნელობა გადის
    end

    //------------------------------------------------------------------------

    always_comb  // კომბინაციური always ბლოკი
    begin
        if (sel)          // პირობა თვითონ Boolean მნიშვნელობაა
            led [1] = a;
        else
            led [1] = b;
    end

    //------------------------------------------------------------------------

    assign led [2] = sel ? a : b;  // თუ sel == 1, ვირჩევთ a-ს, თუ არა, b-ს

    //------------------------------------------------------------------------

    // შეგიძლიათ "case"-იც გამოიყენოთ, ის "C"-ს "switch"-ს ჰგავს

    always_comb
    begin
        case (sel)
        1: led [3] = a;
        0: led [3] = b;
        endcase
    end

    //------------------------------------------------------------------------

    // თუ მხოლოდ ერთი ბრძანებაა, "begin/end" აუცილებელი არ არის

    always_comb  // კომბინაციური always ბლოკი
        if (sel)          // პირობა თვითონ Boolean მნიშვნელობაა
            led [4] = a;
        else
            led [4] = b;

    always_comb
        case (sel)
        1: led [5] = a;
        0: led [5] = b;
        endcase

    //------------------------------------------------------------------------

    // კონსტრუქციას "{ , }" კონკატენაცია ჰქვია

    wire [1:0] ab = { a, b };
    assign led [6] = ab [sel];

    // თუ sel == 0, ვირჩევთ ab [0]-ს, ის b-ს უდრის
    // თუ sel == 1, ვირჩევთ ab [1]-ს, ის a-ს უდრის

    //------------------------------------------------------------------------

    // სავარჯიშო: დაწერეთ mux-ი
    // "?" ოპერაციის, "if"-ის, "case"-ის და ბიტის არჩევის გამოყენების გარეშე.
    // გამოიყენეთ მხოლოდ "&", "|", "~" ოპერაციები და ფრჩხილები, "(" და ")".

    // START_SOLUTION

    assign led [7] = (a & sel) | (b & ~ sel);

    // END_SOLUTION

endmodule
