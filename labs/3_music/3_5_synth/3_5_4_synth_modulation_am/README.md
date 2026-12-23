[სარჩევში დაბრუნება](../README.md)

# ამპლიტუდური მოდულაცია

ამპლიტუდური მოდულაციის მაგალითი არის `mod_amplitude.sv` file-ში.

## მაგალითის აღწერა

ამ მაგალითში სინუსური სიგნალის გენერატორის ხმის აწევა-დაწევას სამკუთხა სიგნალის გენერატორის output-ი მართავს.

![Alt text](../img/image-5.jpg)

სამკუთხა სიგნალის გენერატორის input-ზე მიდის `freq_i`, 7 ბიტით მარჯვნივ shift-ის შემდეგ. ამ რიცხვში მათემატიკას ან ღრმა აზრს ნუ ეძებთ: ცდით შევარჩიეთ, რომ საინტერესო ხმა გამოსულიყო.

```verilog
  logic [15:0] ampl_mod_freq;
  assign ampl_mod_freq = freq_i >> 7;

  audio_triangle i_ampl_mod(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (ampl_mod_freq),
    .sample_data_o (amplitude)
  );
```

თვითონ ამპლიტუდური მოდულაცია გამრავლებაა: სინუსური სიგნალის output-ს სამკუთხა სიგნალის output-ზე ვამრავლებთ და ნამრავლის ზედა 8 ბიტს ვიყენებთ.

```verilog
  logic [15:0] ampl_modulated_sample;

  assign ampl_modulated_sample = (amplitude * sample_data);

  assign sample_data_o = ampl_modulated_sample >> 8;
```
