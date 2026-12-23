[სარჩევში დაბრუნება](../README.md)

# მარტივი მუსიკის დაკვრა ხმის არხზე
ამ მაგალითში ხმის არხი მარტივ მუსიკას უკრავს.

## მაგალითის აღწერა

აქ დამატებითი მოდულებიცაა, რომლებიც ნოტებს მიყოლებით უკრავს.

### მოდული melody_memory

ამ მოდულში სამი მთვლელია. ისინი მელოდიის მეხსიერებასთან ერთად ხმის არხს ეუბნება, რა და როდის დაუკრას.

პირველი მთვლელი, `quant_cnt`, მელოდიის მეხსიერების ხაზებს ითვლის და მიმდინარე ხაზს აჩვენებს.
ის მაშინ იზრდება, როცა `( bit_cnt_ff >= bits_to_switch )`. როგორც მერე ვნახავთ, ეს ნიშნავს, რომ ნოტის დრო ამოიწურა.

```verilog
    // მიმდინარე quant-ის მართვა
    always_ff @( posedge clk_i ) begin
      if ( rst_i ) begin
        quant_cnt_ff <= 'b0;
      end
      else begin
        if ( bit_cnt_ff >= bits_to_switch ) begin
          quant_cnt_ff <= quant_cnt_ff + 'b1;
        end
        else if ( quant_cnt_ff >= MEMORY_DEPTH ) begin
          quant_cnt_ff <= 'b0;
        end
      end
    end
```


მეორე მთვლელი ითვლის, რამდენ ხანს უნდა ისმოდეს ნოტა. მისი ნაბიჯი 1/8 ნოტაა. ამ მთვლელით ვიგებთ, როდის გადავიდეს `quant_cnt` შემდეგ ხაზზე.

```verilog
    // bit მთვლელის მართვა
    always_ff @( posedge clk_i ) begin
      if ( rst_i ) begin
        bit_cnt_ff <= 'b0;
      end
      else begin
        if ( bit_cnt_ff >= bits_to_switch ) begin
          bit_cnt_ff <= 'b0;
        end
        else if ( tick_cnt_ff >= TPB ) begin
          bit_cnt_ff <= bit_cnt_ff + 'b1;
        end
      end
    end
```

მესამე მთვლელი, `tick_cnt`, clock ციკლებს ითვლის და გვეუბნება, რომ 1/8 ნოტის დრო გავიდა. ამისთვის `TPB` პარამეტრს იყენებს. მუსიკის BPM-იც მოდულის პარამეტრია და შეგიძლიათ შეცვალოთ.

```verilog
    // tick მთვლელის მართვა
    always_ff @( posedge clk_i ) begin
      if ( rst_i ) begin
        tick_cnt_ff <= 'b0;
      end
      else begin
        if ( tick_cnt_ff >= TPB ) begin
          tick_cnt_ff <= 'b0;
        end
        else begin
          tick_cnt_ff <= tick_cnt_ff + 'b1;
        end
      end
    end
```

თვითონ მუსიკის ცხრილი არის `music_imperial_march.svh` file-ში.

- MSB გვეუბნება, ჩართულია თუ არა ამ დროს ხმის გენერატორი.
- შემდეგი 4 ბიტია ხმის ხანგრძლივობა, 1/8 ნოტებში
- მერე წერია დასაკრავი ნოტა
- ბოლო ორი ბიტი ოქტავაა

|ნოტა| მნიშვნელობა |
|-|-|
| C | 0 |
| C# | 1 |
| D | 2 |
| D# | 3 |
| E | 4 |
| F | 5 |
| F# | 6 |
| G | 7 |
| G# | 8 |
| A | 9 |
| A# | 10 |
| B | 11 |


|ოქტავა| მნიშვნელობა |
|-|-|
| მესამე | 0 |
| მეორე | 1 |
| პირველი | 2 |
| მცირე | 3 |



```verilog
always_comb begin
    case(quant_cnt_ff) //  en    1/8   ნოტა  ოქტავა
        'd0: melody_rom = {1'b1, 4'd1, 4'd7, 2'd2};
        'd1: melody_rom = {1'b0, 4'd1, 4'd7, 2'd2};

        'd2: melody_rom = {1'b1, 4'd1, 4'd7, 2'd2};
        'd3: melody_rom = {1'b0, 4'd1, 4'd7, 2'd2};

        'd4: melody_rom = {1'b1, 4'd1, 4'd7, 2'd2};
        'd5: melody_rom = {1'b0, 4'd1, 4'd7, 2'd2};

        'd6: melody_rom = {1'b1, 4'd1, 4'd3, 2'd2};
        'd7: melody_rom = {1'b1, 4'd1, 4'd10, 2'd2};
        'd8: melody_rom = {1'b1, 4'd1, 4'd7, 2'd2};
        'd9: melody_rom = {1'b0, 4'd1, 4'd7, 2'd2};

        'd10: melody_rom = {1'b1, 4'd1, 4'd3, 2'd2};
        'd11: melody_rom = {1'b1, 4'd1, 4'd10, 2'd2};
        'd12: melody_rom = {1'b1, 4'd1, 4'd7, 2'd2};
        'd13: melody_rom = {1'b0, 4'd3, 4'd7, 2'd2};

        'd14: melody_rom = {1'b1, 4'd1, 4'd2, 2'd1};
        'd15: melody_rom = {1'b0, 4'd1, 4'd2, 2'd1};

        'd16: melody_rom = {1'b1, 4'd1, 4'd2, 2'd1};
        'd17: melody_rom = {1'b0, 4'd1, 4'd2, 2'd1};

        'd18: melody_rom = {1'b1, 4'd1, 4'd2, 2'd1};
        'd19: melody_rom = {1'b0, 4'd1, 4'd2, 2'd1};

        'd20: melody_rom = {1'b1, 4'd1, 4'd3, 2'd1};
        'd21: melody_rom = {1'b1, 4'd1, 4'd10, 2'd2};
        'd22: melody_rom = {1'b1, 4'd1, 4'd6, 2'd2};
        'd23: melody_rom = {1'b0, 4'd1, 4'd6, 2'd2};

        'd24: melody_rom = {1'b1, 4'd1, 4'd3, 2'd2};
        'd25: melody_rom = {1'b1, 4'd1, 4'd10, 2'd2};
        'd26: melody_rom = {1'b1, 4'd3, 4'd7, 2'd2};

        'd27: melody_rom = {1'b0, 4'd8, 4'd0, 2'd0};

        default: melody_rom = {1'b0, 4'd1, 4'd0, 2'd0};
    endcase
end
```


`note_freq_mem.sv` file-ში არის ცხრილი, რომლითაც ნოტისა და ოქტავის მიხედვით ხმის გენერატორის `freq` პარამეტრს ვიღებთ.

საინტერესო ფაქტი მუსიკიდან: ერთი ოქტავით გადასვლა ნოტის სიხშირეს ზუსტად 2-ჯერ ცვლის. ამიტომ ციფრულ სქემაში ოქტავისთვის shift-ი საკმარისია:

```verilog
assign freq_o = freq_unshifted >> octave_sel_i;
```