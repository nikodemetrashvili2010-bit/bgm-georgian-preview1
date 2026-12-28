Basics-graphics-music დამწყებებისთვის
==================================================

ეს მაგალითები [systemverilog-homework](https://github.com/yuri-panchul/systemverilog-homework)-ის ლაბორატორიული მეცადინეობებისთვისაა. ისინი გადატანადი [SystemVerilog](https://en.wikipedia.org/wiki/SystemVerilog)
მაგალითებია FPGA-სა და ASIC-ისთვის.

[FPGA](https://en.wikipedia.org/wiki/Field-programmable_gate_array) (Field Programmable Gate Array) არის ინტეგრირებული სქემა, რომლის დაპროგრამებაც ბევრჯერ შეიძლება.
ის შედგება პროგრამირებადი ლოგიკური ბლოკებისა და მათი შემაერთებელი ხაზებისგან, რომლებიც შეიძლება ისე დააკონფიგურიროთ,
რომ სხვადასხვა ციფრული ფუნქცია შეასრულონ. FPGA-ს ხშირად იყენებენ იქ, სადაც საჭიროა მოქნილობა, სიჩქარე და პარალელური
დამუშავება, მაგალითად ტელეკომუნიკაციაში, ავტომობილებსა და საავიაციო-კოსმოსურ დარგში.

[ASIC](https://en.wikipedia.org/wiki/Application-specific_integrated_circuit) (Application Specific Integrated Circuit) არის ჩიპი, რომელიც ერთი კონკრეტული ამოცანისთვის არის დაპროექტებული,
მაგალითად ტელეკომუნიკაციისთვის ან ავტომობილისთვის.

ეს მაგალითები დამწყებს სწავლას უადვილებს, რადგან:

1. გათავისუფლებთ EDA ხელსაწყოებისა და FPGA მწარმოებლების სირთულეებისა და შეზღუდვებისგან.
2. ავსებს უნივერსიტეტსა და ინდუსტრიას შორის არსებულ სიცარიელეს მიკროარქიტექტურული ამოცანების ამოხსნაში. ეს ამოცანები აუცილებელია ASIC-ის დიზაინში კარიერისთვის და CPU, GPU თუ ქსელური ჩიპების შესაქმნელად.
3. პირველ ნაბიჯებს უადვილებს დამწყებებს და მათ, ვინც სხვა სფეროდან FPGA/ASIC დიზაინზე გადადის.


რა დაგჭირდებათ:

1. Ubuntu 23.10, მას Icarus Verilog 12 მოჰყვება. Linux-ის სხვა ვერსიებიც მუშაობს.
2. git.
3. FPGA დაფა. მაგალითები 30 დაფაზე მუშაობს, რომლებზეც Xilinx-ის, Altera-ს, Gowin-ის და Lattice-ის FPGA-ებია.
   მიზანია, ASIC-ის open-source ხელსაწყოებთანაც თავსებადი იყოს.

FPGA-ს სხვადასხვა მწარმოებლის დაფების სია:

![დაფების სია](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/boards.png)


ნაბიჯი 1: ჩამოტვირთეთ Intel Quartus
-----------------------------

გახსენით [ეს გვერდი](https://www.intel.com/content/www/us/en/software-kit/795187/intel-quartus-prime-lite-edition-design-software-version-23-1-for-linux.html)
და ჩამოტვირთეთ Quartus Lite Edition 23.1. ამ ვერსიით FPGA-ს დასაპროგრამებელი file-ების შესაქმნელად ლიცენზია საჭირო არ არის.

![ჩამოტვირთვის გვერდი](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/0.png)


ნაბიჯი 2: გაუშვით installer-ი
----------------------------

installer-ზე მარჯვენა ღილაკით დააჭირეთ და აირჩიეთ properties.

![მარჯვენა ღილაკი installer-ზე და properties](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/1.png)

მონიშნეთ, რომ ის პროგრამად გაეშვას (executable as program).

![executable as program](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm.png)

აირჩიეთ თქვენი დაფის device-ი, მონიშნეთ, დაეთანხმეთ ლიცენზიას და დააჭირეთ download-ს.

![GUI](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/2.png)

![ჩამოტვირთვა მიდის](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/3.png)

დაყენება დასრულდა

![ჩამოტვირთვა დასრულდა](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/5.png)

ნაბიჯი 3: გაუშვით Quartus
----------------------

ორჯერ დააჭირეთ desktop-ის ხატულას **ან** ტერმინალში გადადით Quartus-ის folder-ში, შემდეგ bin folder-ში და აკრიფეთ

> ./quartus

![GUI](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/8.png)

ნაბიჯი 4: დააყენეთ git
---------------------

გახსენით ტერმინალი და აკრიფეთ

> sudo apt-get install git

ნაბიჯი 5: ჩამოტვირთეთ basics-graphics-music
------------------------------------

ტერმინალში გადადით იქ, სადაც გინდათ, რომ folder-ი შეიქმნას, და ჩამოტვირთეთ GitHub-იდან

> git clone https://github.com/yuri-panchul/basics-graphics-music

ნაბიჯი 6: აირჩიეთ FPGA დაფა
-----------------------------
FPGA დაფა კომპიუტერს USB კაბელით შეუერთეთ

![დაფის შეერთება](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/b0.jpg)

ჩამოტვირთული folder-ი ტერმინალში გახსენით


![CLI](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm0.png) თუ ახალი ვერსია გჭირდებათ, გაუშვით

> git pull

მერე გაუშვით bash სკრიპტი
> ./check_setup_and_choose_fpga_board.bash

აკრიფეთ თქვენი დაფის ნომერი და დააჭირეთ ENTER-ს. აქ DE10-Lite 16-ია, მაგრამ ნომერი შეიძლება სხვა იყოს, ჩამოტვირთულ ვერსიაზეა დამოკიდებული.
ზოგ ძველ დაფას Quartus 23.1-ში მხარდაჭერა აღარ აქვს, მისთვის Quartus-ის უფრო ძველი ვერსია გამოიყენეთ.

![დაფის არჩევა](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm0.png)

როცა გკითხავთ, გინდათ თუ არა Quartus-ის GUI, აირჩიეთ N, რადგან
ჯერ ერთი მაგალითის გაშვება გვინდა. დანარჩენს მერე სცდით.

![CLI-ში არჩევა](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm2.png)

ნაბიჯი 7: გაუშვით shift register-ის მაგალითი
-------------------------------------

გადადით shift register-ის მაგალითის folder-ში

> cd labs/1_basics/1_07_shift_register

![სად არის shift register-ის მაგალითი](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm3.png)

სინთეზი **ტერმინალიდან** ამ სკრიპტით გაუშვით

> ./03_synthesize_for_fpga.bash

![სინთეზის სკრიპტის გაშვება](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm4.png)

სინთეზის დროს შეიქმნება run folder-ი, სადაც FPGA-ს დასაპროგრამებელი file-ებია. მერე იგივე სკრიპტი programmer-ს უშვებს
და ამ file-ებით დაფას აპროგრამებს. თუ სინთეზი **წარმატებით** დასრულდა, ამას დაინახავთ:

![წარმატების შეტყობინება](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/mm5.png)

დარწმუნდით, რომ ყველა გადამრთველი გამორთულია, ანუ ქვემოთაა, რადგან მარცხენა გადამრთველი reset-ია.

![დაფა, რომელზეც გადამრთველები გამორთულია](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/b1.jpg)

ამ სურათზე ჩანს, როგორ მუშაობს shift register-ი.

![register](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/register.png)

დააჭირეთ reset ღილაკს, KEY 0-ს, და ნახეთ, როგორ გადადის 1 ერთი რეგისტრიდან მეორეში. თუ DE10-Lite არ გაქვთ,
reset შეიძლება სხვა ღილაკზე იყოს.

![დაფა reset-ზე დაჭერის შემდეგ](https://github.com/sisaphilip/myconfigs/blob/main/Pictures/b2.jpg)


ამ folder-ში სხვა სკრიპტებიცაა. გაუშვით ის, რომელიც გჭირდებათ



თარიღი: 2024-02-06
