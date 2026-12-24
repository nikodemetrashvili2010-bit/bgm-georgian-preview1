# Terasic DE25-Nano

საფუძვლად აღებულია `de23_lite`, ჩიპი კი Agilex 5 `A5EB013BB23BE4SCS`-ია.
გამოიყენეთ **Quartus Prime Pro**, რომელშიც ზუსტად ეს ჩიპია დაყენებული. შემოწმებულია
**26.1.1 Pro**-ზე, ყველაზე ძველი ვერსია, რომელიც გამოდგება, დადგენილი არ არის.
USB-Blaster III დაფაშია ჩაშენებული. მისი USB-C პორტი შეაერთეთ კაბელით, რომელიც
მონაცემებსაც გადასცემს, ჩართეთ დაფა და დააყენეთ driver-ი, რომელიც Quartus Pro-ს მოჰყვება.
დაპროგრამებამდე ნახეთ, რა არის JTAG ჯაჭვში. შემოწმებულ დაფაზე ინდექსი 1 იყო.

## შეერთებები

| რა | როგორ არის შეერთებული ლაბორატორიასთან |
| --- | --- |
| clock | `CLOCK1_50`, 50 MHz |
| reset | `SW[3]`, აქტიურია 1-ზე; ირთვება ასინქრონულად, ითიშება სინქრონულად, ორი clock ციკლით |
| ღილაკები | `key[1:0] = ~KEY[1:0]`; დაჭერილი ნიშნავს 1-ს |
| გადამრთველები | `sw[2:0] = SW[2:0]`; დაფის ცენტრისკენ ნიშნავს 1-ს |
| LED-ები | `LEDR[7:0] = ~led[7:0]`; ლოგიკური 1 შესაბამის LED-ს ანთებს |
| საერთო GPIO | `gpio[35:0]` უერთდება `GPIO_1[35:0]`-ს |
| დამატებითი მოდულების GPIO | `GPIO_0`, ლაბორატორიის საერთო GPIO-სგან ცალკე |
| HDMI | ADV7513, RGB888, 640 x 480, პიქსელის clock-ი 25 MHz |
| შვიდსეგმენტიანი ეკრანი | დაფაზე არ არის; თუ TM1638-ს შეაერთებთ, რვა ციფრი გექნებათ |

mux-ის ლაბორატორიაში SW2 არის select, SW1/SW0 კი მონაცემები. SW3 reset-ისთვის არის დაკავებული.
HDMI-ს `INSTANTIATE_GRAPHICS_INTERFACE_MODULE` რთავს, HDMI-ს ხმა გამორთულია.
თუ დამატებითი მოდულები არ არის, მიკროფონის sample-ები ნულია, UART RX კი idle-შია (1).
HPS, SDRAM, LPDDR4, ADC და MIPI აქ არ გამოიყენება.

## დამატებითი მოდულები

ჩართეთ მხოლოდ ის მოდულები, რომლებიც მართლა შეაერთეთ. ამისთვის ეს define-ები
ლაბორატორიის `lab_specific_board_config.svh`-ში ჩაწერეთ. კურსის საერთო
flag-ები DE25-Nano-ს გარე მოდულებს თვითონ არ რთავს.

| Define | სიგნალები `GPIO_0`-ზე | header-ის პინები |
| --- | --- | --- |
| `DE25_NANO_USE_TM1638` | STB `[27]`, CLK `[29]`, DIO `[31]` | 32, 34, 36 |
| `DE25_NANO_USE_INMP441` | L/R `[0]`, WS `[2]`, SCK `[4]`, SD `[5]` | 1, 3, 5, 6 |
| `DE25_NANO_USE_I2S_AUDIO` | MCLK `[17]`, BCLK `[15]`, LRCLK `[11]`, DATA `[13]` | 20, 18, 14, 16 |
| `DE25_NANO_USE_UART` | FPGA RX `[6]`, FPGA TX `[7]` | 7, 8 |

გამოიყენეთ 3.3 V ლოგიკა და საერთო GND. GPIO_0 header-ის პინი 29 იძლევა 3.3 V-ს,
პინები 12 და 30 კი GND-ია. header-ის მიმართულება Terasic-ის სქემაზე ნახეთ.
TM1638 რვა ღილაკს ამატებს, დაფის ღილაკებთან ისინი OR-ით ერთიანდება, LED-ებს კი
იმეორებს. თუ TM1638 ჩართულია, mux-ის ლაბორატორია გადამრთველების ნაცვლად ღილაკებს იყენებს.
GPIO_0[31]-ს სუსტი pull-up აქვს, გამოუყენებელი GPIO output-ები კი გამორთულია.

## შენიშვნები იმპლემენტაციაზე

Reset Release IP Terasic-ის HDMI მაგალითიდან არის აღებული, ჩიპის სახელი კი
`A5EB013BB23BE4SCS`-ით შევცვალეთ. პროექტის შექმნისას `.ip` file-ები
run folder-ში კოპირდება, ამიტომ შექმნილი RTL დაფის file-ებს არ ცვლის.

პინები ემთხვევა Rev A/B v1.0.0-ის `Golden_top/golden_top.qsf` file-ებს.
**HDMI_TX_CLK 1.1 V-ს იყენებს**, ასე წერია მწარმოებლის ორივე QSF-ში. manual-ის
ცხრილში 3.3 V წერია, ეს კი მათ არ ემთხვევა. გადამრთველები და LED-ებიც 1.1 V-ს იყენებს.
HDMI-ს I2C მოდულები DE23-Lite-იდან და Terasic-ის HDMI მაგალითიდან არის აღებული.

SDC ითვლის, რომ input clock-ი ყოველთვის 50 MHz-ია, პიქსელის clock-ი კი 25 MHz. 1 Hz-იანი
ნელი clock-ი SDC-ში 625 Hz-ად წერია, რადგან Quartus-ს პერიოდის ზედა ზღვარი აქვს.
ნამდვილი ნელი clock-ი ისევ 1 Hz-ია. HDMI output-ის დაყოვნებებში ADV7513-ის
1.8 ns setup და 1.3 ns hold არის გათვალისწინებული, PCB-ს skew კი ნულად ითვლება.
PCB-ს ნამდვილ skew-ს და გარე GPIO-ს სინქრონულ timing-ს დამატებითი constraint-ები
სჭირდება. GPIO და ნელი I2C path-ები აქ timing-ის შემოწმებიდან ამოღებულია.

## რა შემოწმდა

დაფის გადამრთველები, ღილაკები, LED-ები, reset და HDMI ნამდვილ DE25-Nano-ზე შემოწმდა
(ყუთზე წერია 0B), 2026-10-16. HDMI თავიდანაც შევაერთეთ, დაფაც გამოვრთეთ და ჩავრთეთ,
მერე JTAG-ით თავიდან დავაპროგრამეთ და ყველაფერმა იმუშავა. გარე მოდულები სიმულაციაში შემოწმდა
და დაკომპილირდა, ნამდვილ მოდულებზე კი არა. flash-იდან თვითონ ჩატვირთვა არ შემოწმებულა.

ტესტების გასაშვებად Python, bash და Icarus Verilog გჭირდებათ:

```sh
python3 scripts/tests/test_de25_nano.py
python3 scripts/tests/test_quartus_discovery.py
python3 scripts/tests/test_board_menu.py
```

## ბმულები

- [Terasic DE25-Nano-ს მასალები](https://www.terasic.com.tw/cgi-bin/page/archive.pl?Language=English&No=1384&PartNo=4)
- [Rev B v1.0.0-ის package-ი](https://dl2.terasic.com/resources/de25-nano/DE25-Nano_revB_v.1.0.0_ResourcePackage.zip)
- [Agilex 5 Reset Release IP](https://docs.altera.com/r/docs/813773/25.3.1/device-configuration-user-guide-agilextm-5-fpgas-and-socs/including-the-reset-release-ip-in-your-design)
- [ADV7513-ის datasheet-ი](https://www.analog.com/media/en/technical-documentation/data-sheets/ADV7513.pdf)
