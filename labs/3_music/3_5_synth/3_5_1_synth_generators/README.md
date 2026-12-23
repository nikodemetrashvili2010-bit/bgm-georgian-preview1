[სარჩევში დაბრუნება](../README.md)

# ხმის გენერატორები

ამ მაგალითში ხმის რამდენიმე გენერატორია და მათ შორის დაფის გადამრთველებით გადართავთ. ისმის 440 Hz (პირველი ოქტავის ნოტა ლა).

# მართკუთხა სიგნალის გენერატორი

![Alt text](../img/image-1.png)

მართკუთხა სიგნალის გენერატორი არის `audio_square.sv` file-ში

## მაგალითის აღწერა

მართკუთხა სიგნალის გენერატორი ორი ნაწილისგან შედგება:
- სიხშირის მთვლელი
- მართკუთხა სიგნალის მთვლელი

### სიხშირის მთვლელი

სიხშირის მთვლელს ამ მეცადინეობის ყველა მოდული იყენებს, ამიტომ აქ ერთხელ ავხსნით და მერე აღარ გავიმეორებთ.

```verilog
  // სიხშირის მთვლელი
  localparam FREQ_CNT_WIDTH = 19;

  logic [FREQ_CNT_WIDTH-1:0] freq_counter_ff;
  logic [FREQ_CNT_WIDTH-1:0] freq_counter_next;

  assign freq_counter_next = freq_counter_ff + freq_i;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      freq_counter_ff <= '0;
    else
      freq_counter_ff <= freq_counter_next;
  end

  logic freq_msb_dly_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      freq_msb_dly_ff <= '0;
    else
      freq_msb_dly_ff <= freq_counter_ff[FREQ_CNT_WIDTH-1];
  end

  logic freq_ofl;
  assign freq_ofl = ~freq_counter_ff[FREQ_CNT_WIDTH-1] & freq_msb_dly_ff;
```

ეს მთვლელი ასე მუშაობს:
- ყოველ clock ციკლზე `freq_counter_ff` რეგისტრს `freq_i` input-ის მნიშვნელობას ვუმატებთ
- რაღაც მომენტში მთვლელი გადაივსება და ამ მომენტს ვიჭერთ (სიგნალი `freq_ofl`)
- `freq_ofl`-ს მერე enable-ად იყენებს მთელი ლოგიკა, რომელიც ხმის სიგნალს ქმნის
- რაც უფრო დიდია `freq_i`, მით უფრო სწრაფად იზრდება `freq_counter_ff` და მით უფრო სწრაფად გადაივსება. რაც უფრო სწრაფად გადაივსება რეგისტრი, მით უფრო ხშირად იცვლება ხმის სიგნალი
- შედეგი: `freq_i`-ით ხმის სიხშირეს ვმართავთ

### მართკუთხა სიგნალის მთვლელი

```verilog
  // მართკუთხა სიგნალის შექმნა
  logic [7:0] square_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      square_ff <= '0;
    else if (freq_ofl)
      square_ff <= square_ff + 1;
  end

  // ნამდვილ output-ად მართკუთხა სიგნალის მთვლელის MSB გამოიყენება
  assign sample_data_o = {8{square_ff[7]}};
```

მართკუთხა სიგნალის მთვლელი ჩვეულებრივი 8-ბიტიანი მთვლელია, output-ად კი მხოლოდ მისი MSB გამოიყენება. ცოტა უცნაურად ჩანს, მაგრამ ასე იმიტომ გავაკეთეთ, რომ `freq_i`-ს და ხმის ნამდვილი სიხშირის შეფარდება ყველა გენერატორში ერთნაირი იყოს.
თუ F სიხშირის ხმა გჭირდებათ, `freq_i` ამ ფორმულით გამოითვლება:

```
freq_i=round((2^27*F)/(f_mhz * 1000000))-1
```

# ხერხისებრი სიგნალის გენერატორი
![Alt text](../img/image-2.png)

ხერხისებრი სიგნალის გენერატორი არის `audio_saw.sv` file-ში

## მაგალითის აღწერა

ხერხისებრი სიგნალის გენერატორი მართკუთხა სიგნალის გენერატორისგან მხოლოდ ერთი რამით განსხვავდება: ხმის output-ზე მთვლელის ყველა ბიტი გადის და არა მარტო MSB.
```verilog
  // ხერხისებრი სიგნალის შექმნა
  logic [7:0] saw_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      saw_ff <= '0;
    else if (freq_ofl)
      saw_ff <= saw_ff + 1;
  end

  assign sample_data_o = saw_ff;
```


# შებრუნებული ხერხისებრი სიგნალის გენერატორი
![Alt text](../img/image-3.png)

შებრუნებული ხერხისებრი სიგნალის გენერატორი არის `audio_saw_inv.sv` file-ში

## მაგალითის აღწერა

ის ჩვეულებრივი ხერხისებრი სიგნალის გენერატორისგან მხოლოდ იმით განსხვავდება, რომ `saw_inv_ff` რეგისტრი უკუღმა ითვლის.

```verilog
  // ხერხისებრი სიგნალის შექმნა
  logic [7:0] saw_inv_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      saw_inv_ff <= '1;
    else if (freq_ofl)
      saw_inv_ff <= saw_inv_ff - 1;
  end

  assign sample_data_o = saw_inv_ff;
```



# სამკუთხა სიგნალის გენერატორი

![Alt text](../img/image-4.png)


სამკუთხა სიგნალის გენერატორი არის `audio_triangle.sv` file-ში

## მაგალითის აღწერა

ამ გენერატორში ჩვეულებრივი და შებრუნებული ხერხისებრი სიგნალების ლოგიკაა, მათ შორის კი `saw_select_ff` რეგისტრი გადართავს.

```verilog
  logic [7:0] saw_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      saw_ff <= '0;
    else if (freq_ofl)
      saw_ff <= saw_ff + 1;
  end
```


```verilog
  logic [7:0] saw_inv_ff;

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      saw_inv_ff <= '1;
    else if (freq_ofl)
      saw_inv_ff <= saw_inv_ff - 1;
  end
```

```verilog
  logic saw_select_ff;
  logic saw_select_en;

  assign saw_select_en = freq_ofl & (saw_ff == 8'hff);


  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      saw_select_ff <= '0;
    else if (saw_select_en)
      saw_select_ff <= ~saw_select_ff;
  end


  assign sample_data_o = saw_select_ff ? saw_inv_ff
                                       : saw_ff;
```

ანუ სამკუთხა სიგნალი ორი ნაწილისგან გამოდის: ჯერ ჩვეულებრივი ხერხისებრი სიგნალი ადის ზემოთ, მერე შებრუნებული ჩამოდის ქვემოთ.
ასეთი სამკუთხა სიგნალის სიგრძე 512 sample-ია. სიხშირე სხვა გენერატორებს რომ დაემთხვეს, `freq_i` ორზე უნდა გავამრავლოთ, ამას მარცხნივ shift-ით ვაკეთებთ.

```verilog
  assign freq_counter_next = freq_counter_ff + (freq_i << 1); // სამკუთხა სიგნალს 512 sample სჭირდება, ამიტომ სიხშირეს 2-ზე ვამრავლებთ
```

# სინუსური სიგნალის გენერატორი


სინუსური სიგნალის გენერატორი არის `audio_sine.sv` file-ში


## მაგალითის აღწერა

ეს გენერატორი სინუსის ცხრილს იყენებს და აქ ერთი ხრიკია. სინუსი სიმეტრიულია, ამიტომ ცხრილის ნახევრის შენახვაც საკმარისია: ინდექსს ჯერ ვზრდით, მერე ვამცირებთ.

სინუსის ცხრილი ინახება მოდულში `sine_table.sv`.

სურათზე ჩანს, როგორ გამოიყურება ეს ცხრილი გრაფიკზე.

![Alt text](../img/image.png)

ინდექსი, რომელიც ჯერ იზრდება და მერე მცირდება, უკვე გვაქვს: ეს სამკუთხა სიგნალია. ამიტომ სამკუთხა სიგნალის გენერატორის ლოგიკას ვიყენებთ და მისი output-ი სინუსის ცხრილის ინდექსია.

```verilog
  logic [7:0] triangle;
  assign triangle = saw_select_ff ? saw_inv_ff
                                  : saw_ff;

  assign sample_data_o = sine_table[triangle];
```



# ფსევდოშემთხვევითი ხმაურის გენერატორი

ფსევდოშემთხვევითი ხმაურის გენერატორი არის `audio_noise.sv` file-ში


## მაგალითის აღწერა

ფსევდოშემთხვევითი ხმაურის გენერატორი LFSR-ია (Linear Feedback Shift Register).

`noise_shiftreg_ff` რეგისტრი ყოველ ნაბიჯზე ერთი ბიტით მარცხნივ იწევს, მარჯვნიდან კი ამავე რეგისტრის 22-ე და მე-17 ბიტების XOR შედის: `(noise_shiftreg_ff[22] ^ noise_shiftreg_ff[17])`.

```verilog
  logic [22:0] noise_shiftreg_ff;
  logic [22:0] noise_shiftreg_next;
  logic [7:0] noise_output;

  localparam NOISE_SHREG_INIT = 22'h7FFFF8;

  // shift register-ი მარცხნივ
  // LSB არის (bit22 ^ bit17)
  assign noise_shiftreg_next = {noise_shiftreg_ff[21:0],
                               (noise_shiftreg_ff[22] ^ noise_shiftreg_ff[17])};

  always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
      noise_shiftreg_ff <= NOISE_SHREG_INIT;
    else if (freq_ofl)
      noise_shiftreg_ff <= noise_shiftreg_next;
  end
```

output-ზე ბიტები ცოტა არეული რიგით გადის:
```verilog
  // 8-ბიტიანი output-ისთვის shift register-ის კონკრეტულ ბიტებს ვირჩევთ
  assign noise_output = {noise_shiftreg_ff[22],
                         noise_shiftreg_ff[20],
                         noise_shiftreg_ff[16],
                         noise_shiftreg_ff[13],
                         noise_shiftreg_ff[11],
                         noise_shiftreg_ff[7],
                         noise_shiftreg_ff[4],
                         noise_shiftreg_ff[2]};
```

shift-ი, XOR და output-ზე არეული ბიტები ერთად ისეთ სიგნალს იძლევა, რომელიც შემთხვევითს ძალიან ჰგავს. ჩვენს ყურს ეს ხმაურად ესმის.

პროგრამისტებისთვის იგივე ალგორითმი C-ზე ასე გამოიყურება:

```c
/* ბიტის შემოწმება. აბრუნებს 1-ს, თუ ბიტი 1-ია. */
long bit(long val, byte bitnr) {
  return (val & (1<<bitnr))? 1:0;
}


/* ხმაურის სიგნალის output-ის შექმნა */
void Noisewaveform {
  long bit22; /* დროებით ინახავს 22-ე ბიტს */
  long bit17; /* დროებით ინახავს მე-17 ბიტს */

  long reg= 0x7ffff8; /* შიდა რეგისტრის საწყისი მნიშვნელობა */

  /* უსასრულო ციკლი */
  for (;;;) {

    /* ვირჩევთ ბიტებს output-ის მნიშვნელობისთვის */
    output = (bit(reg,22) << 7) |
         (bit(reg,20) << 6) |
         (bit(reg,16) << 5) |
         (bit(reg,13) << 4) |
         (bit(reg,11) << 3) |
         (bit(reg, 7) << 2) |
         (bit(reg, 4) << 1) |
         (bit(reg, 2) << 0);

    /* ვინახავთ ბიტებს, რომლებითაც ნულოვანი ბიტი გამოითვლება */
    bit22= bit(reg,22);
    bit17= bit(reg,17);

    /* shift 1 ბიტით მარცხნივ */
    reg= reg << 1;

    /* ნულოვანი ბიტის ჩაწერა */
    reg= reg | (bit22 ^ bit17);
  };
};
```

> საინტერესო ფაქტი: ეს გენერატორი SID ჩიპის ხმაურის გენერატორის ზუსტი ასლია. მისი აგებულება reverse engineering-ით დაადგინეს (http://www.sidmusic.org/sid/sidtech5.html).

კიდევ ერთი რამ: `freq_i`-ს თუ შეცვლით, ხმაურიც სხვანაირად გაისმება, რადგან მისი სპექტრი იცვლება.
