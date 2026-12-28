`include "config.svh"
`include "cpu/yrv_mcu.vh"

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
    // გამოუყენებელი პინები

    // assign led        = '0;
       assign abcdefgh   = '0;
       assign digit      = '0;
       assign red        = '0;
       assign green      = '0;
       assign blue       = '0;
       assign sound      = '0;
       assign uart_tx    = '1;

    //------------------------------------------------------------------------
    // ღილაკებისა და გადამრთველების განაწილება დაფის მიხედვით

    wire slow_clk_mode;
    wire slow_addr_data_sel;
    wire external_interrupt_raw;
    wire local_interrupt_0_raw;
    wire local_interrupt_1_raw;

    generate

        if (w_key >= 7)
        begin : keys_at_least_7

            assign slow_clk_mode          = key [w_key - 1];
            assign slow_addr_data_sel     = key [w_key - 2];
            assign external_interrupt_raw = key [w_key - 3];
            assign local_interrupt_0_raw  = key [w_key - 4];
            assign local_interrupt_1_raw  = key [w_key - 5];

            // TODO localparam w_user_key, w_user_sw
            // wire user_key, user_sw
        end
        else if (w_sw >= 7)
        begin : switches_at_least_7
            // Terasic DE10-Lite-ისთვის (2 ღილაკი, 10 გადამრთველი)

            assign slow_clk_mode          = sw  [w_sw  - 1];
            assign slow_addr_data_sel     = sw  [w_sw  - 2];
            assign external_interrupt_raw = sw  [w_sw  - 3];
            assign local_interrupt_0_raw  = sw  [w_sw  - 4];
            assign local_interrupt_1_raw  = sw  [w_sw  - 5];
        end
        else if (w_key >= 4)
        begin : keys_at_least_4
            // Omdazz Altera Cyclone IV დაფისთვის
            // (4 ღილაკი 4 გადამრთველთან არის გაერთიანებული)

            assign slow_clk_mode          = key [w_key - 1];
            assign slow_addr_data_sel     = 1'b0;
            assign external_interrupt_raw = key [w_key - 2];
            assign local_interrupt_0_raw  = 1'b0;
            assign local_interrupt_1_raw  = 1'b0;
        end
        else
        begin : few_keys_and_sw_available

            assign slow_clk_mode          = 1'b0;
            assign slow_addr_data_sel     = 1'b0;
            assign external_interrupt_raw = 1'b0;
            assign local_interrupt_0_raw  = 1'b0;
            assign local_interrupt_1_raw  = 1'b0;
        end

    endgenerate

    //------------------------------------------------------------------------
    // MCU-ს clock-ი

    wire muxed_clk_raw = slow_clk_mode ? slow_clk : clk;
    wire muxed_clk;

    `ifdef SIMULATION
        assign muxed_clk = muxed_clk_raw;
    `else
         // TODO: Gowin-ის და Lattice/Yosys-ის სწორი მხარდაჭერა
         // TODO: იქნებ clock mux macro გამოვიყენოთ

         `ifdef ALTERA_RESERVED_QIS
             global i_global (.in (muxed_clk_raw), .out (muxed_clk));
         `elsif XILINX_VIVADO
             BUFG   i_bufg   (.I  (muxed_clk_raw), .O   (muxed_clk));
         `else
             assign muxed_clk = muxed_clk_raw;
         `endif
    `endif

    //------------------------------------------------------------------------
    // MCU-ს input-ები

    wire        ei_req;            // გარე interrupt-ის მოთხოვნა
    wire        nmi_req;           // non-maskable interrupt
    wire [15:0] li_req;

    wire        resetb   = ~ rst;  // მთავარი reset

    //------------------------------------------------------------------------
    // MCU-ს output-ები

    wire         debug_mode;  // debug რეჟიმშია
    wire         wfi_state;   // interrupt-ს ელოდება

    import yrv_mcu_passthrough_pkg::*;
    yrv_mcu_passthrough__out_t hwif_out;

    // დამატებითი UART receive პინი

    `ifdef BOOT_FROM_AUX_UART
        wire     aux_uart_rx = uart_rx;
    `endif

    // მეხსიერების bus-ი, გარეთ გამოყვანილი გამართვისთვის

    wire         mem_ready;   // მეხსიერება მზადაა
    wire  [31:0] mem_rdata;   // მეხსიერებიდან წაკითხული მონაცემები
    wire         mem_lock;    // მეხსიერების lock-ი (rmw)
    wire         mem_write;   // მეხსიერების write enable
    wire  [ 1:0] mem_trans;   // მეხსიერებასთან გადაცემის ტიპი
    wire  [ 3:0] mem_ble;     // მეხსიერების byte lane-ების enable
    wire  [31:0] mem_addr;    // მეხსიერების მისამართი
    wire  [31:0] mem_wdata;   // მეხსიერებაში ჩასაწერი მონაცემები

    wire  [31:0] extra_debug_data;

    //------------------------------------------------------------------------
    // MCU-ს instance-ი

    yrv_mcu
    # (.clk_frequency (clk_mhz * 1000 * 1000))
    i_yrv_mcu
    (.clk (muxed_clk), .*);

    //------------------------------------------------------------------------
    // პინების მინიჭება
    //------------------------------------------------------------------------
    // LED

    logic local_interrupt_2_toggle;
    assign led = w_led'(hwif_out.YRV_MCU_LED_CTRL.CTRL.value);

    //------------------------------------------------------------------------
    // External interrupt-ი და Local interrupt-ები 0 და 1
    //
    // ნახეთ
    //
    // Monte Dalrymple, Inside an Open-Source Processor
    //
    // 3.2.8 Machine Interrupt-Enable (mie)
    // Machine Local Interrupt-Enable ბიტები (MLIE, ბიტები 31-16)
    // თითოეულ Local interrupt-ს ცალკე რთავს.
    // Local interrupt-ები სპეციალურად ამ დიზაინისთვის დაემატა.
    //
    // 3.2.9 Machine Interrupt-Pending (mip)
    // Machine Local Interrupt-Pending ბიტები (MLIP, ბიტები 31-16)
    // თითოეული Local interrupt-ის მდგომარეობას აჩვენებს.
    //
    // 3.2.16 Machine Exception Cause (mcause)
    // Local interrupt-ს ვცნობთ mcause[31] interrupt ბიტით
    // და mcause[30:0]-ით, რომელიც 16-დან (Local Interrupt 0)
    // 31-მდეა (Local Interrupt 15).
    //
    // Listing 5.6: Local Interrupt Exception Code Definitions.
    // Table 6.2: Interrupt-related Signals

    wire [2:0] intr_debounced;

      sync_and_debounce # (.w (3))
    i_sync_and_debounce
    (
        .clk,
        .reset (rst),

        .sw_in
        ({
            external_interrupt_raw,
            local_interrupt_0_raw,
            local_interrupt_1_raw
        }),

        .sw_out (intr_debounced)
    );

    //------------------------------------------------------------------------

    wire external_interrupt;
    wire local_interrupt_0;
    wire local_interrupt_1;

      pulse_on_0_to_1 # (3)
    i_pulse_on_0_to_1
    (
        .clk,
        .rst,
        .level (intr_debounced),

        .pulse
        ({
            external_interrupt,
            local_interrupt_0,
            local_interrupt_1
        })
    );

    //------------------------------------------------------------------------
    // Local interrupt 2

    wire local_interrupt_2;

    strobe_gen
    # (.clk_mhz (clk_mhz), .strobe_hz (100))
    local_timer_interrupt_gen
    (
        .clk,
        .rst,
        .strobe (local_interrupt_2)
    );

      pulse_to_level
    i_pulse_to_level
    (
        .clk,
        .rst,
        .pulse (local_interrupt_2),
        .level (local_interrupt_2_toggle)
    );

    //------------------------------------------------------------------------

    wire external_interrupt_extended;
    wire local_interrupt_0_extended;
    wire local_interrupt_1_extended;
    wire local_interrupt_2_extended;

      pulse_extender
    # (.width (4), .depth (6))
    i_pulse_extender
    (
        .clk,
        .rst,

        .pulse
        ({
            external_interrupt,
            local_interrupt_0,
            local_interrupt_1,
            local_interrupt_2
        }),

        .extended
        ({
            external_interrupt_extended,
            local_interrupt_0_extended,
            local_interrupt_1_extended,
            local_interrupt_2_extended
        })
    );

    //------------------------------------------------------------------------

    assign nmi_req = 1'b0;
    assign ei_req  = external_interrupt_extended;

    assign li_req  =
    {
        13'b0,
        local_interrupt_2_extended,
        local_interrupt_1_extended,
        local_interrupt_0_extended
    };

endmodule
