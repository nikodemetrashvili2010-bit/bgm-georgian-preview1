`include "config.svh"


`include "uart_sw.vh"

`define BOOT_FROM_AUX_UART
`define NO_READMEMH_FOR_8_BIT_WIDE_MEM
`define USE_MEM_BANKS_FOR_BYTE_LINES
`define INSTANTIATE_TM1638_BOARD_CONTROLLER_MODULE
//`define MEM_BASE 16'h8000                                   /* msword of psram mem address */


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
    input                        hsync,
    input                        vsync,
    input                        display_on,

    output logic [w_red   - 1:0] red,
    output logic [w_green - 1:0] green,
    output logic [w_blue  - 1:0] blue,

    // მიკროფონი, ხმის output-ი და UART

    input        [         23:0] mic,
    output       [         15:0] sound,

    input                        uart_rx,
    output                       uart_tx,
    input                        clk_TMDS,
    inout        [w_gpio  - 1:0] gpio,

    output sd_cs,
    output sd_mosi,
    input  sd_miso,
    output sd_sclk

);


    // მეხსიერების bus-ი, გარეთ გამოყვანილი გამართვისთვის

    wire        mem_ready;     // მეხსიერება მზადაა
    wire [31:0] mem_rdata;     // მეხსიერებიდან წაკითხული მონაცემები
    wire        mem_lock;        // მეხსიერების lock-ი (rmw)
    wire        mem_write;     // მეხსიერების write enable
    wire [ 1:0] mem_trans;     // მეხსიერებასთან გადაცემის ტიპი
    wire [ 3:0] mem_ble;         // მეხსიერების byte lane-ების enable
    wire [31:0] mem_addr;        // მეხსიერების მისამართი
    wire [31:0] mem_wdata;     // მეხსიერებაში ჩასაწერი მონაცემები

    wire [31:0] extra_debug_data;


    //------------------------------------------------------------------------

    // assign led        = '0;
    // assign abcdefgh   = '0;
    // assign digit      = '0;

    assign sound      = '0;
    assign uart_tx    = '1;

    //--------------------------------------------------------------------------
    // reset-ის ინვერსია
    wire reset_n = ~rst;

    //------------------------------------------------------------------------

    //--------------------------------------------------------------------------
    // ნელი clock-ის ღილაკი / გადამრთველი

    wire slow_clk_mode = key[0];
    assign led[0] = muxed_clk;


    //--------------------------------------------------------------------------
    // MCU-ს clock-ი

    logic [22:0] clk_cnt;

    always @ (posedge clk or negedge reset_n)
        if (~ reset_n)
            clk_cnt <= '0;
        else
            clk_cnt <= clk_cnt + 1'd1;

    wire muxed_clk_raw
        = slow_clk_mode ? clk_cnt [22] : clk;

    wire muxed_clk;

    `ifdef SIMULATION
        assign muxed_clk = muxed_clk_raw;
    `else
         `ifdef INTEL_VERSION
             global i_global (.in (muxed_clk_raw), .out (muxed_clk));
        `else
             BUFG i_global (.I (muxed_clk_raw), .O (muxed_clk));
         `endif
    `endif

    //--------------------------------------------------------------------------
    // MCU-ს input-ები

    wire                 ei_req = 1'b0;                             // გარე interrupt-ის მოთხოვნა
    wire                 nmi_req  = 1'b0  ;         // non-maskable interrupt
    wire                 resetb        = reset_n;    // მთავარი reset
    wire                 ser_rxd;         // მისაღები მონაცემების input-ი
    wire    [15:0] port4_in    = '0;
    wire    [15:0] port5_in    = '0;

    //--------------------------------------------------------------------------
    // MCU-ს output-ები

    wire                 debug_mode;    // debug რეჟიმშია
    wire                 ser_clk;         // serial clk output-ი (cks რეჟიმი)
    wire                 ser_txd;         // გასაგზავნი მონაცემების output-ი
    wire                 wfi_state;     // interrupt-ს ელოდება
    wire    [15:0] port0_reg;     // პორტი 0
    wire    [15:0] port1_reg;     // პორტი 1
    wire    [15:0] port2_reg;     // პორტი 2
    wire    [15:0] port3_reg;     // პორტი 3
    wire    [5:0] sd_status;
    wire    sd_ready;
    // დამატებითი UART receive პინი
    wire uart_led;
wire  [9:0] byte_cnt_res;


    uart_sw i_uart_sw
    (
        .clk(clk), 
        .rst(rst), 
        .btn(key[7]),  
        .rx(uart_rx), 
        .prog_rx(aux_uart_rx), 
        .usert_rx(ser_rxd), 
        .led(uart_led)
    );
  
    assign led[7] = uart_led;
    assign led[1] = sd_status[0];
    assign led[2] = sd_status[1];
    assign led[3] = sd_status[2];
    assign led[4] = sd_status[3];
    assign led[5] = sd_status[4];
    assign led[6] = sd_ready;
    
    yrv_mcu
    # (.clk_frequency (clk_mhz * 1000 * 1000))
    i_yrv_mcu
    (.clk (muxed_clk), .*);

    //--------------------------------------------------------------------------
    // პინების მინიჭება

    // თავდაპირველ დაფას port3_reg [13:8], debug_mode და wfi_state ჰქონდა
    // assign led = port3_reg [11:8];

    //--------------------------------------------------------------------------

    wire [7:0] abcdefgh_from_mcu =
    {
        port0_reg[6],
        port0_reg[5],
        port0_reg[4],
        port0_reg[3],
        port0_reg[2],
        port0_reg[1],
        port0_reg[0],
        port0_reg[7]
    };

    wire [7:0] digit_from_mcu =
    {
        port1_reg [7],
        port1_reg [6],
        port1_reg [5],
        port1_reg [4],    
        port1_reg [3],
        port1_reg [2],
        port1_reg [1],
        port1_reg [0]
    };

    //--------------------------------------------------------------------------

    wire [7:0] abcdefgh_from_show_mode;
    wire [7:0] digit_from_show_mode;

    logic [15:0] display_number;
  wire [22:0] current_addr_sector_res;
  wire byte_available_res;



    always_comb
        casez (key)
        default : display_number = mem_addr[31:0];
        4'b0001? : display_number = mem_rdata [31: 0];
        4'b0010? : display_number = mem_wdata [31: 0];
        endcase


    seven_segment_display # (w_digit) i_7segment
    (
        .clk      ( clk                       ),
        .rst      ( rst                       ),
        .number   ( display_number            ),
        .dots     ( w_digit' (0)              ),
        .abcdefgh ( abcdefgh_from_show_mode   ),
        .digit    ( digit_from_show_mode      )
    );


    //--------------------------------------------------------------------------

    always_comb
        if (slow_clk_mode)
        begin
            abcdefgh = abcdefgh_from_show_mode;
            digit    = digit_from_show_mode;
        end
        else
        begin
            abcdefgh = abcdefgh_from_mcu;
            digit    = digit_from_mcu;
        end



    //--------------------------------------------------------------------------

    // `ifdef OLD_INTERRUPT_CODE

    //--------------------------------------------------------------------------
    // 125 Hz interrupt-ი
    // 50,000,000 Hz / 125 Hz = 400,000 ციკლი ???

    logic [32:0] hz125_reg;
    logic                hz125_lat;

    // assign   nmi_req        = hz125_lat || key[7];
    wire     hz125_lim = hz125_reg == 32'd299999;

    always_ff @ (posedge clk or negedge resetb)
        if (~ resetb)
        begin
            hz125_reg <= 32'd0;
            hz125_lat <= 1'b0;
        end
        else
        begin
            hz125_reg <= hz125_lim ? 32'd0 : hz125_reg + 1'b1;
            if(port3_reg[0])
                hz125_lat <=  hz125_lim;
            else
                hz125_lat <= 1'b0;
        end

    
    wire [7:0] char_row;
 
endmodule
