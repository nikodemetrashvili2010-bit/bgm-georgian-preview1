[სარჩევში დაბრუნება](../README.md)

# ხმის არხი
ხმის არხი არის `audio_channel.sv` file-ში.


## მაგალითის აღწერა

ხმის არხში პირველი ნაწილის ყველა გენერატორია. აქვეა ლოგიკა, რომელიც გენერატორს ირჩევს, და ლოგიკა, რომელიც ხმის აწევა-დაწევას მართავს (ამას გამრავლებით აკეთებს).

```verilog
  audio_square i_square_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_square)
  );

  audio_saw i_saw_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_saw)
  );

  audio_saw_inv i_saw_inv_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_saw_inv)
  );

  audio_triangle i_triangle_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_triangle)
  );

  audio_sine i_sine_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_sine)
  );

  audio_noise i_noise_gen(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (freq_i),
    .sample_data_o (sample_noise)
  );


  always_comb begin
    case(gen_sel_i)
      SEL_SQUARE:   sample_mux = sample_square;
      SEL_SAW:      sample_mux = sample_saw;
      SEL_SAW_INV:  sample_mux = sample_saw_inv;
      SEL_TRIANGLE: sample_mux = sample_triangle;
      SEL_SINE:     sample_mux = sample_sine;
      SEL_NOISE:    sample_mux = sample_noise;
      default:      sample_mux = sample_square;
    endcase
  end

```

ორი 8-ბიტიანი რიცხვის ნამრავლი 16-ბიტიანია. ჩვენ ზედა 8 ბიტს ვიყენებთ, ქვედა 8 ბიტს კი ვაგდებთ. ამას აკეთებს ეს ხაზი: `assign sample_final = sample_volume_applied >> 8;`



```verilog
  assign sample_volume_applied = sample_mux * volume_i;
  assign sample_final          = sample_volume_applied >> 8;
```

როცა ხმის არხი `en_i` სიგნალით გამორთულია, output-ზე ნული უნდა გავიდეს.

```verilog
  assign sample_data_o = {8{en_i}} & sample_final;
```
