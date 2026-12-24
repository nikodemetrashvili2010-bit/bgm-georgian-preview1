`include "config.svh"

module lab_top
# (
    parameter  clk_mhz       = 50,
               w_key         = 4,
               w_sw          = 8,
               w_led         = 8,
               w_digit       = 8,
               w_gpio        = 100,

               screen_width  = 640,
               screen_height = 480,

               w_red         = 4,
               w_green       = 4,
               w_blue        = 4,

               w_x           = $clog2 ( screen_width  ),
               w_y           = $clog2 ( screen_height )
)
(
    input                        clk,
    input                        slow_clk,
    input                        rst,

    // ღილაკები, გადამრთველები, LED-ები

    input        [w_key   - 1:0] key,
    input        [w_sw    - 1:0] sw,
    output logic [w_led   - 1:0] led,

    // დინამიკური შვიდსეგმენტიანი ეკრანი

    output logic [          7:0] abcdefgh,
    output logic [w_digit - 1:0] digit,

    // გრაფიკა

    input        [w_x     - 1:0] x,
    input        [w_y     - 1:0] y,

    output logic [w_red   - 1:0] red,
    output logic [w_green - 1:0] green,
    output logic [w_blue  - 1:0] blue,

    // მიკროფონი, ხმის output-ი და UART

    input        [         23:0] mic,
    output       [         15:0] sound,

    input                        uart_rx,
    output                       uart_tx,

    // ზოგადი დანიშნულების input/output

    inout        [w_gpio  - 1:0] gpio
);

/*
wire clk2 = key [0];
logic r;

always @ (posedge clk2)
   r <= sw [0];

assign led [0] = r;
*/

/*
logic r;

always_latch
   if (key [0])
       r = sw [0];

assign led [0] = r;
*/

    jk_trigger_MasterSlave tr
    (
        .clk (key [0]),
        .j   (sw  [0]),
        .k   (sw  [1]),
        .q   (led [0]),
        .q_n (led [1])
    );

/*
    sr_latch lat
    (
        .r   (sw  [0]),
        .s   (sw  [1]),
        .q   (led [0]),
        .q_n (led [1])
    );
*/

`ifdef UNDEFINED

    //------------------------------------------------------------------------

    // assign led        = '0;
       assign abcdefgh   = '0;
       assign digit      = '0;
       assign red        = '0;
       assign green      = '0;
       assign blue       = '0;
       assign sound      = '0;
       assign uart_tx    = '1;

    //------------------------------------------------------------------------

    wire a = key [0];
    wire b = key [1];

    wire result = a ^ b;

    assign led [0] = result;

    assign led [1] = key [0] ^ key [1];
    //assign led [2] = a ^ b;

    //------------------------------------------------------------------------

    /*
    `ifndef VERILATOR

    generate
        if (w_led > 2)
        begin : unused_led
            assign led [w_led - 1:2] = '0;
        end
    endgenerate

    `endif
    */

    //------------------------------------------------------------------------

    // სავარჯიშო 1: შეცვალეთ ქვემოთ მოცემული კოდი.
    // led [2]-ს მიანიჭეთ AND ოპერაციის შედეგი.
    //
    // თუ თქვენს დაფაზე led [2] არ არის,
    // ზემოთ მოცემული კოდი გადააქციეთ კომენტარად და ხელახლა გამოიყენეთ led [0].

    // assign led [2] =

    // სავარჯიშო 2: შეცვალეთ ქვემოთ მოცემული კოდი.
    // led [3]-ს მიანიჭეთ XOR ოპერაციის შედეგი
    // "^" ოპერაციის გამოყენების გარეშე.
    // გამოიყენეთ მხოლოდ "&", "|", "~" ოპერაციები და ფრჩხილები, "(" და ")".

    // assign led [3] =

    // სავარჯიშო 3: შექმენით დე მორგანის კანონების ილუსტრაცია:
    //
    // ~ (a & b) == ~ a | ~ b
    // ~ (a | b) == ~ a & ~ b

`endif

endmodule
