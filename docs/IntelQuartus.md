# Intel Quartus Prime

_"Intel Quartus Prime Lite Edition"_ უფასო პროგრამაა, რომელიც _Cyclone_, _Arria_ და _MAX_
ოჯახის ჩიპებიან დაფებს სჭირდება.
ის სრულად თავსებადია [Windows](#windows)-თან და [Linux](#linux)-თან.

> macOS-ზე გასაშვებად აღწერილი გზა არ არსებობს, მაგრამ შეგიძლიათ
virtual machine-ი ან Docker-ი სცადოთ. გარანტია არ არის. თუ სცდით,
გაგვიზიარეთ, რა გამოვიდა.

## Windows

**მნიშვნელოვანია:** Intel-ის მიხედვით, დასაყენებლად შეიძლება _30 GB_-მდე თავისუფალი ადგილი დაგჭირდეთ.

1. Intel-ის საიტიდან ჩამოტვირთეთ
   [Intel® **Quartus**® Prime **Lite Edition** Design Software Version **23** for Windows](https://www.intel.com/content/www/us/en/products/details/fpga/development-tools/quartus-prime/resource.html)
   * გირჩევთ აირჩიოთ _"Installer (New!)"_, ასე უფრო სწრაფად დააყენებთ.
     თუ installer-თან დახმარება გჭირდებათ,
     იმავე გვერდზე ნახეთ _"Installer Quick Video"_
2. გაუშვით installer-ი, ის საჭირო package-ებს ჩამოტვირთავს და დააყენებს:
   * აუცილებელია: _"Quartus Prime Lite Edition"_ და თქვენი დაფის _"Device"_ file-ები
   * გირჩევთ: _"Quartus Prime Help"_, _"Questa-Intel"_, _"Quartus Prime Programmer and Tools"_
   * ჩამოტვირთვისა და დაყენების path-ები, როგორც წესი, შეგიძლიათ არ შეცვალოთ.
   * :warning: თუ რომელიმე device-ი ვერ ჩამოიტვირთა (მაგალითად, _"MAX 10"_), ჯერ გამოტოვეთ.
     მერე ხელით დააყენეთ, როგორც
     [პრობლემების მოგვარებაში](#პრობლემების-მოგვარება) წერია.
3. შეამოწმეთ, რომ სამამდე folder-ი გაქვთ: `C:\flexlm`, `C:\intelFPGA` და `C:\intelFPGA_lite`.

უმეტესად სხვა არაფერია საჭირო. როცა შესაბამის დაფას აირჩევთ, სკრიპტი პროგრამას თვითონ იპოვის და დააყენებს პარამეტრებს.

### პრობლემების მოგვარება

#### სინთეზი _Error (20004)_-ით ჩერდება

სინთეზის დროს შეიძლება ასეთი error-ი ნახოთ:

```
Info: *******************************************************************
Info: Running Quartus Prime Shell
Info: Command: quartus_sh --no_banner --flow compile fpga_project
Info: Quartus(args): compile fpga_project
Info: Project Name = C:/Users/user/Documents/basics-graphics-music/labs/1_basics/1_01_and_or_not_xor_de_morgan/run/fpga_project
Info: Revision Name = fpga_project
Info: *******************************************************************
Info: Running Quartus Prime Analysis & Synthesis
    Info: Version 23.1std.1 Build 993 05/14/2024 SC Lite Edition
    Info: Processing started: Sun Sep 15 03:35:49 2024
Info: Command: quartus_map --read_settings_files=on --write_settings_files=off fpga_project -c fpga_project

Error (20004): Your design targets the device family "MAX 10". The specified family is not a valid device family, is not installed, or is not supported in this version of the Quartus Prime software. If you restored a project from an archived version, your project was successfully restored, but you still must specify or install a supported device family.
```

ეს ნიშნავს, რომ device-ის file-ები (მაგალითად, _"MAX 10"_) სწორად არ დაყენდა.
თავიდან, ხელით ასე დააყენეთ:

1. თუ device-ის file-ები უკვე გიყენიათ, წაშალეთ
   1. გახსენით Windows-ის Settings და _"Quartus Prime Lite Edition"_-ის
      uninstaller-ი გაუშვით
   1. აირჩიეთ _"Individual components"_ და მონიშნეთ მხოლოდ device-ის file-ი (მაგალითად, _"MAX 10 FPGA"_).
   1. დააჭირეთ _"Uninstall"_-ს.
1. როგორ დააყენოთ device-ის file-ები, ქვემოთ წერია

#### _Device_-ის რომელიმე file-ი ვერ ჩამოიტვირთა

შეიძლება device-ის file-ის (მაგალითად, _"MAX 10 FPGA"_) ხელით დაყენება დაგჭირდეთ.
ასე გააკეთეთ:

1. Quartus-ის ჩამოტვირთვის გვერდზე (ბმული ზემოთაა) გახსენით _Individual Files_ და
   ჩამოტვირთეთ device-ის file-ი (მაგალითად, _"MAX® 10 FPGA device support"_), მისი ფორმატია `*.qdz`
1. გახსენით _"Quartus (Quartus Prime) Lite Edition"_ და
   მენიუში აირჩიეთ _Tools > Install Devices..._.
   შეიძლება გამოჩნდეს ფანჯარა, რომელიც გთხოვთ, ამის ნაცვლად
   _"Device Installer (Quartus Prime)"_ გაუშვათ. მაშინ
   მის ინსტრუქციას მიჰყევით.
1. installer-ს მიუთითეთ თქვენი `Downloads` folder-ი და მონიშნეთ
   device-ი, რომელიც გინდათ დააყენოთ (მაგალითად, _"MAX 10 FPGA"_).
1. თუ `06_choose_another_fpga_board.bash` უკვე გაშვებული გქონდათ,
   თავიდან გაუშვით, რომ ცვლილებები დაინახოს.


## Linux

_:wrench: TODO: გავაერთიანოთ [beginner-s-guide-to-basics-graphics-music.md](./beginner-s-guide-to-basics-graphics-music.md)-თან_
