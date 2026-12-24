`include "config.svh"
`include "prog_config.svh"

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

    //------------------------------------------------------------------------

    // assign led        = '0;
    // assign abcdefgh   = '0;
    // assign digit      = '0;
       assign red        = '0;
       assign green      = '0;
       assign blue       = '0;
       assign sound      = '0;
       assign uart_tx    = '1;

    //------------------------------------------------------------------------

    wire [ 4:0] regAddr;    // გამართვისთვის: რეგისტრის მისამართი
    wire [31:0] regData;    // გამართვისთვის: რეგისტრის მონაცემები
    wire [31:0] imAddr;     // ინსტრუქციების მეხსიერების მისამართი
    wire [31:0] imData;     // ინსტრუქციების მეხსიერების მონაცემები
    wire [31:0] wRAMData;   // RAM-ში ჩასაწერი მონაცემები
    wire [31:0] rRAMData;   // RAM-იდან წაკითხული მონაცემები
    wire [31:0] dAddr;      // RAM-ის მისამართი
    wire [31:0] ALUResult;  //
    wire        we;         // მონაცემების მეხსიერებაში ჩაწერის enable
    wire [31:0] PC;         //

    flat_riscv cpu
    (
        .clk    ( slow_clk  ),
        .reset  ( rst       ),
        .PC     ( PC        ),
        .imData ( imData    ),
        .test   ( ALUResult )
    );


    //------------------------------------------------------------------------

    assign imAddr = PC >> 2;

    instruction_rom
    # (
        .SIZE (`INSTRUCTION_ROM_DEPTH),
        .NAME (`PROGRAM_FILE_NAME)
    )
    i_rom
    (
        .a  ( imAddr ),
        .rd ( imData )
    );

    //------------------------------------------------------------------------

    assign dAddr = ALUResult;
/*
    dmem i_dmem
    (
        .clk ( clk      ),
        .we  ( we       ),
        .a   ( dAddr    ),
        .wd  ( wRAMData ),
        .rd  ( rRAMData )
    );
*/
    //------------------------------------------------------------------------

    `ifdef USE_RISCVTEST_HEX
        assign led [0]            = we;
        assign led [w_led - 1:1]  = '0;
    `else
        assign led                = '0;
    `endif

    //------------------------------------------------------------------------

    localparam w_number = w_digit * 4;

    wire [w_number - 1:0] number
        = w_number' ( key [0] ? ALUResult : imAddr );

    seven_segment_display
    # (
        .w_digit  ( w_digit  ),
        .clk_mhz  ( clk_mhz  )
    )
    display
    (
        .clk      ( clk      ),
        .rst      ( rst      ),

        .number   ( number   ),
        .dots     ( '0       ),

        .abcdefgh ( abcdefgh ),
        .digit    ( digit    )
    );

endmodule
