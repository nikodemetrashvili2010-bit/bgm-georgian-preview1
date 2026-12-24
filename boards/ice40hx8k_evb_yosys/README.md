# Olimex iCE40HX8K-EVB დაფის file-ები

Olimex [iCE40HX8K-EVB](https://www.olimex.com/Products/FPGA/iCE40/iCE40HX8K-EVB/open-source-hardware) ღია დაფაა. მასზე Lattice iCE40 სერიის FPGA-ა, 7680 LUT-ით.

დაფის დაპროგრამება შეიძლება [iceprog](https://github.com/YosysHQ/icestorm/tree/master/iceprog)-ით ან [openFPGALoader](https://github.com/trabucayre/openFPGALoader)-ით. ამისთვის ორი რამ გჭირდებათ: JTAG ადაპტერი, რომელსაც ეს პროგრამები იცნობს, და სწორად მირჩილული კაბელი. ღია პროექტებში ხშირად იყენებენ JTAG ადაპტერებს FTDI ჩიპებით (ძირითადად FT2232). ქვემოთ მოცემულია JTAG კაბელის სქემა, რომლითაც [FTDI FT2232H Mini Module](https://ftdichip.com/products/ft2232h-mini-module/) Olimex iCE40HX8K-EVB დაფას უერთდება. თუ კაბელს ცოტას შეცვლით, მით სხვა დაფების დაპროგრამებაც შეიძლება (მთავარია, TMS, TDI, TDO, TCK და nRST სიგნალები სწორად შეაერთოთ).

## შეერთების სქემა

![FTDI FT2232H Mini Module-ისა და Olimex iCE40HX8K-ის შეერთების სქემა](JTAG_wiring_FT2232H_to_iCE40HX8K-EVB.svg)
