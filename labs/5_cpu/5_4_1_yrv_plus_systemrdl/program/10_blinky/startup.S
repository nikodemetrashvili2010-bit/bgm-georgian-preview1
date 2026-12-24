#include "csr_masks.h"
#include "memory_mapped_registers.h"

//----------------------------------------------------------------------------
// ეს section-ი მისამართების სივრცის დასაწყისში
// საჭიროა QEMU-სთვის და ზოგი core-სთვის,
// რომელსაც reset მისამართ 0-ზე აქვს.
//
// "__" საჭიროა, თუ მომხმარებელს reset-ის
// C ფუნქციად დაწერა უნდა: "_RST_BASE".

        .section    .text.zero

        j           __RST_BASE

//----------------------------------------------------------------------------
// NMI trap-ის, DBG-ის და DEX-ის handler-ები

        .section    .text.nmi_vec
        mret

        .section    .text.dbg_vec
        dret

        .section    .text.dex_vec
        dret

//----------------------------------------------------------------------------
// reset handler-ი

        .section    .text.reset
        .global     _start
_start:

        //--------------------------------------------------------------------
        // ყველა interrupt-ის გამორთვა

        //csrc    mstatus, MSTATUS_MIE

        //--------------------------------------------------------------------
        // global pointer-ის დაყენება. ნახეთ:
        //
        // https://sourceware.org/binutils/docs/as/RISC_002dV_002dDirectives.html
        // https://github.com/riscvarchive/riscv-newlib/blob/riscv-newlib-3.2.0/libgloss/riscv/crt0.S
        // https://twilco.github.io/riscv-from-scratch/2019/04/27/riscv-from-scratch-2.html

        // TODO: შევამოწმოთ, რა მოხდება, თუ .option-ს ამოვიღებთ
        .option push     // ვინახავთ assembler-ის მიმდინარე option-ებს.
        .option norelax  // linker relaxation-ს ვთიშავთ, რომ GP-ის დაყენებას არ შეეხოს.

        la          gp, __global_pointer$

        .option pop      // ვაბრუნებთ assembler-ის შენახულ option-ებს.

        //--------------------------------------------------------------------
        // __TRAP_ACK, როგორც interrupt service routine

        la          t0, __TRAP_ACK
        csrw        mtvec, t0

        //--------------------------------------------------------------------
        // interrupt handler-ის stack-ს ვამზადებთ.
        // ასეთ stack-ს "trap frame" ჰქვია,
        // კოდში კი "trapframe" წერია.

        la          t0, __trapframe_start
        csrw        mscratch, t0

        //--------------------------------------------------------------------
        // sbss და bss section-ებს ნულებით ვავსებთ. ნახეთ:
        //
        // https://eseo-tech.github.io/emulsiV/doc/
        // https://github.com/riscv-mcu/GD32VF103_Firmware_Library/blob/master/Firmware/RISCV/env_Eclipse/start.S

        // ვთვლით, რომ სიმბოლოები __sbss_start და __bss_end
        // linker script-შია განსაზღვრული

        la          t0, __sbss_start
        la          t1, __bss_end

        // ვამოწმებთ, bss section-ები ცარიელი ხომ არ არის (თუ t0 >= t1, ციკლს საერთოდ გამოვტოვებთ)
        bgeu        t0, t1, bss_clr_done

bss_clr:

        sw          zero, (t0)
        addi        t0, t0, 4
        bltu        t0, t1, bss_clr

bss_clr_done:

        //--------------------------------------------------------------------
        // stack-ის დაყენება.
        //
        // debugger-ს ვეუბნებით, რომ call stack-ი აქ იწყება
        // და ზემოთ აღარავინაა.
        // ნახეთ https://sourceware.org/binutils/docs/as/CFI-directives.html

        .cfi_startproc
        .cfi_undefined ra

        la          sp, __stack_top

        // frame pointer-ი fp/s0 თავიდან stack-ის თავს უჩვენებს.
        // C-ზე დაწერილ პროგრამას frame pointer-ი ჩვეულებრივ არ სჭირდება,
        // თუ debugger-ს არ იყენებთ.
        //
        // option-ები ნახეთ GCC-ის დოკუმენტაციაში:
        // -g -O2/3 -fomit-frame-pointer -fno-omit-frame-pointer

        mv          fp, sp

        jal         main

        .cfi_endproc

        j           _start
