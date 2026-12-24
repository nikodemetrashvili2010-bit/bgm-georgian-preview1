#!/bin/bash
GCC=/c/opt/riscv/bin/riscv-none-elf-gcc
OBJ=/c/opt/riscv/bin/riscv-none-elf-objcopy

# ვაწყობთ object file-ს
$GCC -march=rv32i -mabi=ilp32 -nostdlib -c main.s -o main.o

# ლინკის დროს დასაწყისს 0x0-ზე ვაფიქსირებთ. 
# ასე .org 0x200 დასაწყისიდან ზუსტად 512-ე ბაიტზე იქნება.
$GCC -march=rv32i -mabi=ilp32 -nostdlib -Wl,-Ttext=0x0 main.o -o main.elf

# ვქმნით binary file-ს
$OBJ -O binary main.elf main.bin