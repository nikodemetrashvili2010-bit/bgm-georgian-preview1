#ifndef CSR_MASKS_H
#define CSR_MASKS_H

//  RISC-V machine-mode-ის interrupt რეგისტრები
//
//  mstatus (Machine Status)        - საერთო მართვა და მდგომარეობის შენახვა
//    - mstatus.MIE       [ 3]      : Global Interrupt Enable (1 = ჩართული, 0 = გამორთული)
//    - mstatus.MPIE      [ 7]      : MIE-ს წინა მნიშვნელობა (trap-ის დროს აქ ინახება)
//    - mstatus.MPP       [12:11]   : წინა Privilege Mode (trap-ის დროს აქ ინახება)
//
//  mie (Machine Interrupt Enable)  - interrupt-ების ცალ-ცალკე ჩართვა და გამორთვა
//    - mie.MSIE          [ 3]      : Machine Software Interrupt Enable
//    - mie.MTIE          [ 7]      : Machine Timer Interrupt Enable
//    - mie.MEIE          [11]      : Machine External Interrupt Enable (პერიფერია)
//
//  mip (Machine Interrupt Pending) - მოსული interrupt-ების flag-ები
//    - mip.MSIP          [ 3]      : Machine Software Interrupt Pending
//    - mip.MTIP          [ 7]      : Machine Timer Interrupt Pending
//    - mip.MEIP          [11]      : Machine External Interrupt Pending
//
//  mcause (Machine Cause)          - აჩვენებს, რატომ მოხდა trap-ი
//    - mcause.EXCCODE    [30: 0]   : მოვლენის კოდი (მაგალითად, 0xB არის External Interrupt)
//    - mcause.INTERRUPT  [31]      : 1 = ასინქრონული Interrupt, 0 = სინქრონული Exception
//
//  mtvec (Machine Trap Vector)     - trap handler-ის მისამართის დაყენება
//    - mtvec.MODE        [ 1: 0]   : 00 = Direct Mode (ერთი მისამართი ყველა trap-ისთვის)
//                                    01 = Vectored Mode (BASE + 4 * EXCCODE)
//    - mtvec.BASE        [31: 2]   : trap handler-ის base მისამართი
//
//  mepc (Machine Exception Program Counter)
//    - ინახავს იმ ინსტრუქციის PC-ს, რომელზეც interrupt-ი მოხდა. 'mret' აქ ბრუნდება.
//
//  mscratch (Machine Scratch)
//    - ცალკე რეგისტრი, რომლითაც CPU-ს რეგისტრებს დროებით ვცვლით და ვინახავთ.

#define MSTATUS_MIE_BIT         3
#define MSTATUS_MPIE_BIT        7

#define MSTATUS_MPP_BIT_LO     11
#define MSTATUS_MPP_BIT_HI     12

#define MIE_MSIE_BIT            3
#define MIE_MTIE_BIT            7
#define MIE_MEIE_BIT           11

#define MIP_MSIP_BIT            3
#define MIP_MTIP_BIT            7
#define MIP_MEIP_BIT           11

#define MCAUSE_EXCCODE_BIT_LO   0
#define MCAUSE_EXCCODE_BIT_HI  30

#define MCAUSE_INTERRUPT_BIT   31

#define MTVEC_MODE_BIT_LO       0
#define MTVEC_MODE_BIT_HI       1

#define MTVEC_BASE_BIT_LO       2
#define MTVEC_BASE_BIT_HI      31

//----------------------------------------------------------------------------

#define MASK_FROM_BIT(b)             (1 << (b))

// აქ 0xffffffff უნდა გამოვიყენოთ და არა ~0,
// რადგან assembler-ისთვის ~0 64-ბიტიანი 0xffffffffffffffff-ია

#define MASK_32                      0xffffffffu
#define MASK_FROM_HI_LO_BIT(hi, lo)  ((0xffffffffu >> (31 - (hi))) & (0xffffffff << (lo)))

// #define MASK_FROM_HI_LO_BIT(hi, lo)  ((MASK_32 >> (31 - (hi))) & (MASK_32 << (lo)))

#define MSTATUS_MIE            MASK_FROM_BIT        ( MSTATUS_MIE_BIT                               )
#define MSTATUS_MPIE           MASK_FROM_BIT        ( MSTATUS_MPIE_BIT                              )
#define MSTATUS_MPP_MASK       MASK_FROM_HI_LO_BIT  ( MSTATUS_MPP_BIT_HI    , MSTATUS_MPP_BIT_LO    )

#define MIE_MSIE               MASK_FROM_BIT        ( MIE_MSIE_BIT                                  )
#define MIE_MTIE               MASK_FROM_BIT        ( MIE_MTIE_BIT                                  )
#define MIE_MEIE               MASK_FROM_BIT        ( MIE_MEIE_BIT                                  )

#define MIP_MSIP               MASK_FROM_BIT        ( MIP_MSIP_BIT                                  )
#define MIP_MTIP               MASK_FROM_BIT        ( MIP_MTIP_BIT                                  )
#define MIP_MEIP               MASK_FROM_BIT        ( MIP_MEIP_BIT                                  )

#define MCAUSE_EXCCODE_MASK    MASK_FROM_HI_LO_BIT  ( MCAUSE_EXCCODE_BIT_HI , MCAUSE_EXCCODE_BIT_LO )
#define MCAUSE_INTERRUPT       MASK_FROM_BIT        ( MCAUSE_INTERRUPT_BIT                          )

#define MTVEC_MODE_MASK        MASK_FROM_HI_LO_BIT  ( MTVEC_MODE_BIT_HI     , MTVEC_MODE_BIT_LO     )
#define MTVEC_BASE_MASK        MASK_FROM_HI_LO_BIT  ( MTVEC_BASE_BIT_HI     , MTVEC_BASE_BIT_LO     )

//----------------------------------------------------------------------------

#define MCAUSE_EXCCODE_MACHINE_TIMER_INTERRUPT          7
#define MCAUSE_EXCCODE_MACHINE_EXTERNAL_INTERRUPT       11

#define MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE          16

#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_0   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  0)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_1   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  1)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_2   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  2)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_3   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  3)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_4   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  4)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_5   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  5)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_6   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  6)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_7   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  7)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_8   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  8)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_9   (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 +  9)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_10  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 10)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_11  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 11)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_12  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 12)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_13  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 13)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_14  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 14)
#define MCAUSE_EXCCODE_YRV_PLATFORM_LOCAL_INTERRUPT_15  (MCAUSE_EXCCODE_PLATFORM_INTERRUPT_BASE + 16 + 15)

#define MCAUSE_EXCCODE_APS_PLATFORM_LOCAL_INTERRUPT_8   0x1000

#endif  // ifndef CSR_MASKS_H
