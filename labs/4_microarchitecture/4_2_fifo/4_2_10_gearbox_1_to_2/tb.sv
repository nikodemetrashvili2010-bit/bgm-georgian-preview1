`include "config.svh"

module tb
# (
  parameter width = 8
);

  //--------------------------------------------------------------------------
  // სიგნალები, რომლებითაც DUT-ს (Device Under Test) ვმართავთ

  logic clk;
  logic rst;

  // Upstream

  logic                   up_vld;
  wire                    up_rdy;
  logic [    width - 1:0] up_data;

  // Downstream

  wire                    down_vld;
  logic                   down_rdy;
  wire  [2 * width - 1:0] down_data;

  //--------------------------------------------------------------------------
  // DUT-ის instance-ი

  gearbox_1_to_2 # (.width (width)) dut (.*);

  //--------------------------------------------------------------------------
  // clock-ის მიწოდება

  initial
  begin
    clk = '1;
    forever #5 clk = ~ clk;
  end

  initial
  begin
    repeat (10000) @ (posedge clk);
    $display ("Timeout!");
    $finish;
  end

  //--------------------------------------------------------------------------
  // reset-ისა და მართვის სიგნალების მიწოდება

  initial
  begin
    `ifdef __ICARUS__
      $dumpvars;
    `endif

    //------------------------------------------------------------------------
    // სიგნალის დაყენება force-ით: გამართვის დასაწყისში გამოგადგებათ

    // force down_rdy = 1'b1;

    //------------------------------------------------------------------------
    // საწყისი მნიშვნელობები

    up_vld   <= 1'b0;
    down_rdy <= 1'b0;

    //------------------------------------------------------------------------
    // Reset

    repeat (3) @ (posedge clk);
    rst <= '1;
    repeat (3) @ (posedge clk);
    rst <= '0;

    //------------------------------------------------------------------------

    $display ("*** Run back-to-back");

    up_vld   <= 1'b1;
    down_rdy <= 1'b1;

    repeat (10) @ (posedge clk);

    $display ("*** Random up_vld and down_rdy");

    repeat (50)
    begin
      if (~ up_vld | up_rdy)
        up_vld <= $urandom ();

      down_rdy <= $urandom ();

      @ (posedge clk);
    end

    $display ("*** Draining the pipeline: up_vld=0, down_rdy=1");

    down_rdy <= 1'b1;

    while (up_vld & ~ up_rdy)  // up_vld 1 უნდა დარჩეს, სანამ up_rdy არ მოვა
      @ (posedge clk);

    up_vld <= 1'b0;

    repeat (10) @ (posedge clk);

    //------------------------------------------------------------------------

    $finish;
  end

  //--------------------------------------------------------------------------
  // მონაცემების მიწოდება

  always @ (posedge clk)
    if (rst)
      up_data <= "A";
    else if (up_vld & up_rdy)
      up_data <= $urandom_range ("A", "Z");

  //--------------------------------------------------------------------------
  // log-ის გამოტანა

  int unsigned cycle = 0;

  always @ (posedge clk)
  begin
    $write ("time %7d cycle %5d", $time, cycle ++);

    if ( rst      ) $write ( " rst"      ); else $write ( "    "      );

    if ( up_vld   ) $write ( " up_vld"   ); else $write ( "       "   );
    if ( up_rdy   ) $write ( " up_rdy"   ); else $write ( "       "   );

    if (up_vld & up_rdy)
      $write (" %s", up_data);
    else
      $write ("  ");

    if ( down_vld ) $write ( " down_vld" ); else $write ( "         " );
    if ( down_rdy ) $write ( " down_rdy" ); else $write ( "         " );

    if (down_vld & down_rdy)
      $write (" %s", down_data);
    else
      $write ("   ");

    $display;
  end

  //--------------------------------------------------------------------------
  // მოდელირება და შემოწმება

  // TODO:
  //
  // დაწერეთ კოდი, რომელიც ამოწმებს, რომ gearbox-ი მუშაობს.
  // ნიმუშად შეგიძლიათ ეს testbench-ი გამოიყენოთ:
  //
  // labs/4_microarchitecture/4_3_pipelines_2/4_3_2_pow_5_pipelined/tb.sv
  //
  // როგორ შეიძლება gearbox-ის შემოწმება:
  //
  //   1. შექმენით SystemVerilog-ის queue [$], რომ მონაცემებს თვალი ადევნოთ.
  //   ამ queue-ს სიგანე შეიძლება 'width' ბიტი იყოს.
  //
  //   2. ყოველთვის, როცა upstream-ზე გადაცემა ხდება (up_vld & up_rdy),
  //   up_data ჩაწერეთ queue-ში.
  //
  //   3. ყოველთვის, როცა downstream-ზე გადაცემა ხდება (down_vld & down_rdy),
  //   ჯერ შეამოწმეთ, რომ queue-ში მინიმუმ ორი ელემენტია,
  //   მერე ეს ორი ელემენტი down_data-ს შეადარეთ
  //   და ბოლოს queue-დან ამოიღეთ.
  //
  //   4. სიმულაციის ბოლოს ('final' ბლოკში)
  //   შეამოწმეთ, რომ queue ცარიელია.
  //   თუ არ არის, რაც queue-ში დარჩა, log-ში გამოიტანეთ.

  // START_SOLUTION

  logic [    width - 1:0] queue [$];
  logic [2 * width - 1:0] down_data_expected;

  // დამატებითი სიგნალები, რომ შედარება waveform-ზე ჩანდეს

  logic comparison_moment;
  logic [2 * width - 1:0] down_data_compared;

  logic was_reset = 0;

  always @ (posedge clk)
  begin
    comparison_moment = '0;

    if (rst)
    begin
      queue = {};
      was_reset = 1;
    end
    else if (was_reset)
    begin
      if (up_vld & up_rdy)
        queue.push_back (up_data);

      if (down_vld & down_rdy)
      begin
        if (queue.size () < 2)
        begin
          $display ("ERROR: unexpected downstream data %s", down_data);
        end
        else
        begin
          `ifdef __ICARUS__
            // Icarus-ის ერთ-ერთ ვერსიაში bug-ია და ასე ვუვლით გვერდს
            down_data_expected = { queue [0], queue [1] };
            queue.delete (0);
            queue.delete (0);
          `else
            down_data_expected = { queue.pop_front (), queue.pop_front () };
          `endif

          if (down_data !== down_data_expected)
            $display ("ERROR: downstream data mismatch. Expected %s, actual %s",
              down_data_expected, down_data);

          // დამატებითი მინიჭებები, რომ შედარება waveform-ზე ჩანდეს

          comparison_moment  <= '1;
          down_data_compared <= down_data;
        end
      end
    end
  end

  //----------------------------------------------------------------------

  final
  begin
    if (queue.size () != 0)
    begin
      $write ("ERROR: data is left sitting in the model queue:");

      for (int i = 0; i < queue.size (); i ++)
        $write (" %s", queue [queue.size () - i - 1]);

      $display;
    end
  end

  // END_SOLUTION

  //----------------------------------------------------------------------
  // performance-ის მთვლელები

  logic [32:0] n_cycles, up_cnt, down_cnt;

  always @ (posedge clk)
    if (rst)
    begin
      n_cycles <= '0;
      up_cnt   <= '0;
      down_cnt <= '0;
    end
    else
    begin
      n_cycles <= n_cycles + 1'd1;

      if (up_vld & up_rdy)
        up_cnt <= up_cnt + 1'd1;

      if (down_vld & down_rdy)
        down_cnt <= down_cnt + 1'd1;
    end

  //----------------------------------------------------------------------

  final
    $display ("\n\nnumber of transfers : up %0d down %0d per %0d cycles",
      up_cnt, down_cnt, n_cycles);

endmodule
