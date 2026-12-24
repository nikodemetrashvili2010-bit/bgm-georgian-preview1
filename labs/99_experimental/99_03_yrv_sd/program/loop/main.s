.section .text
.globl _start

_start:
    # 10 ცარიელი ოპერაცია (NOP)
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop

    # უპირობო jump-ი _start label-ზე (პირველ nop-ზე)
    j _start