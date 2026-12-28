// BGM (Basics-Graphics-Music) RR (Round Robin) Threads

#include "csr_masks.h"
#include "bgm_rr_threads.h"
#include "memory_mapped_registers.h"

//----------------------------------------------------------------------------

        .bss
        .balign     4

thread_contexts:
        .space      MAX_THREADS * THREAD_CONTEXT_SIZE

after_thread_contexts:

//----------------------------------------------------------------------------

// GCC-ს ჩვენი ვერსია რატომღაც ".sdata"-ს ვერ ცნობს
// და ".section .sdata" უნდა დავწეროთ.
// "a"-ც (allocatable) ხელით უნდა მივუთითოთ.

        .section    .sdata, "a"
        .balign 4

threads_end_pointer:
        .word       thread_contexts

next_thread_stack_bottom:
        .word       __stack_bottom

//----------------------------------------------------------------------------

        .text

        .balign     4
        .global     rr_thread_define

rr_thread_define:

        lw          t0, %lo (threads_end_pointer) (gp)
        la          t1, after_thread_contexts

        blt         t0, t1, enough_space_for_the_new_thread

rr_thread_define_error_return:

        li          a0, 0  // შეცდომის კოდი
        ret

enough_space_for_the_new_thread:

        // ვამოწმებთ, გვეყოფა თუ არა მეხსიერება thread-ის stack-ისთვის

        lw          t2, %lo (next_thread_stack_bottom) (gp)
        addi        t3, t2, THREAD_STACK_SIZE  // thread-ის stack-ის თავი
        la          t4, __stack_top - MAIN_STACK_SIZE
        bgt         t3, t4, rr_thread_define_error_return

        sw          a0, THREAD_CONTEXT_OFFSET_PC (t0)

        // a0-ს context-ის RA-ში ვინახავთ,
        // რომ thread-ი დასრულების შემდეგ
        // ისევ თავიდან დაიწყოს

        sw          a0, THREAD_CONTEXT_OFFSET_RA (t0)

        sw          t3, THREAD_CONTEXT_OFFSET_SP (t0)

        addi        t5, t0, THREAD_CONTEXT_SIZE
        sw          t5, %lo (threads_end_pointer) (gp)

        li          a0, 1
        ret

//----------------------------------------------------------------------------

        .global     rr_threads_start_running_all

rr_threads_start_running_all:

        // thread pointer-ი თავიდან 0-ია.
        // პირველი interrupt-ის შემდეგ tp thread_contexts გახდება.

        li          tp, 0

        li          t1, MASK_32      // ყველა ტიპის interrupt-ს ვრთავთ
        csrw        mie, t1

        li          t2, MSTATUS_MIE  // interrupt-ებს ვრთავთ
        csrs        mstatus, t2

        #if   RISCV_CORE == RISCV_CORE_APS
                // ტაიმერის დაყენება
                la  t3, APS_PLATFORM_TIMER_BASE_ADDR
                li  t4, 10000000               // ტაიმერის დაყოვნება 1 წამია
                li  t5, APS_TIMER_MODE_FOREVER // ტაიმერი interrupt-ებს
                                               // გაუჩერებლად ქმნის
                sw  t4, APS_PLATFORM_TIMER_DELAY_LOW_BITS_OFFSET(t3)
                sw  t5, APS_PLATFORM_TIMER_MODE_OFFSET(t3)
        #endif
        ret

//----------------------------------------------------------------------------

        .section    .text.trap_ack
        .global     trap_ack

trap_ack:

        csrrw       t6, mscratch, t6   // ვიღებთ trap frame pointer-ს, ვინახავთ t6-ს
        sw          t0, (t6)           // ვინახავთ t0-ს

        //--------------------------------------------------------------------
        // ვამოწმებთ, interrupt-ია თუ არა

        csrr        t0, mcause         // ვკითხულობთ exception-ის მიზეზს
        bgez        t0, not_interrupt

        //--------------------------------------------------------------------
        // ვამოწმებთ, ტაიმერის interrupt-ია თუ არა

        sw          t1, 1 * WORD_SIZE (t6)     // ვინახავთ t1-ს

        // #define LOCAL_DEBUG
        #ifdef LOCAL_DEBUG

        la          t0, MMIO_LED_ADDR
        lw          t1, (t0)
        neg         t1, t1
        sw          t1, (t0)

        #endif

        li          t1, MCAUSE_EXCCODE_MASK
        and         t0, t0, t1                 // ვტოვებთ მხოლოდ interrupt-ის მიზეზს

        #if   RISCV_CORE == RISCV_CORE_APS
                li  t1, MCAUSE_EXCCODE_APS_PLATFORM_LOCAL_INTERRUPT_8

        #elif RISCV_CORE == RISCV_CORE_YRV

            #if     TIMER_INTERRUPT == TIMER_INTERRUPT_USE_EXTERNAL_INTERRUPT
                li  t1,             MCAUSE_EXCCODE_MACHINE_EXTERNAL_INTERRUPT

            #elif   TIMER_INTERRUPT == TIMER_INTERRUPT_USE_YRV_PLATFORM_LOCAL_INTERRUPT_2
                li  t1,                     MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_2
            #else
                li  t1, MCAUSE_EXCCODE_MACHINE_TIMER_INTERRUPT
            #endif

        #endif

        bne         t0, t1, not_timer_interrupt

        //--------------------------------------------------------------------
        // ვამოწმებთ, ერთზე მეტი thread-ია თუ არა

        sw          t2, 2 * WORD_SIZE (t6)     // ვინახავთ t2-ს
        lw          t0, %lo (threads_end_pointer) (gp)
        la          t1, thread_contexts
        addi        t2, t1, 2 * THREAD_CONTEXT_SIZE

        // TODO: ერთი thread-ის შემთხვევა ცალკე განვიხილოთ

        blt         t0, t2, less_than_two_threads_defined
        j           switch_the_contexts

        //--------------------------------------------------------------------
        // აქ მოვდივართ, თუ thread-ი არ შეიცვალა.

less_than_two_threads_defined:
        lw          t2, 2 * WORD_SIZE (t6)    // ვაბრუნებთ t2-ს
not_timer_interrupt:
        lw          t1, 1 * WORD_SIZE (t6)    // ვაბრუნებთ t1-ს
not_interrupt:
        lw          t0, (t6)                  // ვაბრუნებთ t0-ს

        csrrw       t6, mscratch, t6          // trap frame pointer-ს mscratch-ში
                                              // ვაბრუნებთ, t6-ს კი აღვადგენთ
        mret

//----------------------------------------------------------------------------

        .text

switch_the_contexts:

        // ვამოწმებთ, ეს პირველი context switch-ი ხომ არ არის.
        // პირველ context switch-ამდე thread pointer-ი 0-ია.

        bne         tp, zero, advance_tp

        // ეს პირველი context switch-ია, context-ის შენახვა არ გვჭირდება.
        // thread pointer-ი უნდა დავაყენოთ
        // და program counter-ი აღვადგინოთ.
        // მასში იმ ფუნქციის მისამართი წერია,
        // რომელსაც პირველი thread-ი ასრულებს.
        // program counter-ი restore_context-ში აღდგება.

        la          tp, thread_contexts
        j           restore_context

        //--------------------------------------------------------------------
        // thread pointer-ი შემდეგ thread-ზე გადაგვყავს.
        // თუ threads_end_pointer-მდე მივიდა,
        // ისევ thread_contexts-ზე ვბრუნდებით

advance_tp:

        mv          t2, tp
        addi        tp, tp, THREAD_CONTEXT_SIZE
        bne         tp, t0, tp_is_advanced
        mv          tp, t1  // t1-ში thread_contexts წერია

tp_is_advanced:

        //--------------------------------------------------------------------
        // ახლა t2 წინა/მიმდინარე thread-ია, tp კი შემდეგი.
        // ყველა რეგისტრს წინა thread-ის context-ში ვინახავთ.

        // ვინახავთ რეგისტრებს, რომლებიც trap handler-მა შეცვალა

        lw          t0  , (t6)                // ვაბრუნებთ t0-ს
        sw          t0  , THREAD_CONTEXT_OFFSET_T0     (t2)

        lw          t1  , 1 * WORD_SIZE (t6)  // ვაბრუნებთ t1-ს
        sw          t1  , THREAD_CONTEXT_OFFSET_T1     (t2)

        lw          t0  , 2 * WORD_SIZE (t6)  // შენახულ t2-ს t0-ში ვიღებთ
        sw          t0  , THREAD_CONTEXT_OFFSET_T2     (t2)

        csrr        t1  , mscratch            // შენახულ t6-ს t1-ში ვიღებთ
        sw          t1  , THREAD_CONTEXT_OFFSET_T6     (t2)

        // ვინახავთ რეგისტრებს, რომლებიც trap handler-ს არ შეუცვლია.
        // x0 (zero), x3 (gp) და x4 (tp) რეგისტრებს შენახვა არ სჭირდება.

        // TODO: შესანახად tp გამოვიყენოთ, tp კი მერე შევცვალოთ

        sw          ra  , THREAD_CONTEXT_OFFSET_RA     (t2)
        sw          sp  , THREAD_CONTEXT_OFFSET_SP     (t2)
        sw          s0  , THREAD_CONTEXT_OFFSET_S0_FP  (t2)
        sw          s1  , THREAD_CONTEXT_OFFSET_S1     (t2)
        sw          a0  , THREAD_CONTEXT_OFFSET_A0     (t2)
        sw          a1  , THREAD_CONTEXT_OFFSET_A1     (t2)
        sw          a2  , THREAD_CONTEXT_OFFSET_A2     (t2)
        sw          a3  , THREAD_CONTEXT_OFFSET_A3     (t2)
        sw          a4  , THREAD_CONTEXT_OFFSET_A4     (t2)
        sw          a5  , THREAD_CONTEXT_OFFSET_A5     (t2)
        sw          a6  , THREAD_CONTEXT_OFFSET_A6     (t2)
        sw          a7  , THREAD_CONTEXT_OFFSET_A7     (t2)
        sw          s2  , THREAD_CONTEXT_OFFSET_S2     (t2)
        sw          s3  , THREAD_CONTEXT_OFFSET_S3     (t2)
        sw          s4  , THREAD_CONTEXT_OFFSET_S4     (t2)
        sw          s5  , THREAD_CONTEXT_OFFSET_S5     (t2)
        sw          s6  , THREAD_CONTEXT_OFFSET_S6     (t2)
        sw          s7  , THREAD_CONTEXT_OFFSET_S7     (t2)
        sw          s8  , THREAD_CONTEXT_OFFSET_S8     (t2)
        sw          s9  , THREAD_CONTEXT_OFFSET_S9     (t2)
        sw          s10 , THREAD_CONTEXT_OFFSET_S10    (t2)
        sw          s11 , THREAD_CONTEXT_OFFSET_S11    (t2)
        sw          t3  , THREAD_CONTEXT_OFFSET_T3     (t2)
        sw          t4  , THREAD_CONTEXT_OFFSET_T4     (t2)
        sw          t5  , THREAD_CONTEXT_OFFSET_T5     (t2)

        //--------------------------------------------------------------------
        // ვინახავთ წინა/მიმდინარე thread-ის program counter-ს
        // და ვამზადებთ შემდეგი thread-ის program counter-ს,
        // რომ აღდგეს.

        csrr        t0,   mepc    // program counter-ი interrupt-ამდე
        sw          t0,   THREAD_CONTEXT_OFFSET_PC     (t2)

restore_context:

        csrw        mscratch, t6  // trap frame pointer-ს mscratch-ში ვაბრუნებთ

        lw          t0,   THREAD_CONTEXT_OFFSET_PC     (tp)
        csrw        mepc, t0      // program counter-ი mret-ის შემდეგ

        //--------------------------------------------------------------------
        // შემდეგი thread-ის ყველა რეგისტრს
        // მისივე context-იდან ვაბრუნებთ.
        //
        // x0 (zero), x3 (gp) და x4 (tp) რეგისტრებს აღდგენა არ სჭირდება.

        lw          ra  , THREAD_CONTEXT_OFFSET_RA     (tp)
        lw          sp  , THREAD_CONTEXT_OFFSET_SP     (tp)
        lw          t0  , THREAD_CONTEXT_OFFSET_T0     (tp)
        lw          t1  , THREAD_CONTEXT_OFFSET_T1     (tp)
        lw          t2  , THREAD_CONTEXT_OFFSET_T2     (tp)
        lw          s0  , THREAD_CONTEXT_OFFSET_S0_FP  (tp)
        lw          s1  , THREAD_CONTEXT_OFFSET_S1     (tp)
        lw          a0  , THREAD_CONTEXT_OFFSET_A0     (tp)
        lw          a1  , THREAD_CONTEXT_OFFSET_A1     (tp)
        lw          a2  , THREAD_CONTEXT_OFFSET_A2     (tp)
        lw          a3  , THREAD_CONTEXT_OFFSET_A3     (tp)
        lw          a4  , THREAD_CONTEXT_OFFSET_A4     (tp)
        lw          a5  , THREAD_CONTEXT_OFFSET_A5     (tp)
        lw          a6  , THREAD_CONTEXT_OFFSET_A6     (tp)
        lw          a7  , THREAD_CONTEXT_OFFSET_A7     (tp)
        lw          s2  , THREAD_CONTEXT_OFFSET_S2     (tp)
        lw          s3  , THREAD_CONTEXT_OFFSET_S3     (tp)
        lw          s4  , THREAD_CONTEXT_OFFSET_S4     (tp)
        lw          s5  , THREAD_CONTEXT_OFFSET_S5     (tp)
        lw          s6  , THREAD_CONTEXT_OFFSET_S6     (tp)
        lw          s7  , THREAD_CONTEXT_OFFSET_S7     (tp)
        lw          s8  , THREAD_CONTEXT_OFFSET_S8     (tp)
        lw          s9  , THREAD_CONTEXT_OFFSET_S9     (tp)
        lw          s10 , THREAD_CONTEXT_OFFSET_S10    (tp)
        lw          s11 , THREAD_CONTEXT_OFFSET_S11    (tp)
        lw          t3  , THREAD_CONTEXT_OFFSET_T3     (tp)
        lw          t4  , THREAD_CONTEXT_OFFSET_T4     (tp)
        lw          t5  , THREAD_CONTEXT_OFFSET_T5     (tp)
        lw          t6  , THREAD_CONTEXT_OFFSET_T6     (tp)

        mret
        