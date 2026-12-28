## როგორ პოულობს სკრიპტი საჭირო toolchain-ს:

იური პანჩული
2023.09.14

საერთო შენიშვნა. ჩვეულებრივ მომხმარებელს .bashrc-ის ან Windows-ის environment variable-ების შეცვლა არ უნდა უხდებოდეს. უმეტესად სკრიპტმა თვითონ უნდა იპოვოს ადგილი, სადაც installer-მა toolchain-ი დააყენა.

### I. Intel FPGA / Altera

1. თუ quartus PATH-შია, ყველაფერი დაყენებულად ითვლება.

2. თუ FPGA < Cyclone IV, folder-ის სახელი (და არა სრული path-ი) "altera"-ა, თუ არა, "intelFPGA_lite".

3. თუ INTEL_FPGA_HOME მითითებულია, "altera"-ს ან "intelFPGA_lite"-ს მასში ვეძებთ.

4. თუ ALTERA_HOME მითითებულია, "altera"-ს ან "intelFPGA_lite"-ს მასში ვეძებთ.

5. თუ QUARTUS_HOME მითითებულია, "altera"-ს ან "intelFPGA_lite"-ს მასში ვეძებთ.

6. Linux: თუ INTEL_FPGA_HOME|ALTERA_HOME|QUARTUS_HOME მითითებული არ არის, altera|intelFPGA_lite-ს $HOME-ში ვეძებთ. $HOME-ში Quartus-ის დაყენება sudo/root უფლებების გარეშეც შეიძლება.

7. Linux: თუ {INTEL_FPGA_HOME|ALTERA_HOME|QUARTUS_HOME|HOME}/{altera|intelFPGA_lite} არ არსებობს, "/opt"-ს ვცდით. /opt-ში Quartus-ის დასაყენებლად sudo/root უფლებებია საჭირო.

8. Windows, Cygwin, MSys ან Git-ის MSys: თუ INTEL_FPGA_HOME|ALTERA_HOME|QUARTUS_HOME მითითებული არ არის, altera|intelFPGA_lite-ს "/c"-ში ვეძებთ (ანუ "C:\"-ში).

9. Windows, Cygwin, MSys ან Git-ის MSys: თუ {INTEL_FPGA_HOME|ALTERA_HOME|QUARTUS_HOME|C:\}/{altera|intelFPGA_lite} არ არსებობს, "/d"-ს ვცდით (ანუ "D:\"-ს).

10. თუ ამ folder-ში (*/{altera|intelFPGA_lite}) რამდენიმე ვერსიაა (მაგალითად, altera/13.0sp2 და altera/13.1, ან intelFPGA_lite/21.1 და intelFPGA_lite/22.1), უახლესს ვიყენებთ და warning-ს ვაჩვენებთ.

11. Linux: PATH-ში quartus-ის "bin" folder-ს ვამატებთ.

12. Windows, Cygwin, MSys ან Git-ის MSys: თუ FPGA < Cyclone IV, PATH-ში "bin" folder-ს ვამატებთ, თუ არა, "bin64"-ს.

13. QUARTUS_ROOTDIR-ს (ამ ცვლადს Quartus იყენებს) ვაძლევთ მნიშვნელობას {INTEL_FPGA_HOME|ALTERA_HOME|QUARTUS_HOME|HOME}/{altera|intelFPGA_lite}/<latest>/quartus.

## Gowin

1. Linux: თუ gw_sh და openFPGALoader ორივე PATH-შია, ყველაფერი დაყენებულად ითვლება.

2. Windows, Cygwin, MSys ან Git-ის MSys: თუ gw_sh და programmer_cli ორივე PATH-შია, ყველაფერი დაყენებულად ითვლება.

3. Linux: თუ /opt/gowin არსებობს, ვთვლით, რომ gw_sh და gw_ide არის /opt/gowin/IDE/bin-ში. /opt-ში Gowin-ის დასაყენებლად sudo/root უფლებებია საჭირო.

4. Linux: თუ $HOME/gowin არსებობს, ვთვლით, რომ gw_sh და gw_ide არის $HOME/gowin/IDE/bin-ში. $HOME-ში Gowin-ის დაყენება sudo/root უფლებების გარეშეც შეიძლება.

TODO: იქნებ /opt-ისა და $HOME-ის თანმიმდევრობა შევცვალოთ.

5. Linux: თუ Gowin არც /opt/gowin-შია და არც $HOME/gowin-ში, ეს error-ია.

6. Windows, Cygwin, MSys ან Git-ის MSys: თუ GOWIN_HOME მითითებულია, ვთვლით, რომ ეს file-ები არსებობს და ყველაფერი დაყენებულია:

    * $GOWIN_HOME/IDE/bin/gw_sh
    * $GOWIN_HOME/IDE/bin/gw_ide
    * $GOWIN_HOME/Programmer/bin/programmer_cli

TODO: GOWIN_HOME აქ სხვა რამეს ნიშნავს, ვიდრე ALTERA_HOME. ის XILINX_VIVADO-ს ჰგავს.

7. Windows, Cygwin, MSys ან Git-ის MSys: Gowin-ის უახლეს ვერსიას /c/Gowin-ში ვეძებთ. მერე GOWIN_HOME=/c/Gowin/<latest>.

TODO: ეს Linux-ს, Altera-ს და Xilinx-ს არ ემთხვევა. გადასახედია.

## Xilinx

1. თუ `XILINX_VIVADO` უთითებს folder-ს, რომელშიც `bin` არის, ამ `bin`-ს `PATH`-ს ვამატებთ და ყველაფერი დაყენებულად ითვლება. თუ არა, მაგრამ `vivado` უკვე `PATH`-შია, ესეც საკმარისია.

2. თუ `XILINX_HOME` მითითებულია, პირველად მასში ვეძებთ.

3. ამის შემდეგ Linux-ზე ვეძებთ `$HOME`-ში, `/opt`-ში და `/tools`-ში, ამ თანმიმდევრობით. Cygwin/MSYS-ზე კი `/c`-ში, `/d`-ში და `/e`-ში. ეს Windows-ის `C:\`, `D:\` და `E:\` დისკებია.

4. თითო ადგილას ვეძებთ ორნაირ path-ს: `<parent>/<vendor>/Vivado/<version>` და `<parent>/<vendor>/<version>/Vivado`, სადაც `<vendor>` არის `Xilinx`, `AMD` ან `AMDDesignTools`. ვერსიის folder-ის სახელი ციფრით უნდა იწყებოდეს და შიგნით `bin` უნდა იყოს. symlink-იც მუშაობს, ისეთ სახელებს კი, როგორიცაა `backup`, არ ვითვალისწინებთ.

5. ვიყენებთ პირველ ადგილს, სადაც Vivado ვიპოვეთ. იქიდან უახლეს ვერსიას ვირჩევთ, მწარმოებელს მნიშვნელობა არ აქვს. ვერსიებს `sort -V` ალაგებს, ამიტომ `2026.10` `2026.2`-ზე ახალია. თუ ვერსიები ტოლია, path-ებს ვადარებთ (C locale) და ანბანით ბოლოს ვიღებთ.

   ჯერ `/usr/bin/sort`-ს ვცდით, მერე `/bin/sort`-ს, მერე `PATH`-ის `sort`-ს და ვამოწმებთ, ვერსიების დალაგება შეუძლია თუ არა. ასე Windows-ის `sort.exe` არ შეგვხვდება. თუ Unix-ის sort-ი ვერ ვიპოვეთ, Windows-ზე სკრიპტი warning-ს აჩვენებს და `PATH`-ის `sort`-ს option-ების გარეშე იყენებს. მან შეიძლება სხვანაირად დაალაგოს და ძველი ვერსია აირჩიოს. ასეთ დროს `XILINX_VIVADO` ხელით მიუთითეთ. თუ დალაგება საერთოდ ვერ მოხერხდა, ეს ისევ error-ია.

მაგალითად, თუ `$HOME` არის `/home/verilog`, სკრიპტი თვითონ იპოვის `/home/verilog/AMD/2026.1/Vivado`-ს. თუ მისი პირდაპირ არჩევა გინდათ, დააყენეთ `XILINX_VIVADO=/home/verilog/AMD/2026.1/Vivado`, თუ გინდათ, რომ მის გარე folder-ში მოძებნოს, მაშინ `XILINX_HOME=/home/verilog`.
