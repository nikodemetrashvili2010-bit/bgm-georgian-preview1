`include "config.svh"

module lab_top
# (
    parameter  clk_mhz       = 33,
               w_key         = 8,
               w_sw          = 5,
               w_led         = 8,
               w_digit       = 8,
               w_gpio        = 32,

               screen_width  = 640,
               screen_height = 480,
               w_red         = 5,
               w_green       = 6,
               w_blue        = 5,
               w_x           = $clog2 ( screen_width  ),
               w_y           = $clog2 ( screen_height ),

               w_sound       = 16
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

    // მიკროფონები, ხმის output-ი და UART
    input  logic signed [    6:0][23:0] mic,
    output logic signed [w_sound - 1:0] sound,

    input                        uart_rx,
    output                       uart_tx,

    // ზოგადი დანიშნულების input/output
    inout        [w_gpio  - 1:0] gpio
);

    //------------------------------------------------------------------------

    // მიკროფონები: mic_1->მარჯვენა(2) mic_2->მარცხენა(2) mic_3->ქვედა mic_4->ზედა
    logic signed [12:0] mic_1, mic_2, mic_3, mic_4;
    logic               start, white, white_disp, red_disp, green_disp, blue_disp;
    logic        [ 3:0] min_index_h, min_index_v, av_index_h, av_index_v, counter;
    logic  [4:0] [w_x + w_y - 11:0] white_prev; // ხმის განმეორებადი კოორდინატები
    logic        [0:12] [31:0] data_rgb; // მონაცემები addressable LED-ებისთვის
    wire         [15:0] vol;
    localparam          agc = 1'b0; // მიკროფონის დონის ავტომატური რეგულირების ჩართვა

    assign red     = {red_disp  , {w_red   - 1{white_disp}}}; //
    assign green   = {green_disp, {w_green - 1{white_disp}}}; // - ფერის არჩევა
    assign blue    = {blue_disp , {w_blue  - 1{white_disp}}}; //
    assign sound   = '0;
    assign uart_tx = '1;

    //------------------------------------------------------------------------

    // LED-ები [3:0] მიკროფონის გადატვირთვას აჩვენებს
    // მიკროფონიდან ლოკატორში შესული სიგნალის დონის რეგულირება
    // მოდული common folder-შია
    convert
    # (
        .w_in  ( 24        ),
        .w_out ( 13        ),
        .lev   ( 18        ),
        .agc   ( agc       )
    )
    i_convert_1
    (
        .clk   ( clk       ),
        .rst   ( rst       ),
        .in    ( mic[1] +
                 mic[2]    ),
        .out   ( mic_1     ),
        .led   ( led[0]    ),
        .vol   ( vol[2:0]  )
    );

    convert
    # (
        .w_in  ( 24        ),
        .w_out ( 13        ),
        .lev   ( 18        ),
        .agc   ( agc       )
    )
    i_convert_2
    (
        .clk   ( clk       ),
        .rst   ( rst       ),
        .in    ( mic[4] +
                 mic[5]    ),
        .out   ( mic_2     ),
        .led   ( led[1]    ),
        .vol   ( vol[6:4]  )
    );

    convert
    # (
        .w_in  ( 24        ),
        .w_out ( 13        ),
        .lev   ( 17        ),
        .agc   ( agc       )
    )
    i_convert_3
    (
        .clk   ( clk       ),
        .rst   ( rst       ),
        .in    ( mic[3]    ),
        .out   ( mic_3     ),
        .led   ( led[2]    ),
        .vol   ( vol[10:8] )
    );

    convert
    # (
        .w_in  ( 24        ),
        .w_out ( 13        ),
        .lev   ( 17        ),
        .agc   ( agc       )
    )
    i_convert_4
    (
        .clk   ( clk       ),
        .rst   ( rst       ),
        .in    ( mic[0]    ),
        .out   ( mic_4     ),
        .led   ( led[3]    ),
        .vol   ( vol[14:12])
    );

    // 8-ციფრიან ეკრანზე ჩანს გაზომილი მნიშვნელობა ჰორიზონტალურად და ვერტიკალურად
    // 0-დან (ზედა მარცხენა კუთხე) F-მდე, იგივე მნიშვნელობები უფრო იშვიათი განახლებით
    // და რამდენად ასუსტებს თითოეულ მიკროფონს დონის ავტომატური რეგულირება
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            counter    <= '0;
            av_index_h <= '0;
            av_index_v <= '0;
        end
        else if (y > screen_height) begin
            start <= 1'b1;
            if (!start)
            counter <= counter + 1'b1;
        end
        else begin
            if (counter == 4'b1111) begin
            av_index_h <= min_index_h;
            av_index_v <= min_index_v;
            end
            start   <= 1'b0;
        end
    end

    // დინამიკური შვიდსეგმენტიანი ეკრანი
    // მოდული common folder-შია
    seven_segment_display
    # (
        .w_digit  ( w_digit   ),
        .clk_mhz  ( clk_mhz   )
    )
    i_7segment
    (
        .clk      ( clk       ),
        .rst      ( rst       ),
        .number   ( {vol,
                  min_index_h,
                  min_index_v,
                  av_index_h,
                  av_index_v} ),
        .dots     (8'b01010101),
        .abcdefgh ( abcdefgh  ),
        .digit    ( digit     )
    );

    //------------------------------------------------------------------------

    // მიმართულების დადგენა პირდაპირი და დაყოვნებული სიგნალების გამოკლებით
    locator
    # (
        .clk_mhz     ( clk_mhz     )
    )
    i_locator
    (
        .clk         ( clk         ),
        .rst         ( rst         ),
        .start       ( start       ),
        .min_index_h ( min_index_h ),
        .min_index_v ( min_index_v ),
        .mic_1       ( mic_1       ),
        .mic_2       ( mic_2       ),
        .mic_3       ( mic_3       ),
        .mic_4       ( mic_4       )
    );

    // პოზიციის ხატვა
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            white      <= 1'b0;
            red_disp   <= 1'b0;
            green_disp <= 1'b0;
            blue_disp  <= 1'b0;
            white_prev <= '0;
        end
        // კადრის ბოლოში გამეორებებს ვითვლით, რომ შედეგი გავფილტროთ
        else if ((y > screen_height) && !start) begin
            white_prev[1] <= white_prev[0];
                if (white_prev[1] == white_prev[0]) begin
                white_prev[2] <= white_prev[1];
                    if (white_prev[2] == white_prev[1]) begin
                    white_prev[3] <= white_prev[2];
                        if (white_prev[3] == white_prev[2])
                        white_prev[4] <= white_prev[3];
                    end
                end
        end
        else begin
            if (screen_width == 800) begin : screen_w_800
                // ვადგენთ მომენტს, როცა მიმდინარე პიქსელის პოზიცია გაზომილ მნიშვნელობას ემთხვევა
                white <= (x[w_x - 1:5] == min_index_h + (min_index_h >> 1) +
                (min_index_h >> 3)) && (y[w_y - 1:5] == min_index_v - (min_index_v >> 3));
                blue_disp  <= white_prev[1] == {x[w_x - 1:5], y[w_y - 1:5]}; // ჩვენება
                green_disp <= white_prev[2] == {x[w_x - 1:5], y[w_y - 1:5]}; // ჩვენება
                red_disp   <= white_prev[3] == {x[w_x - 1:5], y[w_y - 1:5]}; // ჩვენება
                white_disp <= white_prev[4] == {x[w_x - 1:5], y[w_y - 1:5]}; // ჩვენება
                if (white && x[0]) // && x[0]-ის გამო white_prev შემდეგ პიქსელზე არ გადადის
                white_prev[0] <= {x[w_x - 1:5], y[w_y - 1:5]}; // აქტიური პოზიციის ჩაწერა
            end
            else if (screen_width == 640) begin : screen_w_640
                white <= (x[w_x - 1:5] == min_index_h + (min_index_h >> 2) + (min_index_h >> 3)) &&
                         (y[w_y - 1:5] == min_index_v - (min_index_v >> 3));
                blue_disp  <= white_prev[1] == {x[w_x - 1:5], y[w_y - 1:5]};
                green_disp <= white_prev[2] == {x[w_x - 1:5], y[w_y - 1:5]};
                red_disp   <= white_prev[3] == {x[w_x - 1:5], y[w_y - 1:5]};
                white_disp <= white_prev[4] == {x[w_x - 1:5], y[w_y - 1:5]};
                if (white && x[0])
                white_prev[0] <= {x[w_x - 1:5], y[w_y - 1:5]};
            end
            else begin : screen_w_480
                white <= (x[w_x - 1:5] == min_index_h - (min_index_v >> 3)) &&
                         (y[w_y - 1:4] == min_index_v);
                blue_disp  <= white_prev[1] == {x[w_x - 1:5], y[w_y - 1:4]};
                green_disp <= white_prev[2] == {x[w_x - 1:5], y[w_y - 1:4]};
                red_disp   <= white_prev[3] == {x[w_x - 1:5], y[w_y - 1:4]};
                white_disp <= white_prev[4] == {x[w_x - 1:5], y[w_y - 1:4]};
                if (white && x[0])
                white_prev[0] <= {x[w_x - 1:5], y[w_y - 1:4]};
            end
        end
    end

    // მონაცემები Sipeed R6+1 Microphone Array Board-ისა და Dock-ის addressable LED-ებისთვის
    // მოდული common folder-შია
    led_strip_combo i_led_strip_combo
    (
        .clk         ( clk              ),
        .rst         ( rst              ),
        .data_rgb    ( data_rgb         ),
        .sk9822_clk  ( gpio[w_gpio - 1] ),
        .sk9822_data ( gpio[w_gpio - 2] )
    );

    // Sipeed R6+1 Microphone Array Board, რომელზეც 12 სამფერი LED-ია
    assign data_rgb = {
    { 3'd7, 3'd0, {2{~| av_index_v[3:0]}},               24'h000011 }, // SK9822  U4  B G R
    { 3'd7, 4'd0, ~| av_index_v[3:1] |& av_index_h[3:2], 24'h001100 }, // SK9822  U5  B G R
    { 3'd7, 4'd0, ~| av_index_v[3:2] |& av_index_h[3:1], 24'h001100 }, // SK9822  U6  B G R
    { 3'd7, 3'd0, {2{ & av_index_h[3:0]}},               24'h000011 }, // SK9822  U9  B G R
    { 3'd7, 4'd0,  & av_index_v[3:2] |& av_index_h[3:1], 24'h001100 }, // SK9822  U10 B G R
    { 3'd7, 4'd0,  & av_index_v[3:1] |& av_index_h[3:2], 24'h001100 }, // SK9822  U11 B G R
    { 3'd7, 3'd0, {2{ & av_index_v[3:0]}},               24'h000011 }, // SK9822  U12 B G R
    { 3'd7, 4'd0, ~| av_index_h[3:2] |& av_index_v[3:1], 24'h001100 }, // SK9822  U15 B G R
    { 3'd7, 4'd0, ~| av_index_h[3:1] |& av_index_v[3:2], 24'h001100 }, // SK9822  U16 B G R
    { 3'd7, 3'd0, {2{~| av_index_h[3:0]}},               24'h000011 }, // SK9822  U17 B G R
    { 3'd7, 4'd0, ~| av_index_h[3:1]|~| av_index_v[3:2], 24'h001100 }, // SK9822  U18 B G R
    { 3'd7, 4'd0, ~| av_index_h[3:2]|~| av_index_v[3:1], 24'h001100 }, // SK9822  U3  B G R
    { 3'd7, 1'd0, {4{1'b1}},                           // Primer Dock LED WS2812
            4'd0, {4{green_disp}}, 4'd0, {4{red_disp}}, 4'd0, {4{blue_disp}} } // U17 G R B
    };

endmodule
