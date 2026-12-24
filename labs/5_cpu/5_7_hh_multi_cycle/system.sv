`include "prog_config.svh"

module system
(
    input  logic        clk,
    input  logic        reset,
    output logic [31:0] RAMAddr,
    output logic [31:0] rRAMData,
    output logic [31:0] wRAMData,
    output logic        we
);


   // wire [31:0] imAddr;     // ინსტრუქციების მეხსიერების მისამართი
    //wire [31:0] imData;     // ინსტრუქციების მეხსიერების მონაცემები
    //wire [31:0] wRAMData;   // RAM-ში ჩასაწერი მონაცემები
  //  wire [31:0] rRAMData;   // RAM-იდან წაკითხული მონაცემები
 //   wire [31:0]  Addr;      // RAM-ის მისამართი
    //wire [31:0] ALUResult;  //
    //wire        we;         // მონაცემების მეხსიერებაში ჩაწერის enable
  //  wire [31:0] PC;         //
   // assign imData = rRAMData;


    riscvmulti cpu
    (
        .clk        ( clk       ),
        .reset      ( reset     ),
        .Adr        ( RAMAddr   ),
        .MemWrite   ( we        ),
        .WriteData  ( wRAMData  ),
        .ReadData   ( rRAMData  )
    );

    //------------------------------------------------------------------------


    mem
    ram
    (
        .clk ( clk      ),
        .we  ( we       ),
        .a   ( RAMAddr  ),
        .wd  ( wRAMData ),
        .rd  ( rRAMData )
    );

    //------------------------------------------------------------------------


endmodule
