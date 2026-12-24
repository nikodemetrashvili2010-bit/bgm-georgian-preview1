`include "config.svh"

module sw_sb_ctrl(
/*
    ინტერფეისის ეს ნაწილი მოდულს სისტემურ bus-თან აერთებს
*/
  input  logic        clk_i,
  input  logic        rst_i,
  input  logic        req_i,
  input  logic        write_enable_i,
  input  logic [31:0] addr_i,
  input  logic [31:0] write_data_i,  // არ გამოიყენება, დამატებულია,
                                     // რომ სისტემურ bus-ს მოერგოს
  output logic [31:0] read_data_o,
  output logic        ready_o,

/*
    ინტერფეისის ეს ნაწილი პროცესორის core-ს
    interrupt-ის მოთხოვნებს უგზავნის
*/

  output logic        interrupt_request_o,
  input  logic        interrupt_return_i,

/*
    ინტერფეისის ეს ნაწილი მოდულს პერიფერიასთან აერთებს
*/
  input logic [15:0]  sw_i
);
assign ready_o = '1;
logic [15:0] sw;
logic [15:0] sw_prev;

always_ff @(posedge clk_i) begin
    if(rst_i) begin
        sw_prev <= '0;
    end
    else begin
        sw_prev <= sw;
    end
end

always_ff @(posedge clk_i) begin
    if(rst_i) begin
        interrupt_request_o <= '0;
    end
    else if(sw != sw_prev) begin
        interrupt_request_o <= '1;
    end
    else if(interrupt_return_i) begin
        interrupt_request_o <= '0;
    end
end

logic read_req;
assign read_req = req_i & !write_enable_i;

always_ff @(posedge clk_i) begin
    if(rst_i) begin
        read_data_o <= '0;
    end
    else if(read_req && (addr_i == 32'h0)) begin
        read_data_o <= sw;
    end
end

aps_debouncer debouncer_sw[15:0] (
    .*,
    .din_i(sw_i),
    .dout_o(sw)
);

endmodule
