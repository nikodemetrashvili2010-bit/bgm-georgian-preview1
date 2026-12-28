
### QEMU-ს გაშვება
```bash
#!/usr/bin/env bash
export PATH=$PATH:"/c/Program Files/qemu"

qemu-system-riscv32 \
  -M none,memory-backend=ram0 \
  -object memory-backend-ram,id=ram0,size=8K \
  -cpu rv32,m=false,zawrs=false,zfa=false,a=false,f=false,d=false,c=false,zicsr=true,priv_spec=v1.12.0,mmu=false,pmp=false \
  -bios none \
  -device loader,file=run/final,force-raw=on\
  -nographic \
  -d in_asm,int,guest_errors \
  -D qemu.log \
  -s -S
```

### GDB-ს გაშვება
```bash
#!/usr/bin/env bash

/c/opt/riscv/bin/riscv-none-elf-gdb.exe run/a.out -x qemu.gdb
```
### GDB-ს მთავარი ბრძანებები
- info registers pc - აჩვენებს მიმდინარე program counter-ს (უნდა იყოს 0x200)
- si (stepi) - ასრულებს ზუსტად ერთ assembly ინსტრუქციას. ერთხელ აკრიფეთ si, მერე კი უბრალოდ Enter-ს დააჭირეთ და შემდეგ ინსტრუქციაზე გადახვალთ
- info registers t0 sp - აჩვენებს, რა ჩაიწერა t0 და sp რეგისტრებში დასაწყისში
- p /x $mtvec - აჩვენებს mtvec CSR-ს hex-ში, რომ შევამოწმოთ, მისამართი 0x040 ჩაიწერა თუ არა
- b *0x040 - სვამს breakpoint-ს trap/interrupt handler-ის მისამართზე. თუ თქვენს კოდში შეცდომა ან exception-ი მოხდა, CPU იქ გადავა და GDB პროგრამას მაშინვე გააჩერებს
- c (continue) - აგრძელებს პროგრამას პირველ breakpoint-ამდე, ან სანამ სისტემა არ გაიჭედება.

## GDB-ს პარამეტრები 32-ბიტიანი RISC-V-ისთვის

ეს სკრიპტი GDB-ს 32-ბიტიანი RISC-V-ისთვის ამზადებს, რომელიც QEMU-ზე მუშაობს. ის არქიტექტურას უთითებს, QEMU-ს უერთდება, მთავარ breakpoint-ებს სვამს, ყოველ ნაბიჯზე რეგისტრებს აჩვენებს და პროგრამის საწყის მისამართს აყენებს.

# არქიტექტურა
```tcl
set architecture riscv:rv32
```
# QEMU-ს პორტთან შეერთება
```
target remote localhost:1234
```
# breakpoint-ები პროგრამის დასაწყისში და trap handler-ში
```
b _start
b *0x040
```
# --- რას ვაჩვენებთ ყოველ ნაბიჯზე ---

# მიმდინარე program counter-ი (PC) hex-ში, ყოველ ნაბიჯზე
```
display /x $pc
```
# mtvec-ის მნიშვნელობა (რომ ვნახოთ, როგორ გახდება 0x040)
```
display /x $mtvec
```
# mcause-ის მნიშვნელობა (გამოგადგებათ, თუ exception-ი მოხდა)
```
display /x $mcause

display/i $pc

set $pc = 0x200
```

### GDB-ს მაკრო, რომელიც ტაიმერის interrupt-ს ბაძავს

ეს სკრიპტი GDB-ს ახალ ბრძანებას, `tick`-ს, ამატებს. ის RISC-V პროცესორს მაშინვე Machine Timer Interrupt-ის handler-ში გადაიყვანს, თითქოს ტაიმერის ნამდვილი interrupt-ი (`MTI`) მოხდა.

#### რას აკეთებს კოდი:

*   **`define tick ... end`**
    GDB-ში ახალ ბრძანებას ქმნის, სახელად `tick`.
*   **`set $mepc = $pc`**
    მიმდინარე program counter-ს (`$pc`) `$mepc`-ში (Machine Exception Program Counter) ინახავს. ასე პროცესორმა იცის, სად დაბრუნდეს, როცა interrupt service routine დასრულდება.
*   **`set $mcause = 0x80000007`**
    `$mcause`-ში (Machine Cause) `0x80000007`-ს წერს. RISC-V-ში ეს **Machine Timer Interrupt**-ს ნიშნავს.
*   **`set $pc = $mtvec`**
    program counter-ი (`$pc`) გადაჰყავს მისამართზე, რომელიც `$mtvec`-შია (Machine Trap-Vector Base-Address). იქ თქვენი interrupt handler-ი იწყება.
*   **`stepi`**
    ახალ მისამართზე ზუსტად ერთ assembly ინსტრუქციას ასრულებს. ასე interrupt handler-ში შევდივართ და GDB-ც ახალ მდგომარეობას აჩვენებს.

```
define tick
  set $mepc = $pc
  set $mcause = 0x80000007
  set $pc = $mtvec
  stepi
end
```

### GDB-ს მაკრო `context`

ეს სკრიპტი GDB-ს ახალ ბრძანებას (მაკროს), `context`-ს, ამატებს. ის აჩვენებს მიმდინარე ინსტრუქციას ($pc) და მის წინა და შემდეგ რამდენიმე ინსტრუქციას.

#### რას აკეთებს კოდი:

*   **`define context ... end`**
    GDB-ში ახალ ბრძანებას ქმნის, სახელად `context`. შეგიძლიათ ნებისმიერ დროს აკრიფოთ `context`.
*   **`printf "\n--- [ CONTEXT WINDOW: -2 / +3 ] ---\n"`**
    სათაურს ბეჭდავს, რომ ეს ნაწილი GDB-ს სხვა ტექსტისგან გამოირჩეოდეს.
*   **`x/6i ($pc - 8)`**
    აჩვენებს (`x`) 6 ინსტრუქციას (`i`) მიყოლებით და მიმდინარე program counter-ამდე 8 ბაიტით ადრე იწყებს (`$pc - 8`).
    *   RISC-V-ის ინსტრუქცია ჩვეულებრივ 4 ბაიტია (compressed ინსტრუქცია 2 ბაიტია), ამიტომ ჩანს **2 წინა ინსტრუქცია**, მიმდინარე და **3 შემდეგი**.

```
define context
 printf "\n--- [ CONTEXT WINDOW: -2 / +3 ] ---\n"
 x/6i ($pc - 8)
end
```
### GDB-ს hook-ი, რომელიც ყოველ გაჩერებაზე ეშვება

ეს სკრიპტი GDB-ს ჩაშენებულ hook-ს იყენებს, რომ `context` ყოველ გაჩერებაზე თავისით გაეშვას.

#### რას აკეთებს კოდი:

*   **`define hook-stop ... end`**
    `hook-stop` GDB-ს სპეციალური hook-ია. ამ ბლოკს GDB **ყოველთვის უშვებს, როცა პროგრამა ჩერდება**, მიზეზს მნიშვნელობა არ აქვს.
*   **`context`**
    hook-ის შიგნით ჩვენს მაკროს უშვებს.

#### რისთვის გამოგვადგება:
თითო breakpoint-ზე ბრძანებების ცალკე მიბმა აღარ გჭირდებათ. `context` თავისით გამოჩნდება, როცა CPU **breakpoint**-ზე გაჩერდება, **watchpoint**-ი ამუშავდება ან ერთ ნაბიჯს გააკეთებთ (**`si`** / **`next`**). მერე GDB ისევ თქვენს ბრძანებას ელოდება და შეგიძლიათ ნაბიჯ-ნაბიჯ გააგრძელოთ.

```
define hook-stop
  printf "\n STOPPED AT: "
  frame 0
  context
end
```

### GDB-ს ავტომატური watchpoint-ი

ამ სკრიპტით GDB მეხსიერების ერთ მისამართს ადევნებს თვალს და მის ცვლილებებს ბეჭდავს ისე, რომ პროგრამა აგრძელებს მუშაობას.

#### რას აკეთებს კოდი:

*   **`watch *(char *)0x100000`**
    მისამართ `0x100000`-ზე 1-ბაიტიან (`char`) watchpoint-ს სვამს. GDB ამ მისამართზე ყოველ ჩაწერას დაინახავს.
*   **`commands ... end`**
    აქ წერია ბრძანებები, რომლებსაც GDB watchpoint-ის ამუშავებისას თავისით უშვებს.
*   **`silent`**
    GDB-ს ჩვეულებრივ ტექსტს თიშავს (ხაზების ნომრებს, ძველ და ახალ მნიშვნელობებს), რომ log-ი სუფთა იყოს.
*   **`printf "[PORT STATE CHANGED] ...", *(char *)0x100000`**
    ამ მისამართიდან მიმდინარე ბაიტს კითხულობს და ტერმინალში ბეჭდავს.
*   **`continue`**
    დაბეჭდვის შემდეგ პროგრამას მაშინვე აგრძელებს.

```
watch *(char *)0x100000
commands
  silent
  printf "[PORT STATE CHANGED] Current value is: %d\n", *(char *)0x100000
  continue
end
continue

```

```
define step_until_timer
    set $counter = 0
    while ($counter < 100)
        stepi
        set $counter = $counter + 1
    end
    echo \n[GDB] Timer ID 7...\n
    set $mepc = $pc
    set $mcause = 0x80000007
    set $pc = ($mtvec & ~3) + 28
end
```