//
//  schoolRISCV - small RISC-V CPU
//
//  Originally based on Sarah L. Harris MIPS CPU
//  & schoolMIPS project.
//
//  Copyright (c) 2017-2020 Stanislav Zhelnio & Aleksandr Romanov.
//
//  Modified in 2024 by Yuri Panchul & Mike Kuskov
//  for systemverilog-homework project.
//

`include "sr_cpu.svh"

module sr_cpu
(
    input           clk,      // clock
    input           rst,      // reset

    output          im_req,   // ინსტრუქციების მეხსიერების მოთხოვნა
    output  [31:0]  imAddr,   // ინსტრუქციების მეხსიერების მისამართი
    input   [31:0]  imData,   // ინსტრუქციების მეხსიერების მონაცემები
    input           im_drdy,  // ინსტრუქციების მეხსიერების მონაცემები მზადაა

    input   [ 4:0]  regAddr,  // გამართვისთვის: რეგისტრის მისამართი
    output  [31:0]  regData,  // გამართვისთვის: რეგისტრის მონაცემები
    output  [31:0]  memAddr,  // მონაცემების მეხსიერების მისამართი
    output  [31:0]  memData,  // ჩასაწერი მონაცემები
    output          memWrite  // მონაცემების მეხსიერებაში ჩაწერის მოთხოვნა
);
    // მართვის სიგნალები

    wire        aluZero;
    wire        pcSrc;
    wire        regWrite;
    wire        rfUpd;
    wire  [1:0] aluSrc;
    wire        wdSrc;
    wire  [2:0] aluControl;

    // ინსტრუქციის decode-ის სიგნალები

    wire [ 6:0] cmdOp;
    wire [ 4:0] rd;
    wire [ 2:0] cmdF3;
    wire [ 4:0] rs1;
    wire [ 4:0] rs2;
    wire [ 6:0] cmdF7;
    wire [31:0] immI;
    wire [31:0] immS;
    wire [31:0] immB;
    wire [31:0] immU;

    // program counter

    wire [31:0] pc;
    wire [31:0] pcBranch = pc + immB;
    wire [31:0] pcPlus4  = pc + 32'd4;
    wire [31:0] pcNext   = pcSrc ? pcBranch : pcPlus4;

    register_with_we r_pc (clk, rst, im_drdy, pcNext, pc);

    // პროგრამის მეხსიერებასთან წვდომა
    assign imAddr = im_drdy ? (pcNext >> 2) : (pc >> 2);
    assign im_req = im_drdy;

    wire [31:0] instr = imData;

    // ინსტრუქციის decode

    sr_decode id
    (
        .instr      ( instr       ),
        .cmdOp      ( cmdOp       ),
        .rd         ( rd          ),
        .cmdF3      ( cmdF3       ),
        .rs1        ( rs1         ),
        .rs2        ( rs2         ),
        .cmdF7      ( cmdF7       ),
        .immI       ( immI        ),
        .immS       ( immS        ),
        .immB       ( immB        ),
        .immU       ( immU        )
    );

    // register file

    wire [31:0] rd0;
    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] wd3;

    assign rfUpd = regWrite & im_drdy;

    sr_register_file rf
    (
        .clk        ( clk         ),
        .a0         ( regAddr     ),
        .a1         ( rs1         ),
        .a2         ( rs2         ),
        .a3         ( rd          ),
        .rd0        ( rd0         ),
        .rd1        ( rd1         ),
        .rd2        ( rd2         ),
        .wd3        ( wd3         ),
        .we3        ( rfUpd       )
    );

    // alu

    logic [31:0] srcB;
    wire  [31:0] aluResult;

    always_comb
        case (aluSrc)
            `SRC_B_IMM_I: srcB = immI;
            `SRC_B_IMM_S: srcB = immS;
            default:      srcB = rd2;
        endcase

    sr_alu alu
    (
        .srcA       ( rd1         ),
        .srcB       ( srcB        ),
        .oper       ( aluControl  ),
        .zero       ( aluZero     ),
        .result     ( aluResult   )
    );

    assign wd3 = wdSrc ? immU : aluResult;

    // მართვა

    sr_control sm_control
    (
        .cmdOp      ( cmdOp       ),
        .cmdF3      ( cmdF3       ),
        .cmdF7      ( cmdF7       ),
        .aluZero    ( aluZero     ),
        .pcSrc      ( pcSrc       ),
        .regWrite   ( regWrite    ),
        .aluSrc     ( aluSrc      ),
        .wdSrc      ( wdSrc       ),
        .memWrite   ( memWrite    ),
        .aluControl ( aluControl  )
    );

    // გამართვისთვის რეგისტრებთან წვდომა

    assign regData = (regAddr != '0) ? rd0 : pc;

    // მონაცემების მეხსიერებასთან წვდომა

    assign memAddr = aluResult;
    assign memData = rd2;

endmodule
