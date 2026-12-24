# ALINX AX7035B-ის HDMI output-ი

დაფის wrapper-ი ლაბორატორიის RGB გრაფიკას **HDMI1 (J6)**-ზე გზავნის, DVI-სთან
თავსებადი სიგნალით. ეს output-ი შეაერთეთ მონიტორთან, რომელსაც 640×480 ვიდეოს
მიღება შეუძლია. HDMI2 არ გამოიყენება.

## ვიდეოს რეჟიმი

| პარამეტრი | მნიშვნელობა |
| --- | --- |
| სურათი ეკრანზე | 640×480, წითელს, მწვანესა და ლურჯს 8-8 ბიტი აქვს |
| პიქსელის clock-ი | 25 MHz |
| მთელი frame-ი | 800×525 პიქსელი, დაახლოებით 59.52 Hz |
| ჰორიზონტალური timing-ი | 640 სურათი, 16 front porch, 96 sync, 48 back porch |
| ვერტიკალური timing-ი | 480 სურათი, 10 front porch, 2 sync, 33 back porch |
| sync-ის პოლარობა | ჰორიზონტალურიც და ვერტიკალურიც უარყოფითია |
| ლაბორატორიის clock-ი | 50 MHz |
| serializer-ის clock-ი | 125 MHz DDR, თითო მონაცემთა ხაზზე 250 Mbit/s |

ეს ერთადერთი რეჟიმია და repository-ის 25 MHz timing-ს იყენებს.
wrapper-ში მხოლოდ ეკრანის ან clock-ის პარამეტრების შეცვლით სხვა რეჟიმი
არ ჩაირთვება. 640×480 VGA-ს პიქსელის clock-ი 25.175 MHz-ია, აქ კი ცოტა
უფრო ნელია. EDID, მონიტორის შეერთების ამოცნობა, HDMI-ს ხმა
და HDCP აქ არ არის.

## როგორ გამოვიყენოთ

1. მონიტორი შეაერთეთ HDMI1-თან, მერე შეაერთეთ დაფის JTAG programmer-ი.
2. გახსენით გრაფიკის ლაბორატორია, მაგალითად `labs/2_graphics/2_3_color_stripes`.
3. გაუშვით `./06_choose_another_fpga_board.bash` და აირჩიეთ `alinx_ax7035b`, მერე კი
   `alinx_ax7035b_hdmi_by_codex`.
4. გაუშვით `./03_synthesize_for_fpga.bash`. ის დიზაინს ააწყობს და დაფას დააპროგრამებს,
   Vivado-ს ჩვეულებრივი გზით. თუ დიზაინი უკვე აწყობილია, გაუშვით
   `./04_configure_fpga.bash`.

wrapper-ი უყურებს ლაბორატორიის `INSTANTIATE_GRAPHICS_INTERFACE_MODULE`-ს,
მათ შორის repository-ის საერთო კონფიგურაციაშიც. თუ ეს macro არ არის,
ლაბორატორია დაფის 50 MHz clock-ს იყენებს, HDMI-ს კვება კი
გამორთულია.

## იმპლემენტაცია

`ax7035b_hdmi.sv` დაფის 50 MHz ოსცილატორიდან `MMCME2_BASE`-ით სამ clock-ს იღებს:
ლაბორატორიის, პიქსელის და serializer-ის. მათ ფაზები ერთმანეთთან შეთანხმებული აქვს.
reset ირთვება ღილაკით ან მაშინ, როცა clock-ს lock ეკარგება. ითიშება ცალ-ცალკე
სინქრონიზატორებით, ლაბორატორიისა და პიქსელის clock-ებზე.

ვიდეოს timing-ს და TMDS სიმბოლოებს `peripherals/dvi.sv`-ის საერთო მოდულები ქმნის,
`dvi_sync` და `tmds_encoder`. ფერები და sync სიგნალები რეგისტრებში ერთად იწერება.
თითო output ხაზზე Artix-7-ის ორი `OSERDESE2` დგას, master და slave. ისინი
ათ ბიტს აგზავნის, LSB პირველია, მერე კი დიფერენციალური output buffer-ი მოდის,
`TMDS_33`. clock-ის ხაზიც ასეა აწყობილი, რომ მონაცემების ხაზებს
არ ასცდეს.

ლაბორატორია პიქსელის კოორდინატებს იღებს და RGB მნიშვნელობებს გასცემს, ინტერფეისი
იგივეა. მისი clock-ი ისევ 50 MHz-ია, პიქსელები კი 25 MHz-ით იცვლება. ორივე clock-ი
ერთი MMCM-იდან მოდის, ამიტომ Vivado-ს მათ შორის გადასვლების timing-ის შემოწმება შეუძლია.

| HDMI1 სიგნალი | FPGA-ს დადებითი პინი | FPGA-ს უარყოფითი პინი |
| --- | --- | --- |
| clock | E1 | D1 |
| მონაცემი 0: ლურჯი და sync | G1 | F1 |
| მონაცემი 1: მწვანე | H2 | G2 |
| მონაცემი 2: წითელი | K1 | J1 |

პინი M6 (wrapper-ში `HDMI_OEN[0]`) კონექტორის +5 V კვებას რთავს.
მიუხედავად სახელისა, ის **1-ზეა აქტიური**. 1 ხდება მაშინ, როცა პიქსელის
reset ითიშება, 0 კი reset-ის დროს ან როცა lock იკარგება.

პინები და კვების ჩართვის პოლარობა აღებულია აქედან:
[ALINX AX7035B user manual, HDMI-ს ნაწილი](https://alinx.com/public/upload/file/AX7035B_UG.pdf).
serializer-ის შეერთება აღებულია AMD-ს დოკუმენტაციიდან:
[OSERDESE2](https://docs.amd.com/r/2024.2-English/ug953-vivado-7series-libraries/OSERDESE2).

## სიმულაცია

`tests/hdmi_tb.sv` AMD-ს ნამდვილ MMCM, serializer და output buffer მოდელებს იყენებს.
ის გაგზავნილ დიფერენციალურ სიგნალებს decode-ს უკეთებს, მთელ frame-ში ყოველ პიქსელსა და
blanking სიმბოლოს ამოწმებს, ამოწმებს clock-ის გასწორებასაც და ასინქრონული reset-ის
შემდეგ ყველაფერს იმეორებს. სატესტო სურათში კოორდინატები RGB-შია ჩაწერილი, ამიტომ
ჩანს, თუ არხები აირია, ბიტების თანმიმდევრობა არასწორია ან პიქსელები აცდენილია.

ჯერ Vivado-ს `settings64.sh` გაუშვით source-ით, მერე ეს ბრძანებები repository-ის
მთავარ folder-ში. შექმნილი file-ები დროებით folder-ში რჩება.

```bash
repo="$PWD"
simulation_dir=$(mktemp -d)
cd "$simulation_dir"

xvlog --sv -i "$repo/labs/common" -i "$repo/peripherals" \
    "$repo/boards/alinx_ax7035b_hdmi_by_codex/ax7035b_hdmi.sv" \
    "$repo/peripherals/dvi.sv" \
    "$repo/boards/alinx_ax7035b_hdmi_by_codex/tests/hdmi_tb.sv" \
    "$XILINX_VIVADO/data/verilog/src/glbl.v"

xelab -L unisims_ver -L secureip work.hdmi_tb work.glbl \
    -s hdmi_test --debug typical

xsim hdmi_test -runall -onerror quit -onfinish quit
```

თუ ყველაფერი კარგად არის, დაინახავთ ორ `PASS: frame` ხაზს და
`PASS: HDMI reset recovery`-ს. სიმულაცია ნამდვილ დაფაზე შემოწმებას
არ ცვლის.

## რა შემოწმდა

შემოწმდა Vivado/XSim 2026.1-ზე, ჩიპით `xc7a35tfgg484-2`:

- ორივე სრული frame-ის სიმულაცია და reset-ის შემოწმება წარმატებით გაიარა.
- wrapper-მა გრაფიკის გარეშე ცალკე სიმულაციაც გაიარა: შემოწმდა clock-ი, reset,
  კოორდინატები და გამორთული HDMI output-ები.
- ფერადი ზოლების ლაბორატორიამ სინთეზი, placement, routing და bitstream-ის შექმნა
  DRC error-ების გარეშე გაიარა. routing-ის შემდეგ setup slack 35.483 ns იყო,
  hold slack 0.130 ns, constraint-ის გარეშე დარჩენილი შიდა path-ი კი არ იყო.

ეს შედეგები მხოლოდ FPGA-ს შიდა path-ებს ეხება. HDMI output-ის გარე დაყოვნებები
XDC-ში არ წერია. დაფისა და კაბელის timing-ი და მონიტორთან თავსებადობა
ნამდვილ აპარატურაზე არ შემოწმებულა.
