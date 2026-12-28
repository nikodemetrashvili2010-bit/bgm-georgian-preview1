# li ფსევდოინსტრუქცია

        li      t0, 0x2F          ## იტერაციების რაოდენობა
        li      t2, 0x123         ## li ფსევდოინსტრუქციაა
        li      t3, 0x12345678    ## აქ li ორი ნამდვილი ინსტრუქციაა: lui და addi
        li      t4, 0x12345000    ## ორი ნამდვილი ინსტრუქცია: lui და addi
        li      t5, -0x123

# RISC-V პროგრამა: ფიბონაჩი
#
# Stanislav Zhelnio, 2020
# შეცვალა იური პანჩულმა, 2024

init:

        li       t1, 0x1         ## რამდენით ვამცირებთ იტერაციების მთვლელს

        li       a1, 1
        li       a7, 0xffff0020  ## memory-mapped I/O: ციკლების მთვლელის start/stop პორტის მისამართი
                                 ## RARS-ის MMIO მისამართებია 0xffff0000 - 0xffffffe0
                                 ## ორი ნამდვილი ინსტრუქცია
        sw       a1, 0(a7)       ## cycle_cnt start

fibonacci:

        mv      a0, zero
        li      t2, 1

loop:   add     t3, a0, t2
        mv      a0, t2
        mv      t2, t3
        sub     t0, t0, t1
        bnez    t0, loop

        sw       zero, 0(a7)     ## cycle_cnt stop
        nop                      ## nop პროგრამის alignment-ისთვის; mem_ctrl prefetch ყოველ ჯერზე ოთხ ინსტრუქციას იღებს
finish: beqz     zero, finish

# RISC-V პროგრამა: ფაქტორიალი
# როცა დაგჭირდებათ, მოუხსენით კომენტარი

#init:
#        li       t1, 0x1         ## რამდენით ვამცირებთ იტერაციების მთვლელს

#        li       a1, 1
#        li       a7, 0xffff0020  ## memory-mapped I/O: ციკლების მთვლელის start/stop პორტის მისამართი
                                 ## RARS-ის MMIO მისამართებია 0xffff0000 - 0xffffffe0
                                 ## ორი ნამდვილი ინსტრუქცია
#        sw       a1, 0(a7)       ## cycle_cnt start

#factorial:

#        li      a0, 1
#        li      t2, 2

#loop:   mul     a0, a0, t2       ## საჭიროა, რომ CPU-ს mul ინსტრუქცია ჰქონდეს
#        addi    t2, t2, 1
#        sub     t0, t0, t1
#        bnez    t0, loop

#        sw       zero, 0(a7)     ## cycle_cnt stop
#        nop                      ## nop პროგრამის alignment-ისთვის; mem_ctrl prefetch ყოველ ჯერზე ოთხ ინსტრუქციას იღებს
#        nop
#        nop
#        nop
#finish: beqz     zero, finish
