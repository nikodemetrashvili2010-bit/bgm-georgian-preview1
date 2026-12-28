module multi_push_pop_fifo
# (
  parameter w = 13,  // FIFO-ს სიგანე
            d = 19,  // FIFO-ს სიღრმე
            n = 2,   // push-ების ან pop-ების მაქსიმალური რაოდენობა
            nw = $clog2 (n + 1)
)
(
  input                        clk,
  input                        rst,
  input  [nw - 1:0]            push,
  input  [n  - 1:0][w - 1:0]   push_data,
  input  [nw - 1:0]            pop,
  output [n  - 1:0][w - 1:0]   pop_data,
  output [nw - 1:0]            can_push,  // რამდენი ელემენტის ჩაწერა (push) შემიძლია
  output [nw - 1:0]            can_pop
);

  // TODO: დასაწერია მთელი მაგალითი
  // testbench-ითა და FPGA demo-თი


  localparam W_PTR = $clog2(d);

  logic [d-1:0]    [w-1:0]     buf_data;
  logic [W_PTR-1:0]            base_h, base_t ;
  logic [n-1:0]    [W_PTR-1:0] index_h, index_t;
  logic                        h_t, h_h;
  logic [W_PTR :0]             occupied, vacant;

  logic [nw - 1:0]             i_can_push;              // დროებითი, QuestaSim-ისთვის
  logic [n  - 1:0][w - 1:0]    i_pop_data;                    // დროებითი, QuestaSim-ისთვის
  logic [nw - 1:0]             i_can_pop, step_h, step_t;

//----------- push -----------------------------------------------------
  always_ff @ (posedge clk)
    if (rst) begin
      base_h <= '0;
      h_h    <= '0;
    end
    else begin
      for (int i = 0; i < n; i = i + 1)
        if ( i < step_h) buf_data[index_h[i]] <= push_data[i];          // push: ვწერთ იმდენს, რამდენიც გვთხოვეს, მაგრამ არა იმაზე მეტს, რაც შეგვიძლია
    if ((base_h + step_h) > d) begin                                  // pointer-ი იმდენით გადაგვაქვს, რამდენი ელემენტიც ჩავწერეთ
          base_h <= W_PTR'(base_h + step_h - d);
          h_h <= ~h_h;                                                  // საზღვარი გადავკვეთეთ და MSB შევცვალეთ
    end
    else
      base_h <= base_h + step_h;
    end

  always_comb begin
    for (int i = 0; i < n; i = i + 1)                                      // push-ის ინდექსის გამოთვლა
      if ((base_h+i) < d)   index_h[i] = W_PTR'(base_h + i);
      else  index_h[i] = W_PTR'(base_h + i - d );
    end

  always_comb begin
    vacant = (h_t == h_h)?W_PTR'(d - base_h + base_t):W_PTR'(base_t - base_h);
    i_can_push = (vacant > n)?(nw)'(n):(nw)'(vacant);
    step_h = (i_can_push > push)?push:can_push;                // რამდენით გადავიდეთ? რამდენსაც გვთხოვენ თუ რამდენიც შეგვიძლია?
  end

  assign can_push = i_can_push;

 //----------- pop -----------------------------------------------

  assign occupied = W_PTR'(d - vacant);

  always_ff @(posedge clk)
    if (rst) begin
      base_t <= '0;
      h_t    <= '0;
    end
    else begin
      if ((base_t + step_t) > d) begin
        base_t <= (W_PTR)'(base_t - d + step_t);                           // შემდეგი tail-ი
        h_t    <= ~h_t;
      end
      else base_t <= (W_PTR)'(base_t + step_t);
  end


  always_comb begin
    i_can_pop = (occupied > n )?nw'(n):nw'(occupied);
    step_t = (i_can_pop > pop)?pop:i_can_pop;

    for (int i = 0 ; i < n; i = i + 1)
    if ((base_t+i) < d)   index_t[i] = W_PTR'(base_t + i);                           // tail-ის ინდექსის გამოთვლა
         else  index_t[i] = W_PTR'(base_t + i - d);

    for (int i = 0; i < n; i = i + 1)                                                      //  მონაცემების pop-ი
      if ( i < step_t) i_pop_data[i] = buf_data[index_t[i]];
      else i_pop_data[i] = '0;

  end

  assign  pop_data = i_pop_data;
  assign  can_pop  = i_can_pop ;

endmodule