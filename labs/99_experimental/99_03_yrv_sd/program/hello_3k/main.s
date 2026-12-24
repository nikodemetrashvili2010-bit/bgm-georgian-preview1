.section .text
.globl _start

_start:
    # 1. კოდი პირველი 512 ბაიტის (0x200) შემდეგ გადაგვაქვს
    # 150 nop * 4 ბაიტი = 600 ბაიტი file-ის დასაწყისიდან.
    .rept 150
    nop
    .endr

    # მისამართების დაყენება (port0 - სეგმენტები, port1 - ციფრები)
    li s0, 0xFFFF0000    
    li s1, 0xFFFF0002    

main_loop:
    # --- სიმბოლო 'H' (ციფრი 3) ---
    li t1, 0x8           
    sh t1, 0(s1)         # ციფრი ავირჩიეთ
    .rept 100            # ველოდებით, სანამ SPI ციფრის არჩევას მორჩება
    nop
    .endr
    li t2, 0b00110111    
    sh t2, 0(s0)         # სიმბოლო ჩავწერეთ
    .rept 1000           # ანთების მთავარი პაუზა (თუ ციმციმებს, გაზარდეთ)
    nop
    .endr

    # --- სიმბოლო 'E' (ციფრი 2) ---
    li t1, 0x4           
    sh t1, 0(s1)
    .rept 100
    nop
    .endr
    li t2, 0b01001111    
    sh t2, 0(s0)
    .rept 1000
    nop
    .endr

    # --- სიმბოლო 'L' (ციფრი 1) ---
    li t1, 0x2           
    sh t1, 0(s1)
    .rept 100
    nop
    .endr
    li t2, 0b00001110    
    sh t2, 0(s0)
    .rept 1000
    nop
    .endr

    # --- სიმბოლო 'O' (ციფრი 0) ---
    li t1, 0x1           
    sh t1, 0(s1)
    .rept 100
    nop
    .endr
    li t2, 0b01111110    
    sh t2, 0(s0)
    .rept 1000
    nop
    .endr

    # მთავარი ციკლის თავში ვბრუნდებით
    j main_loop