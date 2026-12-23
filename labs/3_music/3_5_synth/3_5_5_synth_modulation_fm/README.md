[სარჩევში დაბრუნება](../README.md)

# სიხშირული მოდულაცია

სიხშირული მოდულაციის მაგალითი არის `mod_frequency.sv` file-ში.


![Alt text](../img/image-6.jpg)
![Alt text](../img/image-7.png)


ამ მაგალითში სინუსური სიგნალის გენერატორის სიხშირეს სამკუთხა სიგნალის გენერატორის output-ი ცვლის.

სამკუთხა სიგნალის გენერატორის input-ზე მიდის `freq_i`, 7 ბიტით მარჯვნივ shift-ის შემდეგ. ამ რიცხვში მათემატიკას ან ღრმა აზრს ნუ ეძებთ: ცდით შევარჩიეთ, რომ საინტერესო ხმა გამოსულიყო.

```verilog
  logic [15:0] modulation_freq;
  assign modulation_freq = freq_i >> 7;

  audio_triangle i_freq_mod(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (modulation_freq),
    .sample_data_o (modulation_data)
  );
```

სინუსური სიგნალის სიხშირის input-ზე სამკუთხა სიგნალი გაზრდილი ამპლიტუდით და 1000-ით ზემოთ აწეული მიდის. ეს რიცხვებიც ცდით შევარჩიეთ, რომ ლამაზი ხმა გამოსულიყო.

```verilog
  logic [15:0] carrier_freq;

  assign carrier_freq = 1000 + (modulation_data << 4);

  audio_sine i_carrier(
    .clk_i         (clk_i),
    .rst_i         (rst_i),
    .freq_i        (carrier_freq),
    .sample_data_o (sample_data)
  );


  assign sample_data_o = sample_data;
```
