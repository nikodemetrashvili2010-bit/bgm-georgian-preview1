# როგორ დავაყენოთ Vivado, რომ Basics-Graphics-Music-ის SystemVerilog მაგალითები გავუშვათ

ბევრ სტუდენტს სწავლიდან სამუშაოზე გადასვლა უჭირს. უნივერსიტეტი კარგ თეორიულ საფუძველს იძლევა, მაგრამ ინდუსტრიაში სამუშაოდ პრაქტიკაც საჭიროა.

სწორედ ამისთვის არის [Basics-Graphics-Music](https://github.com/yuri-panchul/basics-graphics-music/tree/main). აქ SystemVerilog-ის ბევრი მაგალითია, რომლებიც სტუდენტებს და დამწყებ ინჟინრებს თეორიული ცოდნის პრაქტიკაში გამოყენებაში ეხმარება.

თუ ამ მაგალითებს გაივლით, უკეთ გაიგებთ, როგორ იყენებენ SystemVerilog-ს სამუშაოზე, და რთულ ამოცანებსაც უფრო ადვილად ამოხსნით.

## ჩამოტვირთეთ Vivado

გახსენით Xilinx-ის [ჩამოტვირთვის გვერდი](https://www.xilinx.com/support/download.html?_ga=2.260602445.115923376.1607278706-574785482.1605024210) და აირჩიეთ Xilinx Unified Installer 2022.2: Linux Self Extracting Web Installer. გაიხსნება login გვერდი. შედით თქვენი Xilinx ანგარიშით და file-ი ჩამოტვირთეთ.

### გაუშვით installer-ი

- ჯერ installer-ს გაშვების უფლება მიეცით:
```
$ chmod +x Xilinx_Unified_2022.2_1014_8888_Lin64.bin
```
- მერე root უფლებებით გაუშვით:
```
$ sudo ./Xilinx_Unified_2022.2_1014_8888_Lin64.bin
```
installer-ი ახალ ფანჯარაში გაიხსნება.

## Vivado-ს installer-ი

პირველ ფანჯარაში წერია, ოპერაციული სისტემის რომელი ვერსიებია მხარდაჭერილი.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui1.png">
</p>


დააჭირეთ Next-ს. შემდეგ ფანჯარაში იგივე ანგარიშით შედით, რომლითაც Xilinx-ის საიტზე შეხვედით და Vivado ჩამოტვირთეთ.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui2.png">
</p>


პროდუქტის ფანჯარაში აირჩიეთ *Vivado* და გააგრძელეთ.
<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui3.png">
</p>

აირჩიეთ Vivado ML Standard edition. [Zybo-Z7](https://digilent.com/reference/programmable-logic/zybo-z7/start) დაფის დასაპროგრამებელი file-ის შესაქმნელად მას ლიცენზია არ სჭირდება.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui4.png">
</p>



Zybo-Z7 ორნაირია: Z7-10 და Z7-20. პირველზე [Zynq-7000 SoC](https://www.amd.com/en/products/adaptive-socs-and-fpgas/soc/zynq-7000.html) XC7Z010-ია, მეორეზე კი XC7Z020. [UG973](https://www.xilinx.com/support/documents/sw_manuals/xilinx2022_2/ug973-vivado-release-notes-install-license.pdf)-ის პირველი ცხრილის მიხედვით, Vivado ML Standard Edition ორივე ამ FPGA-ს მხარს უჭერს.


თუ მხოლოდ [Zynq-7000 SoC](https://www.amd.com/en/products/adaptive-socs-and-fpgas/soc/zynq-7000.html)-ს აირჩევთ, ნაკლები ადგილი დაგჭირდებათ, როგორც ამ სურათზე ჩანს.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui5.png">
</p>


დაეთანხმეთ ყველა პირობას და გააგრძელეთ.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui6.png">
</p>


დასაყენებელი folder-ი უნდა იყოს */tools/Xilinx*. სურათზე error-ები იმიტომ ჩანს, რომ Vivado იქ უკვე დაყენებულია. თუ პირველად აყენებთ, ეს error-ები არ გექნებათ.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui7.png">
</p>

ბოლოს summary ფანჯარაში დააჭირეთ Install-ს. იქ უნდა ჩანდეს folder-ი, რომელიც თქვენ აირჩიეთ.

<p align="center">
<img
    max-width: 100%
    max-height: 300px
    display: block
    src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/installer_gui8.png">
</p>

## დააყენეთ კაბელის დრაივერები

დაყენების შემდეგ ამ ბრძანებით შეამოწმეთ, არის თუ არა კაბელის დრაივერები:

```
ls -la /etc/udev/rules.d
```
უნდა გამოჩნდეს ეს ორი file-ი:
- 52-digilent-usb.rules
- 52-xilinx-pcusb.rules

თუ ისინი არ ჩანს, გაუშვით *install_drivers* ამ folder-იდან:

<YOUR_XILINX_INSTALL>/data/xicom/cable_drivers/<lin64 ან lin32>/install_script/install_drivers

მაგალითად:
```
/tools/Xilinx/Vivado/2022.2/data/xicom/cable_drivers/lin64/install_script/install_drivers
```
FTDI დრაივერების თავიდან დასაყენებლად გაუშვით *setup_xilinx_ftdi*.

## გაუშვით Vivado

Vivado ტერმინალიდან რომ გაეშვას, *~/.profile*-ში დაამატეთ ეს ხაზი:

```
source /tools/Xilinx/Vivado/2022.2/settings64.sh
```

მერე ტერმინალში აკრიფეთ *vivado* და პროგრამა გაიხსნება.

# Digilent Zybo-Z7

Zynq-7000 Xilinx-ის SoC-ების (System on Chip) ოჯახია. ერთ ჩიპზე არის პროცესორიც (PS, processing system) და პროგრამირებადი ლოგიკაც (PL, programmable logic). ასე FPGA-ს მოქნილობასაც ვიღებთ და ARM Cortex-A9 CPU-საც.

მთავარი მახასიათებლები:

პროცესორი (PS):
- ორბირთვიანი ARM Cortex-A9 CPU, 1 GHz-მდე.
- მეხსიერების ინტერფეისები: DDR3, DDR3L, DDR2 და LPDDR2.
- პერიფერია: USB, Ethernet, SD/SDIO, UART, SPI, I2C და CAN.

პროგრამირებადი ლოგიკა (PL):
- FPGA: 28K-დან 444K-მდე logic cell-ი.
- DSP slice-ები სიგნალების დასამუშავებლად.
- Block RAM: ჩაშენებული მეხსიერება.
- CMT-ები (clock management tiles), რომლებიც clock-ებს ქმნის და ანაწილებს.

სწრაფი კავშირი:
- სწრაფი serial transceiver-ები გიგაბიტიანი ინტერფეისებისთვის.
- AXI, რომელიც PS-სა და PL-ს აკავშირებს.

პროგრამები:
- Vivado Design Suite: აპარატურის და software-ის ერთად დასაპროექტებლად.
- SDK (Software Development Kit): software-ის დასაწერად და გასამართად.


<p align="center">
<img width = 800px height = 800px src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/zybo_z7_20.jpg">
</p>

- [Zynq DataSheet](https://docs.amd.com/v/u/en-US/ds187-XC7Z010-XC7Z020-Data-Sheet)
- [Zybo Reference Manual](https://digilent.com/reference/_media/reference/programmable-logic/zybo-z7/zybo-z7_rm.pdf)

# TM1638: პერიფერია

TM1638 არის ჩიპი, რომელიც Titan Microelectronics-მა შექმნა. ის LED ეკრანს მართავს და ღილაკებს კითხულობს. მარტივია, ამიტომ მოყვარულების პროექტებში ხშირად იყენებენ.


<p align="center">
<img width = 400px height = 350px src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/tm1638-1.jpg">
</p>

### PMOD პორტი

PMOD (Peripheral Module) სტანდარტული კონექტორია, რომლითაც FPGA და მიკროკონტროლერის დაფებს სხვა მოწყობილობებს ვუერთებთ. ის Digilent-მა შექმნა. PMOD-ით დაფას ახალ ფუნქციას რთული შეერთებების გარეშე ვუმატებთ.

<p align="center">
<img  src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/pmod-1.png">
</p>

### PMOD-ის შეერთება

სურათზე PMOD JE-ს პინების სახელები და წარწერებია. TM1638 დაფის PMOD JE-ს უერთდება.


<p align="center">
<img width = 600px height = 500px src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/zybo.png">
</p>


### შესაერთებელი სადენები

დაფის პინებისა და breadboard-ზე ელემენტების შესაერთებლად female-to-male jumper სადენებს ვიყენებთ. ასეთ სადენს ერთ ბოლოში female კონექტორი აქვს, მეორეში კი male.

<p align="center">
<img width = 400px height = 200px src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/wire.jpg">
</p>


## აწყობილი აპარატურა

<p align="center">
<img  src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/hw.jpg">
</p>

## Git

Git კოდის ცვლილებებს ინახავს და გვაჩვენებს, რა და როდის შეიცვალა.

Git-ის მთავარი ბრძანებები ნახეთ აქ: [Git Cheat Sheet](../../git_cheat_sheet.md).

### დააყენეთ Git

გაუშვით ეს ბრძანება

```
sudo apt install git
```
თუ გინდათ შეამოწმოთ, რომ git დაყენდა, გაუშვით:

```
git --version
```

თუ ყველაფერი კარგად არის, git-ის ვერსიას დაინახავთ.

### ჩამოტვირთეთ პროექტი

[Basics-Graphics-Music](https://github.com/yuri-panchul/basics-graphics-music/tree/main)-ში არის სავარჯიშოები, რომლებითაც ციფრული დიზაინის საფუძვლებს ისწავლით. მერე ეკრანებზე გადახვალთ: LED-ები, შვიდსეგმენტიანი ეკრანი და LCD. ბოლოს ხმაც არის, აუდიო კონექტორით. აქედან მოდის სახელიც: Basics-Graphics-Music.

## გავუშვათ დიზაინი Zybo-Z7-ზე

როგორ ჩავტვირთოთ დიზაინი FPGA-ში, მარტივი ორობითი მთვლელის მაგალითზე ვნახოთ.

1. basics-graphics-music folder-ში გაუშვით *check_setup_and_choose_fpga_board.bash* და აირჩიეთ დაფა. გამოჩნდება დაფების სია. აკრიფეთ Zybo-Z7-ის ნომერი (სურათზე ის 62-ია, თქვენთან შეიძლება სხვა იყოს) და დააჭირეთ Enter-ს.

<p align="center">
<img  src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/board_sel.png">
</p>


2. *cd* ბრძანებით გადადით საჭირო folder-ში.

    ```
    cd basics-graphics-music/labs/1_basics/1_06_binary_counter
    ```
3. გაუშვით *03_synthesize_for_fpga.bash*, რომ Zybo-Z7-ის bitstream-ი შეიქმნას.

    შენიშვნა: სკრიპტის გაშვებამდე დაფა ჩართეთ.

4. როცა bitstream-ი მზად იქნება, Vivado დაფას იპოვის, დააპროგრამებს და კავშირს დახურავს.

<p align="center">
<img  src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/log.png">
</p>



   როცა log-ში ამ ხაზებს დაინახავთ, დაფა უნდა მუშაობდეს ისე, როგორც ვიდეოზეა. იქ ორობითი მთვლელი ჩანს.

<p align="center">
<img  src="https://github.com/yuri-panchul/basics-graphics-music/blob/main/docs/vivado_installation_guide/demo.gif">
</p>

შენიშვნა: TM1638-ზე რომ რამე გამოჩნდეს, დაფის DIP გადამრთველი (SW3) 0-ზე უნდა იყოს.
