/* ADC081S021-ის ადაპტერი
* https://www.ti.com/lit/ds/symlink/adc081s021.pdf
*/

module adc_adapter
# (
  // ეს ადაპტერი 1 MHz ADC clk-ისა და 27 MHz input clock-ისთვის დაიწერა. თუ ამ პარამეტრებს შეცვლით, timing-ის უცნაური დარღვევები შეიძლება გაჩნდეს. მაგალითად, ADC-ს სიხშირის გაზრდამ შეიძლება t_{quiet} (cs იმპულსის სიგანე) დაარღვიოს
  parameter CLK_FREQ_MHZ = 27,
  parameter ADC_CLK_FREQ_HZ = 1_000_000
)
(
    input        clk_i,
    input        rst_i,

    /** ADC-ს პინები */
    output logic sclk_o,
    output logic cs_o,
    input logic  sdo_i,

    output logic [7:0] data_o, // ADC-ს მონაცემები ერთად, ზედმეტი ნულების გარეშე

    /** ready-valid ინტერფეისი */
    output       logic valid_o,     // 1-ია ერთი clk_i ციკლით, როცა data_o valid-ია
    input        ready_i,     // X
    input        valid_i,     // X
    output       logic ready_o      // ყოველთვის 1
);
   localparam adc_cycles_per_sample_lp = 16;

   logic      is_sampling_l;
   // MSB აჩვენებს, როდის უნდა შევწყვიტოთ sample-ის აღება, ამიტომ ერთი დამატებითი ციკლი გვჭირდება, რომ CS ისევ 1 გახდეს. 1 MHz-ზე ერთი ციკლი საკმარისია, რომ t_quiet-ის (50 ns) მოთხოვნა შესრულდეს.
   logic [$clog2(adc_cycles_per_sample_lp):0] adc_cycl_ctr_r;
   // 3 ნული თავში + 8 ბიტი მონაცემები (big endian) + 4 ნული ბოლოში
   logic [14:0]                   data_r;
   logic                          has_signaled_valid_r;

   assign ready_o = 1'b1;

   slow_clk_gen #(.fast_clk_mhz(CLK_FREQ_MHZ), .slow_clk_hz(ADC_CLK_FREQ_HZ))
     slow_clk_inst
       (.clk(clk_i),
        .rst(rst_i),
        .slow_clk(sclk_o));

   assign is_sampling_l = !adc_cycl_ctr_r[$clog2(adc_cycles_per_sample_lp)];
   assign cs_o = adc_cycl_ctr_r[$clog2(adc_cycles_per_sample_lp)];
   assign data_o = data_r[11:4];

   // ADC მონაცემებს negedge-ზე გასცემს, ჩვენ კი posedge-ზე ვკითხულობთ
   always_ff @(negedge sclk_o or posedge rst_i) begin
      if (rst_i) begin
         adc_cycl_ctr_r <= {1'b1, {$clog2(adc_cycles_per_sample_lp){'0}}};
      end else begin
            if (adc_cycl_ctr_r[$clog2(adc_cycles_per_sample_lp)]) begin
                adc_cycl_ctr_r <= '0;
            end else begin
                adc_cycl_ctr_r <= adc_cycl_ctr_r + 1;
            end
      end
   end

   always_ff @(posedge sclk_o or posedge rst_i) begin
      if (rst_i) begin
            data_r <= '0;
      end
      else begin
            data_r <= data_r;
            if (is_sampling_l) begin
                data_r[0] <= sdo_i;
                data_r[14:1] <= data_r[13:0];
             end
      end
   end

   // valid_o მხოლოდ ერთი clk_i ციკლით ხდება 1, როცა მთელი sample-ი წაკითხულია
   always_ff @(posedge clk_i or posedge rst_i) begin
      if (rst_i) begin
         valid_o <= '0;
         has_signaled_valid_r <= '0;
      end else begin
         if (adc_cycl_ctr_r[$clog2(adc_cycles_per_sample_lp)] && !has_signaled_valid_r) begin
            valid_o <= 1'b1;
            has_signaled_valid_r <= 1'b1;
         end else begin
            valid_o <= '0;
            has_signaled_valid_r <= has_signaled_valid_r;
            if (!adc_cycl_ctr_r[$clog2(adc_cycles_per_sample_lp)]) begin
               has_signaled_valid_r <= 1'b0;
            end
         end
      end
   end


endmodule
