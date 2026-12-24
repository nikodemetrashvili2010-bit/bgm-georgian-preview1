/*
 * schoolRISCV - small RISC-V CPU
 *
 * originally based on Sarah L. Harris MIPS CPU
 *                   & schoolMIPS project
 *
 * Copyright(c) 2017-2020 Stanislav Zhelnio
 *                        Aleksandr Romanov
 */

// ინსტრუქციების fully associative cache

 module sr_icache
 # (
    parameter bit CACHE_EN = 1'b0
 )
 (
    input  logic          clk,         // clock
    input  logic          rst,         // reset
    input  logic          imem_req_i,  // მეხსიერების მოთხოვნა
    input  logic  [31:0]  imAddr,      // ინსტრუქციების მეხსიერების მისამართი
    output logic  [31:0]  imData,      // ინსტრუქციების მეხსიერების მონაცემები
    output logic          im_drdy,
    output logic  [31:0]  ext_addr_o,
    output logic          ext_req_o,
    input  logic          ext_rsp_i,
    input  logic  [127:0] ext_data_i
);

localparam NWAYS = 4;
localparam LINE_SIZE = 128;
localparam TAG_WIDTH  = 32 - $clog2(LINE_SIZE/32);

logic     [NWAYS -1:0] cache_way_en      ;
logic [LINE_SIZE -1:0] cache_data_ff     [NWAYS -1:0];
logic [TAG_WIDTH -1:0] cache_tag_ff      [NWAYS -1:0];
logic   [2*NWAYS -1:0] cache_state_ff    ;
logic   [2*NWAYS -1:0] cache_state_next  ;
logic                  cache_state_en    ;
logic    [NWAYS -1:0]  plru_set          ;
logic    [NWAYS -1:0]  cache_plru        ;
logic    [NWAYS -1:0]  cache_valid       ;
logic    [NWAYS -1:0]  cache_plru_new    ;
logic    [NWAYS -1:0]  cache_valid_new   ;
logic    [NWAYS -1:0]  cache_evict       ;


logic [31:0]           req_addr_ff;
logic                  l1i_req_val_ff;

logic [TAG_WIDTH -1:0] in_tag;
logic            [1:0] cl_offs;
logic [TAG_WIDTH -1:0] in_tag_ff;
logic            [1:0] cl_offs_ff;
logic                  cl_hit;
logic                  cl_hit_ff;
logic [31 :0] hit_data;
logic [31 :0] rsp_data_next;
logic [31 :0] rsp_data_ff;
logic [NWAYS     -1:0] cl_hit_vec;

logic cl_refill_ff;

genvar way_idx;

  // input მონაცემებს ვინახავთ;
  always_ff @(posedge clk)
    if (imem_req_i)
      req_addr_ff <= imAddr;

  always_ff @(posedge clk)
    if (rst)
      l1i_req_val_ff <= '0;
    else
      l1i_req_val_ff <= imem_req_i;

  assign in_tag = imem_req_i ? imAddr[31 -:TAG_WIDTH] : req_addr_ff[31 -:TAG_WIDTH];

  assign cl_offs = imem_req_i ? imAddr[1:0] :req_addr_ff[1:0];

  // Hit/Miss-ის დადგენა და მონაცემების bypass ინტერფეისი
  always_comb begin
    for (integer idx = 0 ; idx < NWAYS; idx = idx + 1)
      cl_hit_vec[idx] = (in_tag == cache_tag_ff[idx]) & cache_state_ff[idx]; // cache_state_ff[NWAYS-1:0] valid ბიტებია
                                                                             // cache_state_ff[NWAYS+:NWAYS] used ბიტებია
  end

  assign cl_hit = (|cl_hit_vec) & CACHE_EN;

  always_comb begin
    hit_data    = '0;
    for (integer idx = 0 ; idx < NWAYS; idx = idx + 1)
      hit_data    |= {32{ cl_hit_vec[idx]}} & cache_data_ff[idx][32*cl_offs +:32];
  end

  assign rsp_data_next = cl_hit ? hit_data : ext_data_i[32*cl_offs +:32];
  always_ff @(posedge clk)
    if (cl_hit | ext_rsp_i)
      rsp_data_ff <= rsp_data_next;

  assign im_drdy = cl_hit_ff | cl_refill_ff;
  assign imData  = rsp_data_ff;

  // მეხსიერების ინტერფეისი
  assign ext_req_o  = ~cl_hit_ff & l1i_req_val_ff;
  assign ext_addr_o = {req_addr_ff[31-:TAG_WIDTH], 2'b0};

  always_ff @(posedge clk)
    if(rst)  begin
      cl_hit_ff    <= 0;
      cl_refill_ff <= 0;
    end else begin
      cl_hit_ff    <= cl_hit;
      cl_refill_ff <= ext_rsp_i;
    end

  // refill-ის ლოგიკა
  assign cache_evict[0] = (NWAYS==1) ? '1 : ( &(cache_valid) ? ~cache_plru[0] : ~cache_valid[0]); // თუ cache სავსეა, used ბიტს ვამოწმებთ

  generate
    for (way_idx = 1; way_idx < NWAYS; way_idx = way_idx + 1) begin : g_vict
      assign cache_evict[way_idx] = &(cache_valid) ? (~cache_plru[way_idx] & &(cache_plru[way_idx -1 : 0])) // თუ [way_idx]-ის used ბიტი 0-ია
                                                                                                           // და სხვა used ბიტები 1-ია,
                                                                                                           // მაშინ cache_evict-ის way_idx ბიტი 1-ია
                                          : (~cache_valid[way_idx] & &(cache_valid[way_idx -1 : 0])); // cache_evict-ის ლოგიკა valid ბიტებისთვის
    end : g_vict
  endgenerate

  assign cache_plru       = cache_state_ff[NWAYS+:NWAYS]; // used ბიტები
  assign cache_valid      = cache_state_ff[NWAYS-1:0];    // valid ბიტები

  assign cache_state_en   = (cl_hit & l1i_req_val_ff ) | ext_rsp_i; // თუ CPU-ს მოთხოვნა cache-შია (hit) ან მეხსიერებამ უპასუხა,
                                                                    // used და valid ბიტებს ვაახლებთ
  assign cache_valid_new  = (cache_valid | ( cache_evict & ~{NWAYS{cl_hit}})); // ჩანაცვლებული cache line-ის valid ბიტებს ვაახლებთ
  assign plru_set         = (cl_hit ? cl_hit_vec : cache_evict);    // თუ cache hit-ია, used-ად ვნიშნავთ hit cache line-ს,
                                                                    // თუ არა, ჩანაცვლებულ cache line-ს
  assign cache_plru_new   = &(cache_plru | plru_set) ? plru_set                  // თუ ყველა used ბიტი 1 ხდება, მხოლოდ ახალს ვიღებთ
                                                      : (cache_plru | plru_set); // თუ არა, ძველს და ახალს ვაერთებთ

  // used და valid ბიტების რეგისტრი
  assign cache_state_next = {cache_plru_new, cache_valid_new};

  always_ff @(posedge clk)
    if(rst)
      cache_state_ff <= '0;
    else if (cache_state_en)
      cache_state_ff <= cache_state_next;

  assign cache_way_en  = cache_evict & {NWAYS{ext_rsp_i}}; // ჩანაცვლებული cache line-ების განახლების enable

  // tag-ებისა და მონაცემების მეხსიერება
  generate
    for (way_idx = 0; way_idx < NWAYS; way_idx = way_idx + 1) begin : g_cache_memories
      always_ff @(posedge clk)
        if (cache_way_en[way_idx]) begin
          cache_data_ff[way_idx] <= ext_data_i;
          cache_tag_ff[way_idx]  <= in_tag;
        end

    end : g_cache_memories
  endgenerate


endmodule
