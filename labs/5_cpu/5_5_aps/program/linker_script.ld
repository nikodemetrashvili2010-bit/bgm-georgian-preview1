OUTPUT_ARCH ( riscv  )
ENTRY       ( _start )

# TODO: MEMORY_SIZE თითო დაფისთვის ცალკე იყოს

PROVIDE (MEMORY_SIZE    = 2K);
PROVIDE (TRAPFRAME_SIZE = 0x100);
PROVIDE (HEAP_SIZE      = 0x100);
PROVIDE (MIN_STACK_SIZE = 0x100);

# TODO შევამოწმოთ, ეს სია სრულია თუ არა

PROVIDE (__TRAP_ACK = 0x040);  # TODO: უკეთესი სახელი მოვუფიქროთ
PROVIDE (__NMI_VEC  = 0x100);
PROVIDE (__DBG_VEC  = 0x140);
PROVIDE (__DEX_VEC  = 0x1c0);
PROVIDE (__RST_BASE = 0x200);

MEMORY
{
  instr_mem (x) : ORIGIN = 0x00000000, LENGTH = MEMORY_SIZE
  data_mem (!x) : ORIGIN = 0x00000000, LENGTH = MEMORY_SIZE
}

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
    } > instr_mem

    # მეხსიერებას მისამართ 0-დან და ყველა ცარიელ ადგილს ნულებით ვავსებთ.
    # 0 RISC-V-ში illegal instruction-ია და exception-ს იწვევს.

    = 0

    # ------------------------------------------------------------------
    # მონაცემების image
    #
    # VMA: data_mem (RAM), იწყება 0x00000000-დან
    # LMA: 0x00800000
    #
    # .rodata, .data და .sdata ერთად ერთი მთლიანი load image-ია.
    # ------------------------------------------------------------------

    .data_image : AT (0x00800000)
    {
        __data_image_start = .;

        # .rodata

        __rodata_start = .;
        * (.rodata)
        __rodata_end = .;

        # .data

        . = ALIGN (4);
        __data_start = .;
        * (.data)
        __data_end = .;

    # .sdata და .sbss ერთმანეთის მიყოლებით უნდა იყოს, რომ Linker Relaxation-მა იმუშაოს
    #
    # მაგალითები:
    #
    # https://github.com/bouffalolab/bl_iot_sdk/blob/master/components/platform/soc/bl602/bl602/evb/ld/ram.ld
    # https://github.com/riscv-mcu/GD32VF103_Firmware_Library/blob/master/Firmware/RISCV/env_Eclipse/GD32VF103x4.lds

        . = ALIGN (4);
        __sdata_start = .;
        PROVIDE (__global_pointer$ = . + 0x800);
        * (.sdata)
        __sdata_end = .;

        __data_image_end = .;
    } > data_mem

    .sbss : ALIGN (4)
    {
        __sbss_start = .;
        * (.sbss)
        __sbss_end = .;
    } > data_mem

    .bss : ALIGN (4)
    {
        * (.bss)
        __bss_end = .;
    } > data_mem

    ASSERT (__sbss_end - __sdata_start <= 0x1000,
       ".sdata + .sbss exceed 4 KB gp range")

    # heap-ი 16-ზეა გასწორებული, რადგან malloc-ის ბიბლიოთეკებს ჩვეულებრივ ასე სჭირდება

    .heap (NOLOAD) : ALIGN (16)
    {
        __heap_start = .;
        . += HEAP_SIZE;
        __heap_end = .;
    } > data_mem

    # ALIGN (16) აქედანაა: https://docs.riscv.org/reference/abi/riscv-cc-c-cpp-type-details.html
    # https://riscv.org/wp-content/uploads/2024/12/riscv-calling.pdf აქ stack-ი მსგავსია

    .trapframe (NOLOAD) : ALIGN (16) # იდეა xv6-დანაა, ეს MIT-ის kernel-ია
    {
        __trapframe_start = .;
        . += TRAPFRAME_SIZE;
        __trapframe_end = .;
    } > data_mem

    .stack (NOLOAD) : ALIGN (4)
    {
        __stack_bottom = .;
        . = ABSOLUTE (MEMORY_SIZE);
        __stack_top = .;
    } > data_mem

    ASSERT ((__stack_top - __stack_bottom) >= MIN_STACK_SIZE,
        "Not enough space for the stack: consider increasing MEMORY_SIZE or decreasing MIN_STACK_SIZE")

    /DISCARD/ :
    {
        * (.eh_frame)
        * (.eh_frame_hdr)
        * (.note.gnu.build-id)
        * (.note.GNU-stack)
        * (.riscv.attributes)
        * (.comment)
    }
}
