OUTPUT_ARCH ( riscv  )
ENTRY       ( _start )

# MEMORY ბრძანება ჩვენს script-ში არ გვჭირდება,
# რადგან ცალ-ცალკე ROM და RAM არ გვაქვს,
# section-ები 0-დან იწყება,
# მეხსიერება რომ არ გადაივსოს, ამას კი script-ის ბოლოს
# ASSERT ამოწმებს.

# TODO: MEMORY_SIZE თითო დაფისთვის ცალკე იყოს

PROVIDE (MEMORY_SIZE    = 4K);
PROVIDE (TRAPFRAME_SIZE = 0x100);
PROVIDE (HEAP_SIZE      = 0x100);
PROVIDE (MIN_STACK_SIZE = 0x100);

# TODO შევამოწმოთ, ეს სია სრულია თუ არა

PROVIDE (__TRAP_ACK = 0x040);  # TODO: უკეთესი სახელი მოვუფიქროთ
PROVIDE (__NMI_VEC  = 0x100);
PROVIDE (__DBG_VEC  = 0x140);
PROVIDE (__DEX_VEC  = 0x1c0);
PROVIDE (__RST_BASE = 0x200);

SECTIONS
{
    .text :
    {
        KEEP (* (.text.zero))

        # TODO: იქნებ trap ack ჩვეულებრივ .text-ში ჩავსვათ,
        # რადგან მას mtvec-ით ვაყენებთ

        . = __TRAP_ACK;
        KEEP (* (.text.trap_ack))

        . = __NMI_VEC;
        KEEP (* (.text.nmi_vec))
        . = __DBG_VEC;
        KEEP (* (.text.dbg_vec))
        . = __DEX_VEC;
        KEEP (* (.text.dex_vec))
        . = __RST_BASE;
        KEEP (* (.text.reset))

        * (.text.startup)
        * (.text)
    }

    # მეხსიერებას მისამართ 0-დან და ყველა ცარიელ ადგილს ნულებით ვავსებთ.
    # 0 RISC-V-ში illegal instruction-ია და exception-ს იწვევს.

    = 0

    # TODO: იქნებ ALIGN (8), რომ 64-ბიტიან core-ებსაც მოერგოს

    .rodata : ALIGN (4)
    {
        * (.rodata)
    }

    .data : ALIGN (4)
    {
        * (.data)
    }

    # .sdata და .sbss ერთმანეთის მიყოლებით უნდა იყოს, რომ Linker Relaxation-მა იმუშაოს
    #
    # მაგალითები:
    #
    # https://github.com/bouffalolab/bl_iot_sdk/blob/master/components/platform/soc/bl602/bl602/evb/ld/ram.ld
    # https://github.com/riscv-mcu/GD32VF103_Firmware_Library/blob/master/Firmware/RISCV/env_Eclipse/GD32VF103x4.lds

    .sdata : ALIGN (4)
    {
        __sdata_start = .;
        PROVIDE (__global_pointer$ = . + 0x800);
        * (.sdata)
    }

    .sbss : ALIGN (4)
    {
        __sbss_start = .;
        * (.sbss)
        __sbss_end = .;
    }

    .bss : ALIGN (4)
    {
        * (.bss)
        __bss_end = .;
    }

    ASSERT (__sbss_end - __sdata_start <= 0x1000,
       ".sdata + .sbss exceed 4 KB gp range")

    .heap (NOLOAD) : ALIGN (16)
    {
        __heap_start = .;
        . += HEAP_SIZE;
        __heap_end = .;
    }

    # ALIGN (16) აქედანაა: https://docs.riscv.org/reference/abi/riscv-cc-c-cpp-type-details.html
    # https://riscv.org/wp-content/uploads/2024/12/riscv-calling.pdf აქ stack-ი მსგავსია

    .trapframe (NOLOAD) : ALIGN (16)  # იდეა xv6-დანაა, ეს MIT-ის kernel-ია
    {
        __trapframe_start = .;
        . += TRAPFRAME_SIZE;
        __trapframe_end = .;
    }

    # heap-ი 16-ზეა გასწორებული, რადგან malloc-ის ბიბლიოთეკებს ჩვეულებრივ ასე სჭირდება

    .stack (NOLOAD) : ALIGN (4)
    {
        __stack_bottom = .;
        . = ABSOLUTE (MEMORY_SIZE);
        __stack_top = .;
    }

    /DISCARD/ :
    {
        * (.note.gnu.build-id)
        * (.note.GNU-stack)
        * (.riscv.attributes)
        * (.comment)
    }

    ASSERT ((__stack_top - __stack_bottom) >= MIN_STACK_SIZE,
        "Not enough space for the stack: consider increasing MEMORY_SIZE or decreasing MIN_STACK_SIZE")
}
