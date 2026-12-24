# li ფსევდოინსტრუქცია

        li      t0, 0x123
        li      t1, 0x12345678
        li      t2, 0x12345000
        li      t3, -0x123

# RISC-V პროგრამა: ფიბონაჩი
#
# Stanislav Zhelnio, 2020
# შეცვალა იური პანჩულმა, 2024

fibonacci:

        mv      a0, zero
        li      t0, 1

loop:   add     t1, a0, t0
        mv      a0, t0
        mv      t0, t1
        beqz    zero, loop

# RISC-V პროგრამა: ფაქტორიალი
# როცა დაგჭირდებათ, მოუხსენით კომენტარი

# factorial:
#
#         li      a0, 1
#         li      t0, 2
#
# loop:   mul     a0, a0, t0
#         addi    t0, t0, 1
#         b       loop
