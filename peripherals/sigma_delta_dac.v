//
// PWM DAC
//
// MSBI ყველაზე მაღალი ბიტის ნომერია და არა ბიტების რაოდენობა!
//
// https://github.com/MiSTer-devel/Genesis_MiSTer/blob/master/sys/sigma_delta_dac.v
//

module sigma_delta_dac #(parameter MSBI=7, parameter INV=1'b1)
(
   output reg      DACout, //საშუალო output-ი, რომელიც ანალოგურ დაბალი სიხშირის ფილტრში შედის
   input  [MSBI:0] DACin,  //DAC-ის input-ი (excess 2**MSBI)
   input           CLK,
   input           RESET
);

reg [MSBI+2:0] DeltaAdder; //Delta Adder-ის output-ი
reg [MSBI+2:0] SigmaAdder; //Sigma Adder-ის output-ი
reg [MSBI+2:0] SigmaLatch; //ინახავს Sigma Adder-ის output-ს
reg [MSBI+2:0] DeltaB;     //Delta Adder-ის B input-ი

always @(*) DeltaB = {SigmaLatch[MSBI+2], SigmaLatch[MSBI+2]} << (MSBI+1);
always @(*) DeltaAdder = DACin + DeltaB;
always @(*) SigmaAdder = DeltaAdder + SigmaLatch;

always @(posedge CLK or posedge RESET) begin
   if(RESET) begin
      SigmaLatch <= 1'b1 << (MSBI+1);
      DACout <= INV;
   end else begin
      SigmaLatch <= SigmaAdder;
      DACout <= SigmaLatch[MSBI+2] ^ INV;
   end
end

endmodule
