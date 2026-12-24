# GCC კომპილატორის დაყენება RISC-V არქიტექტურისთვის

რა გჭირდებათ
ოპერაციული სისტემა: Windows
archive file-ი კომპილატორის პროგრამებით (xpack-riscv-none-elf-gcc-15.2.0-1-win32-x64.zip)
დაყენების ინსტრუქცია
RISC-V-ის GCC toolchain-ის დასაყენებლად მიჰყევით ამ ნაბიჯებს:

ნაბიჯი 1: შექმენით folder-ი
გახსენით command prompt (cmd) და გაუშვით ეს ბრძანება. თუ folder-ი C:\opt არ არსებობს, ის ავტომატურად შეიქმნება:

CMD
if not exist "C:\opt\" mkdir "C:\opt"

ნაბიჯი 2: გახსენით archive-ი
PowerShell-ით გახსენით xpack-riscv-none-elf-gcc-15.2.0-1-win32-x64.zip და შიგთავსი C:\opt folder-ში ჩაწერეთ:

CMD
powershell Expand-Archive -Path 'xpack-riscv-none-elf-gcc-15.2.0-1-win32-x64.zip' -DestinationPath 'C:\opt'

მიღებულ folder-ს სახელი შეუცვალეთ და riscv დაარქვით (სრული path უნდა იყოს /c/opt/riscv)

ნაბიჯი 3: დააყენეთ Environment Variables (არასავალდებულო)
კომპილატორი რომ ნებისმიერი folder-იდან გაეშვას, მისი path სისტემის PATH ცვლადს დაუმატეთ:

გახსენით Control Panel > System > Advanced System Settings > Environment Variables.
PATH ცვლადს დაუმატეთ ეს path:
C:\opt\riscv\bin

დასასრული
RISC-V-ის GCC toolchain დაყენებულია და შეგიძლიათ გამოიყენოთ!