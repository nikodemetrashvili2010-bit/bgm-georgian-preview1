# `basics-graphics-music`: გადატანადი Verilog-მაგალითების კრებული FPGA-სა და ASIC-ის დასაპროექტებლად

> ეს არის [README.md](https://github.com/yuri-panchul/basics-graphics-music/blob/main/README.md)-ის ქართული თარგმანი. თუ რამე განსხვავებაა, მთავარია ინგლისური ორიგინალი.

ეს მაგალითები გამოიყენება [systemverilog-homework](https://github.com/yuri-panchul/systemverilog-homework)-ის ლაბორატორიულ სესიებზე. ისინი გადატანადი [SystemVerilog](https://en.wikipedia.org/wiki/SystemVerilog) მაგალითებია FPGA-სა და ASIC-ისთვის, ანუ ერთი და იგივე კოდი ბევრ სხვადასხვა დაფაზე მუშაობს.

> [FPGA](https://en.wikipedia.org/wiki/Field-programmable_gate_array) (Field Programmable Gate Array) არის ინტეგრირებული სქემა, რომლის დაპროგრამებაც ბევრჯერ შეიძლება.
ის შედგება პროგრამირებადი ლოგიკური ბლოკებისა და მათი შემაერთებელი ხაზებისგან, რომლებიც შეიძლება ისე დააკონფიგურიროთ, რომ სხვადასხვა ციფრული ფუნქცია შეასრულონ.
FPGA-ს ხშირად იყენებენ იქ, სადაც საჭიროა მოქნილობა, სიჩქარე და პარალელური დამუშავება, მაგალითად ტელეკომუნიკაციაში, ავტომობილებსა და საავიაციო-კოსმოსურ დარგში.

> [ASIC](https://en.wikipedia.org/wiki/Application-specific_integrated_circuit) (Application Specific Integrated Circuit) არის ჩიპი, რომელიც ერთი კონკრეტული ამოცანისთვის არის დაპროექტებული,
მაგალითად ტელეკომუნიკაციისთვის ან ავტომობილისთვის. FPGA-სგან განსხვავებით მისი ლოგიკა ქარხანაში მზადდება და მერე აღარ იცვლება.

ეს მაგალითები დამწყებს სწავლას უადვილებს, რადგან:

1. აშორებს EDA ხელსაწყოებისა და FPGA მწარმოებლების სირთულეებსა და შეზღუდვებს.
2. ავსებს უნივერსიტეტსა და ინდუსტრიას შორის არსებულ ხარვეზს მიკროარქიტექტურული ამოცანების ამოხსნაში. ეს ამოცანები აუცილებელია ASIC-ის დიზაინში კარიერისთვის და CPU, GPU თუ ქსელური ჩიპების შესაქმნელად.
3. ამცირებს შესვლის ბარიერს დამწყებებისთვის და მათთვის, ვინც სხვა სფეროდან FPGA/ASIC დიზაინზე გადადის.

# დაწყება

დასაწყებად მხოლოდ რამდენიმე რამ გჭირდებათ:

1. იყიდეთ [შესაბამისი FPGA დაფა](#compatible-hardware).
2. დააყენეთ [დრაივერები და საჭირო პროგრამები](#supported-boards).
3. ჩამოტვირთეთ [basics-graphics-music](https://github.com/yuri-panchul/basics-graphics-music) `git clone`-ით ან ZIP file-ად
   [Windows](#windows)-ზე, [Linux](#linux)-ზე ან [macOS](#macos)-ზე.
4. გაუშვით [`06_choose_another_fpga_board.bash`](./labs/1_basics/1_01_and_or_not_xor_de_morgan/06_choose_another_fpga_board.bash) და აირჩიეთ თქვენი დაფა.
5. გაუშვით [`03_synthesize_for_fpga.bash`](./labs/1_basics/1_01_and_or_not_xor_de_morgan/03_synthesize_for_fpga.bash). ის ერთ ჯერზე გააკეთებს სინთეზს, განთავსებას და დაფის დაპროგრამებას.

სულ ეს არის! ახლა Verilog-ის მაგალითი ნამდვილ აპარატურაზე (დაფაზე) მუშაობს.
დააჭირეთ დაფის ღილაკებს და ნახეთ, როგორ ინთება LED-ები.

ქართულად თარგმნილი ლაბორატორიები:
* [ლაბორატორია 1.01: AND, OR, NOT, XOR და დე მორგანის კანონები](./labs/1_basics/1_01_and_or_not_xor_de_morgan/)
* [ლაბორატორია 1.02: mux](./labs/1_basics/1_02_mux/)
* [ლაბორატორია 1.03: decoder](./labs/1_basics/1_03_decoder/)
* [ლაბორატორია 1.04: priority encoder](./labs/1_basics/1_04_priority_encoder/)
* [ლაბორატორია 1.05: ასო შვიდსეგმენტიან ეკრანზე](./labs/1_basics/1_05_7seven_segment_letter/)
* [ლაბორატორია 1.06: ორობითი მთვლელი](./labs/1_basics/1_06_binary_counter/)
* [ლაბორატორია 1.07: shift register](./labs/1_basics/1_07_shift_register/)
* [ლაბორატორია 1.08: სიტყვა შვიდსეგმენტიან ეკრანზე](./labs/1_basics/1_08_7segment_word/)
* [ლაბორატორია 1.09: hex მთვლელი](./labs/1_basics/1_09_hex_counter/)
* [ლაბორატორია 1.10: snail FSM](./labs/1_basics/1_10_snail_fsm/)

გრაფიკის ლაბორატორიები:

* [2.1 — მართკუთხედი, ელიფსი და პარაბოლა](./labs/2_graphics/2_1_rectangle_ellipse_parabola/)
* [2.2 — მოძრავი ფიგურები](./labs/2_graphics/2_2_rectangle_ellipse_parabola_moving/)
* [2.3 — ფერადი ზოლები](./labs/2_graphics/2_3_color_stripes/)
* [2.4 — თამაში](./labs/2_graphics/2_4_game/)
* [2.5 — თამაში 2× — პირველი ვარიანტი](./labs/2_graphics/2_5_game_2x_variant_1/)
* [2.6 — თამაში 2× — მეორე ვარიანტი](./labs/2_graphics/2_6_game_2x_variant_2/)
* [2.7 — თამაშის შემცირებული ვარიანტი](./labs/2_graphics/2_7_game_shrink_2/)
* [2.8 — საფუძვლებისა და გრაფიკის მოკლე კურსი](./labs/2_graphics/2_8_crash_course_basics_and_graphics/)
* [2.9 — Pong](./labs/2_graphics/2_9_pong/)
* [2.10 — ფერადი ფიგურები და ფუნქციები](./labs/2_graphics/2_10_color_shapes_and_functions/)

მუსიკის ლაბორატორიები:

* [3.0 — ოსცილოსკოპი](./labs/3_music/3_0_oscilloscope/)
* [3.1 — ნოტის ამოცნობა](./labs/3_music/3_1_note_recognizer/)
* [3.1 — ნოტის ამოცნობა Tang Nano 20K-სთვის](./labs/3_music/3_1_note_recognizer_tang_nano_20k/)
* [3.2 — მელოდიის ამოცნობა](./labs/3_music/3_2_melody_recognizer/)
* [3.3 — ნოტის სინთეზატორი](./labs/3_music/3_3_note_synthesizer/)
* [3.4 — მუსიკის დაკვრა](./labs/3_music/3_4_music_player/)
* [3.5 — ექო](./labs/3_music/3_5_echo/)
* [3.5 — სინთეზატორი (ხუთი ლაბორატორია)](./labs/3_music/3_5_synth/)
* [3.6 — პასუხი გამით](./labs/3_music/3_6_answer_with_scale/)
* [3.7 — სიგნალის გენერატორი ცხრილებით](./labs/3_music/3_7_waveform_generator/)
* [3.8 — სიგნალის გენერატორი ცხრილების გარეშე](./labs/3_music/3_8_waveform_generator/)
* [3.9 — მანძილი](./labs/3_music/3_9_distance/)
* [3.10 — სპექტრის ანალიზატორი](./labs/3_music/3_10_spectrum_analyzer/)
* [3.11 — მიკროფონის მონიტორი](./labs/3_music/3_11_microphone_monitor/)
* [3.12 — აკუსტიკური ლოკატორი](./labs/3_music/3_12_acoustic_locator/)

მიკროარქიტექტურის ლაბორატორიები:

* [4.1.1 — pow 5 ერთ ციკლში](./labs/4_microarchitecture/4_1_pipelines_1/4_1_1_pow5_single_cycle/)
* [4.1.2 — pow 5 pipeline-ით](./labs/4_microarchitecture/4_1_pipelines_1/4_1_2_pow5_pipelined/)
* [4.1.3 — pow 5 pipeline-ითა და valid-ით](./labs/4_microarchitecture/4_1_pipelines_1/4_1_3_pow5_pipelined_valid/)
* [4.1.4 — 4.1.3-ის ამოხსნა](./labs/4_microarchitecture/4_1_pipelines_1/4_1_4_pow5_pipelined_valid_solution/)
* [4.1.5 — ფილტრი](./labs/4_microarchitecture/4_1_pipelines_1/4_1_5_filter/)
* [4.1.6 — systolic ფილტრი](./labs/4_microarchitecture/4_1_pipelines_1/4_1_6_filter_syst/)
* [4.1.7 — systolic array](./labs/4_microarchitecture/4_1_pipelines_1/4_1_7_syst_array_ws/)
* [4.2.1 — დავიწყოთ shift register-ით](./labs/4_microarchitecture/4_2_fifo/4_2_1_start_with_shift_register/)
* [4.2.2 — ring buffer-ი ერთი pointer-ით, როგორ მუშაობს](./labs/4_microarchitecture/4_2_fifo/4_2_2_ring_buffer_with_single_pointer_saves_power_view_1_functional/)
* [4.2.3 — ring buffer-ი ერთი pointer-ით, როგორ არის განლაგებული მონაცემები](./labs/4_microarchitecture/4_2_fifo/4_2_3_ring_buffer_with_single_pointer_view_2_data_layout/)
* [4.2.4 — flip-flop FIFO მთვლელით, როგორ მუშაობს](./labs/4_microarchitecture/4_2_fifo/4_2_4_flip_flop_fifo_with_counter_view_1_functional/)
* [4.2.5 — ოპტიმიზებული flip-flop FIFO, როგორ არის განლაგებული მონაცემები](./labs/4_microarchitecture/4_2_fifo/4_2_5_optimized_ff_fifo_view_2_data_layout/)
* [4.2.6 — FIFO, მხოლოდ ინტერფეისი](./labs/4_microarchitecture/4_2_fifo/4_2_6_fifo_view_3_interface_only/)
* [4.2.7 — FIFO valid/ready-ით](./labs/4_microarchitecture/4_2_fifo/4_2_7_ff_fifo_wrapped_in_valid_ready/)
* [4.2.8 — FIFO valid/ready-ით, empty და full რეგისტრებიდან](./labs/4_microarchitecture/4_2_fifo/4_2_8_ff_fifo_with_reg_empty_full_wrapped_in_valid_ready/)
* [4.2.9 — a + b FIFO-ებით](./labs/4_microarchitecture/4_2_fifo/4_2_9_a_plus_b_using_wrapped_fifos/)
* [4.2.9 — a + b FIFO-ებით, benchmark](./labs/4_microarchitecture/4_2_fifo/4_2_9_a_plus_b_using_wrapped_fifos_benchmark/)
* [4.2.10 — gearbox-ი 1-დან 2-ზე](./labs/4_microarchitecture/4_2_fifo/4_2_10_gearbox_1_to_2/)
* [4.2.11 — gearbox-ი 2-დან 1-ზე](./labs/4_microarchitecture/4_2_fifo/4_2_11_gearbox_2_to_1/)
* [4.2.12 — FIFO, რომელსაც ერთ ციკლში რამდენიმე push-ი და pop-ი შეუძლია](./labs/4_microarchitecture/4_2_fifo/4_2_12_multi_push_multi_pop_fifo/)
* [4.3.1 — pow 5 ერთ ციკლში, flow control-ით](./labs/4_microarchitecture/4_3_pipelines_2/4_3_1_pow_5_single_cycle/)
* [4.3.2 — pow 5 pipeline-ით, flow control-ით](./labs/4_microarchitecture/4_3_pipelines_2/4_3_2_pow_5_pipelined/)
* [4.3.3 — pow 5 pipeline-ით, flow control-ის გარეშე](./labs/4_microarchitecture/4_3_pipelines_2/4_3_3_pow_5_pipelined_without_flow_control/)
* [4.3.4 — pow 5 pipeline-ით და კრედიტების მთვლელით](./labs/4_microarchitecture/4_3_pipelines_2/4_3_4_pow_5_pipelined_with_credit_counter/)
* [4.4.1 — round-robin arbiter-ი](./labs/4_microarchitecture/4_4_arbitration/4_4_1_round_robin_arbiter/)
* [4.4.2 — round-robin arbiter-ი 2 FIFO-დან](./labs/4_microarchitecture/4_4_arbitration/4_4_2_round_robin_arbiter_from_2_fifos_wrapped_in_valid_ready/)
* [4.4.3 — fixed priority arbiter-ი 2 FIFO-დან](./labs/4_microarchitecture/4_4_arbitration/4_4_3_fixed_priority_arbiter_from_2_fifos_wrapped_in_valid_ready/)
* [4.4.4 — priority arbiter-ი starvation-ის გარეშე, 2 FIFO-დან](./labs/4_microarchitecture/4_4_arbitration/4_4_4_no_starvation_priority_arbiter_from_2_fifos_wrapped_in_valid_ready/)
* [5.5.1 — linked list controller-ი](./labs/4_microarchitecture/5_5_linked_list_controller/5_5_1_linked_list_controller_fetching_next_from_constant_array/)

CPU ლაბორატორიები:

* [5.1 — schoolRISCV](./labs/5_cpu/5_1_schoolriscv/)
* [5.2 — schoolRISCV ინსტრუქციების cache-ით](./labs/5_cpu/5_2_schoolriscv_cache/)
* [5.3 — PicoRV32](./labs/5_cpu/5_3_picorv32/)
* [5.4 — YRV](./labs/5_cpu/5_4_yrv/)
* [5.4.1 — YRV და SystemRDL](./labs/5_cpu/5_4_1_yrv_plus_systemrdl/)
* [5.5 — APS](./labs/5_cpu/5_5_aps/)
* [5.6 — Harris & Harris-ის ერთციკლიანი CPU](./labs/5_cpu/5_6_hh_single_cycle/)
* [5.7 — Harris & Harris-ის მრავალციკლიანი CPU](./labs/5_cpu/5_7_hh_multi_cycle/)
* [5.8 — მარტივი CPU pipeline-ით](./labs/5_cpu/5_8_flat/)
* [C და assembly პროგრამები ამ CPU-ებისთვის](./labs/5_cpu/program/)

სხვადასხვა:

* [6.1 — Geiger-Muller რადიაციის მთვლელი](./labs/6_misc/6_1_geiger_muller_radiation_counter/)
* [6.1 — Geiger-Muller რადიაციის მთვლელი Tang Nano 9K-ზე](./labs/6_misc/6_1_geiger_muller_radiation_counter_on_tang_nano_9k/)
* [6.2 — განათების სენსორი](./labs/6_misc/6_2_ambient_light_sensor/)
* [6.3 — CORDIC](./labs/6_misc/6_3_cordic/)

საშინაო დავალება:

* [7.1 — serial adder-ი მხოლოდ ლოგიკური ოპერაციებით](./labs/7_homework/7_1_serial_adder_using_logic_operations_only/)
* [7.2 — round-robin arbiter-ი 2 request-ით](./labs/7_homework/7_2_round_robin_arbiter_with_2_requests/)

დაუსრულებელი და ექსპერიმენტული ლაბორატორიები:

* [CDC-6600-ის სტილის scoreboard-ი](./labs/8_unfinished/5_2_cdc_6600_style_scoreboard/)
* [8.1 — UART](./labs/8_unfinished/8_1_uart/)
* [8.2 — round-robin arbiter-ი 2 FIFO-დან](./labs/8_unfinished/8_2_round_robin_arbiter_from_2_fifos/)
* [8.3 — JK ექსპერიმენტი](./labs/8_unfinished/8_3_jk_experiment/)
* [99.01 — კამერა](./labs/99_experimental/99_01_camera/)
* [99.02 — TM1638-ის ტესტი](./labs/99_experimental/99_02_tm1638_test/)
* [99.03 — YRV და SD ბარათი](./labs/99_experimental/99_03_yrv_sd/)
* [99.04 — Questa](./labs/99_experimental/99_04_questa/)

ღონისძიებების ლაბორატორიები:

* [Verilog Meetup, ლოს-ანჯელესი, 2024](./labs/9_events/2024_08_31_meetup_in_la/)
* [Maker Faire, 2024](./labs/9_events/2024_10_18_maker_faire/)
* [ტიხუანა, 2025](./labs/9_events/2025_02_21_tijuana/)
* [ტიხუანა, ამოხსნები](./labs/9_events/2025_02_21_tijuana_solutions/)

hackathon-ისა და წიგნის სავარჯიშოები:

* [hackathon-ის სავარჯიშოები](./hackathon/problems/)
* [hackathon-ის ამოხსნები](./hackathon/solutions/)
* [hackathon-ის სავარჯიშოები 800x480 ეკრანისთვის](./hackathon_screen_800/problems/)
* [hackathon-ის ამოხსნები 800x480 ეკრანისთვის](./hackathon_screen_800/solutions/)
* [წიგნის სავარჯიშოები](./book/)

ინსტრუქციები:

* [Git-ის cheat sheet](./git_cheat_sheet.md)
* [basics-graphics-music დამწყებებისთვის](./docs/beginner-s-guide-to-basics-graphics-music.md)
* [Gowin EDA](./docs/GowinEDA.md)
* [Intel Quartus](./docs/IntelQuartus.md)
* [Yosys](./docs/Yosys.md)
* [Vivado](./docs/vivado_installation_guide/readme.md)
* [QEMU და GDB](./docs/qemu.md)
* [FPGA დაფების ცხრილი](./boards/README.md)
* [Tang Nano 20K დაფა](./boards/tang_nano_20k_hdmi_tm1638/README.md)
* [DE25-Nano დაფა](./boards/de25_nano/README.md)
* [ALINX AX7035B დაფის HDMI](./boards/alinx_ax7035b_hdmi_by_codex/README.md)
* [შენიშვნები bash სკრიპტებზე](./scripts/README.md)
* [როგორ პოულობს სკრიპტი toolchain-ს](./scripts/steps/README.md)

## პირველი გამართვა

1. მიჰყევით ინსტრუქციას [Windows](#windows)-ისთვის, [Linux](#linux)-ისთვის ან [macOS](#macos)-ისთვის და მოამზადეთ გარემო.
1. არასავალდებულო: _VSCode_-ში დააყენეთ გაფართოებები _GitHub Pull Requests_ და _GitHub Repositories_.
1. ჩამოტვირთეთ basics-graphics-music და გადადით მის folder-ში:
    ```bash
    git clone https://github.com/yuri-panchul/basics-graphics-music.git
    cd basics-graphics-music
    ```
    თუ git-ში დახმარება გჭირდებათ, ნახეთ
    [Git Cheat Sheet](./git_cheat_sheet.md).
    > სურვილისამებრ შეგიძლიათ გადახვიდეთ `new_graphics` branch-ზე, სადაც ყველაზე ახალი ფუნქციებია.
1. აირჩიეთ სწორი დაფა:
    ```bash
    cd ./labs/1_basics/1_01_and_or_not_xor_de_morgan/
    ./06_choose_another_fpga_board.bash
    ```
    აკრიფეთ თქვენი დაფის ნომერი და დააჭირეთ _Enter_-ს.
1. [_Git Bash_](#windows)-ში გაუშვით სინთეზი, განთავსება და დაფის დაპროგრამება:
    ```bash
    ./03_synthesize_for_fpga.bash
    ```
    თუ ყველაფერი კარგად წავიდა, დაფაზე LED-ები მაგალითის მიხედვით აინთება.

სანამ აპარატურას არ შეცვლით, პირველი გამართვის შემდეგ მხოლოდ
`03_synthesize_for_fpga.bash` სკრიპტის გაშვებაა საჭირო.

<a id="windows"></a>
## Windows

> მაგალითები WSL-თან სრულად თავსებადი არ არის.
რა თქმა უნდა, შეგიძლიათ სცადოთ, მაგრამ საკუთარი რისკით.
იხილეთ [დოკუმენტაცია](https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/wsl.md).

* სავალდებულო: ჩამოტვირთეთ და დააყენეთ [Git for Windows](https://git-scm.com/download/win).
  * :warning: _"Adjusting your PATH environment"_ ნაბიჯზე გირჩევთ აირჩიოთ
    _"Use Git and optional Unix tools from the Windows Command Prompt"_.
* სავალდებულო: Bash. თავსებადობა შემოწმებულია მხოლოდ იმ Bash-ით, რომელიც [Git for Windows](https://git-scm.com/download/win)-ს მოჰყვება.
* რეკომენდებული: ჩამოტვირთეთ და დააყენეთ
      [VSCode](https://apps.microsoft.com/detail/xp9khm4bk9fz7q)

:warning: მაგალითები და სკრიპტები _მხოლოდ_ _Git Bash_ ტერმინალიდან უნდა გაუშვათ.
მის გასახსნელად რამდენიმე გზა არსებობს, აირჩიეთ თქვენთვის მოსახერხებელი:

* გახსენით _Git Bash_ Start მენიუდან, ან ნებისმიერ folder-ში მარჯვენა ღილაკით გახსნილი მენიუდან (თუ დაყენებისას ეს ჩართეთ).
* ან გამოიყენეთ VSCode:
   * არასავალდებულო: დააყენეთ ის ნაგულისხმევ ტერმინალად აქ: _Settings > Features > Terminal > Integrated > Default Profile > Windows > Git Bash_.
   * ან გახსენით ახალი _Git Bash_ ერთჯერადად: ტერმინალის პანელში პლუსის გვერდით ისარს დააჭირეთ და აირჩიეთ _Git Bash_.

თუ ტერმინალში ასეთი ხაზი ჩანს, ესე იგი ნამდვილად _Git Bash_ გახსენით:
```bash
user@hostname MINGW64 /c/Users/user/Documents/basics-graphics-music/ (master)
$
```

<a id="linux"></a>
## Linux

თუ git ჯერ არ გაქვთ, შეიძლება მისი დაყენება დაგჭირდეთ:
```bash
sudo apt-get install git
```

შეგიძლიათ ნებისმიერი ტერმინალი გამოიყენოთ, ჩაშენებულიც.

<a id="macos"></a>
## macOS

განსაკუთრებული ნაბიჯები საჭირო არ არის. შეგიძლიათ ნებისმიერი ტერმინალი გამოიყენოთ, ჩაშენებულიც.

* არასავალდებულო: თუ `bash`-თან პრობლემა გაქვთ, შეიძლება თქვენი ვერსია
  იმაზე ძველი იყოს, ვიდრე ახლა მხარდაჭერილია. ამ შემთხვევაში შეგიძლიათ
  [Homebrew](https://brew.sh/)-ის `bash` გამოიყენოთ:
    ```bash
    brew install bash
    ```

<a id="compatible-hardware"></a>
# თავსებადი აპარატურა

მთელ მსოფლიოში მასწავლებლების დასახმარებლად ყველა მწარმოებლისა და ფასის აპარატურას ვუჭერთ მხარს, სულ რამდენიმე ათეულ ვარიანტს. მეტი ინფორმაციისთვის ნახეთ [./boards](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/).

თუ არ იცით, საიდან დაიწყოთ:
* [Gowin SiPeed Tang Nano 9K](https://www.gowinsemi.com/en/support/devkits_detail/43/) კარგი და იაფი დაფაა დასაწყებად.

<a id="supported-boards"></a>
## მხარდაჭერილი დაფები

> :wrench: მუშაობა გრძელდება. გთხოვთ, თქვენი დაფის ინფორმაცია ინტერნეტშიც გადაამოწმოთ.
თქვენი წვლილი მისასალმებელია.

| FPGA ჩიპი          | დაფა                 | ვარიანტები                                           | პროგრამა                                           |
|--------------------|----------------------|------------------------------------------------------|----------------------------------------------------|
| Altera Cyclone II  | Terasic DE1          | [`de1`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de1/)                               | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone II  | Terasic DE2          | [`de2`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de2/)                               | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone III | Terasic DE0          | [`de0`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0/)                               | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone III | Altera DK-DEV-3C120N | [`dk_dev_3c120n`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/dk_dev_3c120n/)           | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone IV  | Alinx AX4010         | [`alinx_ax4010`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/alinx_ax4010/)             | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone IV  | Terasic DE0-Nano     | [`de0_nano_vga_pmod`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0_nano_vga_pmod/) <br/> [`de0_nano_vga666`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0_nano_vga666/) | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone IV  | Zeowaa               | [`zeowaa`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/zeowaa/) <br/> [`zeowaa_wo_dig_0`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/zeowaa_wo_dig_0/) |                                                    |
| Altera Cyclone IV  | Terasic DE2-115      | [`de2_115`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de2_115/)                       | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone V   | Terasic DE0-CV       | [`de0_cv`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0_cv/)                         | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone V   | Terasic DE10-Nano    | [`de10_nano`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de10_nano/)                   | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Agilex 5    | Terasic DE25-Nano    | [`de25_nano`](https://github.com/yuri-panchul/basics-graphics-music/blob/main/boards/de25_nano/README.md)           | Quartus Prime Pro |
| Altera Cyclone V SoC | Terasic DE0-Nano SoC | [`de0_nano_soc_vga_pmod`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0_nano_soc_vga_pmod/) <br/> [`de0_nano_soc_vga666`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de0_nano_soc_vga666/) | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone V SoC | Terasic DE1-SoC    | [`de1_soc`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de1_soc/)                       | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera Cyclone V GX | Terasic C5GX        | [`c5gx`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/c5gx/)                             | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Altera MAX 10      | Terasic DE10-Lite    | [`de10_lite`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/de10_lite/)                   | [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Emooc              | CC                   | [`emooc_cc`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/emooc_cc/)                     |                                                    |
| Gowin GW5AST-138   | [SiPeed Tang Mega 138K](https://wiki.sipeed.com/hardware/en/tang/tang-mega-138k/mega-138k.html) | [`tang_mega_138k_lcd_480_272_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_mega_138k_lcd_480_272_tm1638/) <br/> [`tang_mega_138k_pro_lcd_480_272_no_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_mega_138k_pro_lcd_480_272_no_tm1638/) <br/> [`tang_mega_138k_pro_lcd_480_272_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_mega_138k_pro_lcd_480_272_tm1638/) | [Gowin EDA](./docs/GowinEDA.md) |
| Gowin GW1NR-9      | [SiPeed Tang Nano 9K](https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html) | [`tang_nano_9k_lcd_480_272_no_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_480_272_no_tm1638_yosys/) <br/> [`tang_nano_9k_lcd_480_272_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_480_272_tm1638/) <br/> [`tang_nano_9k_lcd_480_272_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_480_272_tm1638_yosys/) <br/> [`tang_nano_9k_lcd_800_480_no_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_800_480_no_tm1638/) <br/> [`tang_nano_9k_lcd_800_480_no_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_800_480_no_tm1638_yosys/) <br/> [`tang_nano_9k_lcd_800_480_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_800_480_tm1638/) <br/> [`tang_nano_9k_lcd_800_480_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_800_480_tm1638_yosys/) <br/> [`tang_nano_9k_lcd_ml6485_no_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_ml6485_no_tm1638_yosys/) <br/> [`tang_nano_9k_lcd_ml6485_tm1638_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_9k_lcd_ml6485_tm1638_yosys/) | [Gowin EDA](./docs/GowinEDA.md) <br/> [Yosys](./docs/Yosys.md) |
| Gowin GW2A-18      | [SiPeed Tang Primer 20K](https://wiki.sipeed.com/hardware/en/tang/tang-primer-20k/primer-20k.html) | [`tang_primer_20k_dock_lcd_800_480_no_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_lcd_800_480_no_tm1638/)<br/>[`tang_primer_20k_dock_lcd_800_480_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_lcd_800_480_tm1638/)<br/>[`tang_primer_20k_dock_hdmi_no_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_hdmi_no_tm1638/) <br/> [`tang_primer_20k_dock_hdmi_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_hdmi_tm1638/) <br/> [`tang_primer_20k_dock_no_hdmi_no_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_no_hdmi_no_tm1638/) <br/> [`tang_primer_20k_dock_no_hdmi_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_dock_no_hdmi_tm1638/) <br/> [`tang_primer_20k_lite`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_20k_lite/) | [Gowin EDA](./docs/GowinEDA.md) |
| Gowin GW5A-25      | [SiPeed Tang Primer 25K](https://wiki.sipeed.com/hardware/en/tang/tang-primer-25k/primer-25k.html) | [`tang_primer_25k_pmod_hdmi`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_25k_pmod_hdmi/) <br/> [`tang_primer_25k_pmod_vga`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_25k_pmod_vga/) <br/> [`tang_primer_25k_pmod_hub75e_led_matrix`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_25k_pmod_hub75e_led_matrix/) <br/> [`tang_primer_25k_pmod_hub75e_led_matrix_bright`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_primer_25k_pmod_hub75e_led_matrix_bright/)       | [Gowin EDA](./docs/GowinEDA.md) |
| Gowin GW2AR-18     | [Sipeed Tang Nano 20K](https://wiki.sipeed.com/hardware/en/tang/tang-nano-20k/nano-20k.html) | [`tang_nano_20k_hdmi_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_20k_hdmi_tm1638/) <br/> [`tang_nano_20k_lcd_800_480_tm1638`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/tang_nano_20k_lcd_800_480_tm1638/) | [Gowin EDA](./docs/GowinEDA.md) |
| Gowin GW5AT-138    | [OrangePi MSOC](http://www.orangepi.cn/html/hardWare/computerAndMicrocontrollers/details/Orange-Pi-MSOC.html) | [orangepi_msoc](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/orangepi_msoc/) | [Gowin EDA](./docs/GowinEDA.md) |
| Lattice ECP5       | [OrangeCrab](https://github.com/orangecrab-fpga/orangecrab-hardware) | [`orangecrab_ecp5_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/orangecrab_ecp5_yosys/) | [Yosys](./docs/Yosys.md)                           |
| Lattice ECP5       | [Karnix](https://github.com/Fabmicro-LLC/Karnix_ASB-254) | [`karnix_ecp5_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/karnix_ecp5_yosys/)   | [Yosys](./docs/Yosys.md)                           |
| Lattice iCE40      | [Lattice iCE40-HX8K](https://www.latticesemi.com/Products/DevelopmentBoardsAndKits/iCE40HX8KBreakoutBoard.aspx) | [`ice40hx8k_evb_yosys`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/ice40hx8k_evb_yosys/) | [Yosys](./docs/Yosys.md)                           |
| Altera Cyclone IV  | Omdazz              | [`omdazz`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/omdazz/) <br/> [`omdazz_pmod_mic3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/omdazz_pmod_mic3/) |  [Intel Quartus Prime Lite](./docs/IntelQuartus.md)                                                    |
| Altera Cyclone IV  | Rzrd                | [`rzrd`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/rzrd/) <br/> [`rzrd_pmod_mic3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/rzrd_pmod_mic3/) | [Intel Quartus Prime Lite](./docs/IntelQuartus.md)                                                   |
| Xilinx Artix-7     | Arty A7             | [`arty_a7_35`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/arty_a7_35/) <br/> [`arty_a7_35_pmod_mic3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/arty_a7_35_pmod_mic3/) <br/> [`arty_a7_100`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/arty_a7_100/) <br/> [`arty_a7_100_pmod_mic3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/arty_a7_100_pmod_mic3/) | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Xilinx Artix-7     | Basys 3             | [`basys3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/basys3/)                         | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Xilinx Artix-7     | Nexys 4             | [`nexys4`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/nexys4/)                         | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Xilinx Artix-7     | Nexys 4 DDR         | [`nexys4_ddr`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/nexys4_ddr/)                 | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Xilinx Artix-7     | Nexys A7            | [`nexys_a7`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/nexys_a7/)                     | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Altera Cyclone IV  | Pisword S6          | [`piswords6`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/piswords6/)                   | [Intel Quartus Prime Lite](./docs/IntelQuartus.md)   |
| Altera Cyclone IV  | Saylinx             | [`saylinx`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/saylinx/) <br/> [`saylinx_pmod_mic3`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/saylinx_pmod_mic3/) |  [Intel Quartus Prime Lite](./docs/IntelQuartus.md) |
| Xilinx Kintex 7    | [QMTech Kintex 7](https://github.com/carlosedp/QMTechBaseBoard) | [`qmtech_kintex_7`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/qmtech_kintex_7/)       | [Vivado](./docs/vivado_installation_guide/readme.md) |
| Xilinx Zynq-7000   | Zybo Z7             | [`zybo_z7`](https://github.com/yuri-panchul/basics-graphics-music/tree/main/boards/zybo_z7/)                       | [Vivado](./docs/vivado_installation_guide/readme.md) |

### დამატებითი აპარატურა

ყველა დაფაზე ყველაფერი არ არის. ამიტომ input-ებისა და output-ების გასაფართოებლად დამატებით დაფებსა და მოწყობილობებს ვიყენებთ. ყველაზე ხშირად ესენია:

* ყველა ვარიანტი: [INMP441](https://aliexpress.com/item/32965793029.html?sku_id=12000046411935883), [MSM261S4030H0](https://aliexpress.com/item/1005004732421731.html) [I2S](https://en.wikipedia.org/wiki/I%C2%B2S) მიკროფონი
* თითქმის ყველა ვარიანტი: [PCM5102A](https://aliexpress.com/item/1005008807353970.html), [PCM5100A](https://aliexpress.com/item/1005009581227956.html), [MAX98357](https://aliexpress.com/item/1005009765862559.html), [UDA1334A](https://aliexpress.com/item/1005008835338473.html) [I2S](https://en.wikipedia.org/wiki/I%C2%B2S) სტერეო აუდიო DAC (ციფრულ-ანალოგური გარდამქმნელი).
  ზოგ დაფას გარე DAC არ სჭირდება, რადგან მასზე უკვე არის (მაგალითად Tang Nano 20K).
* `tm1638` ან `no_tm1638`: [TM1638](https://www.aliexpress.us/item/3256802635508991.html)-ით ან მის გარეშე. TM1638 არის 8-ციფრიანი შვიდსეგმენტიანი ეკრანი 8 ღილაკით (ჩართულია `tm1638` ვარიანტებში)
* `hdmi`: HDMI output-ი თავად დაფაზე
* `lcd_480_272`: [40-პინიანი 480x272 LCD ეკრანი](https://www.adafruit.com/product/1591)
* `lcd_800_480`: [40-პინიანი 800x480 LCD ეკრანი](https://www.adafruit.com/product/1596)
* `yosys`: იგივე აპარატურა, მაგრამ დახურული პროგრამის ნაცვლად ღია [Yosys](https://github.com/YosysHQ/yosys) ხელსაწყოებს იყენებს.


# Verilog-ის ღონისძიებები მსოფლიოში

ეს repository გამოიყენეს შემდეგ ღონისძიებებზე:

[Verilog Meetup at California Polytechnic State University, San Luis Obispo](https://verilog-meetup.com/2025/10/29/calpoly-slo-report/)

![Verilog Meetup at California Polytechnic State University, San Luis Obispo](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2025_calpoly_slo.jpg)

[FPGA Hackathon on EDA Connect conference in Yerevan, Armenia](https://verilog-meetup.com/2025/04/13/armenia-eda-connect/)

![FPGA Hackathon on EDA Connect conference in Yerevan, Armenia](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2025_yerevan_armenia.jpg)

[Verilog Meetup workshop we did at Universidad autónoma de Baja California in Tijuana](https://verilog-meetup.com/2025/02/26/uabc-tijuana-mexico-workshop/)

![Verilog Meetup workshop we did at Universidad autónoma de Baja California in Tijuana](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2025_tijuana_mexico.jpg)

[Hacker Dojo in Mountain View, California in 2024](https://verilog-meetup.com)

![Hacker Dojo in Mountain View, California in 2024](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2024_hacker_dojo.jpg)

[ADA University in Baku, Azerbaijan in 2024](https://verilog-meetup.com/2024/02/28/azerbaijan-2024/)

![ADA University in Baku, Azerbaijan in 2024](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2024_ada_baku.jpg)

[LaLambda 2023 in Tbilisi, Georgia](https://lalambda.school)

![LaLambda 2023 in Tbilisi, Georgia](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2023_lalambda_tbilisi.jpg)

[AUCA & Siemens EDA seminar in Bishkek, Kyrgyzstan in 2022](https://ddvca.com)

![AUCA & Siemens EDA seminar in Bishkek, Kyrgyzstan in 2022](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2022_auca_bishkek.jpg)

[Школа синтеза цифровых схем / The School of Synthesis of the Digital Circuits, 2020](https://engineer.yadro.com/chip-design-school)

![Школа синтеза цифровых схем / The School of Synthesis of the Digital Circuits, 2020](https://github.com/yuri-panchul/basics-graphics-music/blob/main/misc/2023_synthesis_school_russia_belarus.png)

