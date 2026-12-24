# basics-graphics-music-ის FPGA დაფები

55 დაფა, თითო ხაზზე ერთი. Quartus-ის ვერსიები **შემოწმებულია**: ყოველ დაყენებულ ვერსიას ვკითხეთ, შეუძლია თუ არა ზუსტად ამ ჩიპთან მუშაობა. სადაც † წერია, ზღვრის შესამოწმებლად საჭირო ვერსია არ გვქონდა.

შემოწმებული ვერსიები: 13.0sp1, 13.1 და 25.1std (home folder-ში), 21.1 (/opt-ში) და 26.1.1 Pro. Vivado-ს, Gowin EDA-სა და Yosys-ის ვერსიებზე repository-ში არაფერი წერია, ამიტომ ეს ხაზები ავტორის ცოდნას ეყრდნობა.

| FPGA-ს მწარმოებელი | დაფის მწარმოებელი | დაფა | FPGA-ს ოჯახი | toolchain-ი და ვერსიები | TM1638 | გრაფიკა |
| --- | --- | --- | --- | --- | --- | --- |
| Altera | ALINX | alinx_ax301 | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | ALINX | alinx_ax4010 | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | Altera | dk_dev_3c120n | Cyclone III | Quartus 13.1 ან უფრო ძველი | არა | არა |
| Altera | Marsohod | marsohod_mcy112 | Cyclone | Quartus 9.1 SP2; 13.0sp1-დან ლიცენზიაა საჭირო † | არა | არა |
| Altera | Marsohod | marsohod_mcy316 | Cyclone III | Quartus 13.1 ან უფრო ძველი | არა | არა |
| Altera | OMDAZZ | omdazz | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA + LCD |
| Altera | OMDAZZ | omdazz_epm570 | MAX II | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA + LCD |
| Altera | Piswords | piswords6 | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | Terasic | c5gx | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | არა | HDMI/DVI |
| Altera | Terasic | de0 | Cyclone III | Quartus 13.1 ან უფრო ძველი | არა | VGA |
| Altera | Terasic | de0_cv | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | Terasic | de0_nano | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | ყოველთვის | VGA |
| Altera | Terasic | de0_nano_soc | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | ყოველთვის | VGA |
| Altera | Terasic | de1 | Cyclone II | Quartus 13.0sp1 ან უფრო ძველი | არა | VGA |
| Altera | Terasic | de10_lite | MAX 10 | Quartus 14.0.2 ან უფრო ახალი † | ორივენაირად | VGA |
| Altera | Terasic | de10_nano | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | ყოველთვის | HDMI/DVI |
| Altera | Terasic | de1_soc | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | Terasic | de2 | Cyclone II | Quartus 13.0sp1 ან უფრო ძველი | არა | VGA |
| Altera | Terasic | de23_lite | Agilex 3 | Quartus Pro 26.1.1 | არა | HDMI/DVI |
| Altera | Terasic | de25_nano | Agilex 5 | Quartus Pro 26.1.1 | ორივენაირად | HDMI/DVI |
| Altera | Terasic | de2_115 | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | Terasic | terasic_sockit | Cyclone V | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | ZEOWAA | zeowaa | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Altera | უცნობია | emooc_cc | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | არა |
| Altera | უცნობია | rzrd | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA + LCD |
| Altera | უცნობია | saylinx | Cyclone IV E | Quartus 13.0sp1-დან 25.1std-მდე | არა | VGA |
| Gowin | Marsohod | marsohod3gw2 | GW1NR-9 | Gowin EDA, ნებისმიერი ვერსია † | არა | HDMI/DVI |
| Gowin | Sipeed | tang_mega_138k | GW5AST | Gowin EDA, 1.9.9 ან უფრო ახალი † | ყოველთვის | HDMI/DVI + LCD |
| Gowin | Sipeed | tang_mega_138k_pro | GW5AST-138 | Gowin EDA, ნებისმიერი ვერსია † | ყოველთვის | HDMI/DVI + LCD |
| Gowin | Sipeed | tang_nano_20k | GW2AR-18 | Gowin EDA, ნებისმიერი ვერსია † | ყოველთვის | HDMI/DVI + LCD |
| Gowin | Sipeed | tang_nano_4k | GW1NSR-4 | Gowin EDA, ნებისმიერი ვერსია † | ყოველთვის | HDMI/DVI |
| Gowin | Sipeed | tang_nano_9k | GW1NR-9 | Gowin EDA, ნებისმიერი ვერსია; Yosys/OSS † | ყოველთვის | HDMI/DVI + LCD |
| Gowin | Sipeed | tang_primer_20k_dock | GW2A-18C | Gowin EDA, ნებისმიერი ვერსია; Yosys/OSS † | ყოველთვის | HDMI/DVI + LCD |
| Gowin | Sipeed | tang_primer_20k_lite | GW2A-18 | Gowin EDA, ნებისმიერი ვერსია † | ყოველთვის | არა |
| Gowin | Sipeed | tang_primer_25k | GW5A | Gowin EDA, 1.9.9 ან უფრო ახალი † | ყოველთვის | HDMI/DVI + VGA |
| Gowin | Xunlong | orangepi_msoc | GW5AT-138B | Gowin EDA, ნებისმიერი ვერსია † | ყოველთვის | არა |
| Lattice | 1BitSquared | icebreaker | iCE40 | toolchain მითითებული არ არის; Yosys/OSS † | ორივენაირად | HDMI/DVI |
| Lattice | Colorlight | colorlight75b | ECP5 | Yosys/OSS † | ყოველთვის | არა |
| Lattice | Colorlight | colorlightI5 | ECP5 | Yosys/OSS † | ყოველთვის | არა |
| Lattice | Fabmicro | karnix | ECP5 | Yosys/OSS † | ყოველთვის | არა |
| Lattice | Greg Davill | orangecrab | ECP5 | Yosys/OSS † | ყოველთვის | არა |
| Lattice | Olimex | ice40hx8k_evb | iCE40 | Yosys/OSS † | ყოველთვის | VGA |
| Xilinx | ALINX | alinx_ax7035b | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | arty_a7_100 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | arty_a7_35 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | basys3 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | VGA |
| Xilinx | Digilent | cmod_s7 | Spartan-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | eclypse_z7 | Zynq-7000 | Vivado, ნებისმიერი ვერსია † | ყოველთვის | არა |
| Xilinx | MicroPhase | microphase_a7_lite_35t | Artix-7 | Vivado, ნებისმიერი ვერსია † | ყოველთვის | HDMI/DVI |
| Xilinx | Digilent | nexys4 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | VGA |
| Xilinx | Digilent | nexys4_ddr | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | nexys_a7_100 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | nexys_a7_50 | Artix-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | Digilent | zybo_z7 | Zynq-7000 | Vivado, ნებისმიერი ვერსია † | არა | არა |
| Xilinx | QMTech | qmtech_kintex_7 | Kintex-7 | Vivado, ნებისმიერი ვერსია † | არა | არა |

† ეს ზღვარი აქ შემოწმებული არ არის.

## როგორ დადგინდა ვერსიები

* **Agilex 3** - მხოლოდ Pro edition-ზე მუშაობს, უფრო ძველი Pro არ გვქონდა
* **Cyclone** - ყველა დაყენებული ვერსია error 20005-ს აჩვენებს, ლიცენზიაა საჭირო. დაფის პროექტი 9.1 SP2 Web Edition-ით არის შექმნილი
* **Cyclone II** - 13.0sp1-ზე მუშაობს, 13.1-ზე არა
* **Cyclone III** - 13.1-ზე მუშაობს, 21.1-ზე არა
* **Cyclone IV E** - ოთხივე უფასო ვერსიაზე მუშაობს
* **Cyclone V** - ოთხივე უფასო ვერსიაზე მუშაობს
* **MAX 10** - 21.1-ზე და 25.1std-ზე მუშაობს, 13.x-ზე არა. 14.0.2-ის ზღვარი აქ შემოწმებული არ არის
* **MAX II** - ოთხივე უფასო ვერსიაზე მუშაობს

ვერსიები სრულად შემოწმებულია 55 დაფიდან 23-ისთვის.
