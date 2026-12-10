# basics-graphics-music in Georgian

Georgian translation of [basics-graphics-music](https://github.com/yuri-panchul/basics-graphics-music) by Yuri Panchul, work in progress (`labs/1_basics` and `labs/2_graphics`).

* [README_ka.md](./README_ka.md) - the main README in Georgian
* [labs/1_basics/1_01_and_or_not_xor_de_morgan](./labs/1_basics/1_01_and_or_not_xor_de_morgan/) - lab 1.01 with Georgian comments
* [labs/1_basics/1_02_mux](./labs/1_basics/1_02_mux/) - lab 1.02, the same way
* [labs/1_basics/1_03_decoder](./labs/1_basics/1_03_decoder/) - lab 1.03, the same way
* [labs/1_basics/1_04_priority_encoder](./labs/1_basics/1_04_priority_encoder/) - lab 1.04, the same way
* [labs/1_basics/1_05_7seven_segment_letter](./labs/1_basics/1_05_7seven_segment_letter/) - lab 1.05, the same way
* [labs/1_basics/1_06_binary_counter](./labs/1_basics/1_06_binary_counter/) - lab 1.06, the same way
* [labs/1_basics/1_07_shift_register](./labs/1_basics/1_07_shift_register/) - lab 1.07, the same way
* [labs/1_basics/1_08_7segment_word](./labs/1_basics/1_08_7segment_word/) - lab 1.08, the same way
* [labs/1_basics/1_09_hex_counter](./labs/1_basics/1_09_hex_counter/) - lab 1.09, the same way
* [labs/1_basics/1_10_snail_fsm](./labs/1_basics/1_10_snail_fsm/) - lab 1.10, the same way

### Graphics labs

* [2.1 — Rectangle, ellipse and parabola](./labs/2_graphics/2_1_rectangle_ellipse_parabola/)
* [2.2 — Moving shapes](./labs/2_graphics/2_2_rectangle_ellipse_parabola_moving/)
* [2.3 — Color stripes](./labs/2_graphics/2_3_color_stripes/)
* [2.4 — Game](./labs/2_graphics/2_4_game/)
* [2.5 — 2× game, variant 1](./labs/2_graphics/2_5_game_2x_variant_1/)
* [2.6 — 2× game, variant 2](./labs/2_graphics/2_6_game_2x_variant_2/)
* [2.7 — Game shrink 2](./labs/2_graphics/2_7_game_shrink_2/)
* [2.8 — Basics and graphics crash course](./labs/2_graphics/2_8_crash_course_basics_and_graphics/)
* [2.9 — Pong](./labs/2_graphics/2_9_pong/)
* [2.10 — Color shapes and functions](./labs/2_graphics/2_10_color_shapes_and_functions/)

## Labs

The files are at the same paths as in basics-graphics-music, but this repo has only the translated files and each lab's small wrapper scripts, not the shared scripts, board files and common code. So the labs run only inside basics-graphics-music. Run this in the folder of this repo:

```bash
git clone https://github.com/yuri-panchul/basics-graphics-music.git ../basics-graphics-music
cp -r labs README_ka.md ../basics-graphics-music/
cd ../basics-graphics-music/labs/1_basics/1_01_and_or_not_xor_de_morgan
./02_simulate_rtl.bash
```

`cp` puts the Georgian files over the English ones at the same paths. For a graphics lab, use its full path in the `cd` command, for example `../basics-graphics-music/labs/2_graphics/2_3_color_stripes`. To run the lab on a board, run `./06_choose_another_fpga_board.bash` once to pick your board, then `./03_synthesize_for_fpga.bash`.

---

## ქართულად

ეს არის იური პანჩულის [basics-graphics-music](https://github.com/yuri-panchul/basics-graphics-music)-ის ქართული თარგმანი (მუშაობა გრძელდება, ამ ეტაპზე თარგმნილია `labs/1_basics` და `labs/2_graphics`).

* [README_ka.md](./README_ka.md) - მთავარი README ქართულად
* [labs/1_basics/1_01_and_or_not_xor_de_morgan](./labs/1_basics/1_01_and_or_not_xor_de_morgan/) - ლაბორატორია 1.01 ქართული კომენტარებით
* [labs/1_basics/1_02_mux](./labs/1_basics/1_02_mux/) - ლაბორატორია 1.02, ასევე ქართული კომენტარებით
* [labs/1_basics/1_03_decoder](./labs/1_basics/1_03_decoder/) - ლაბორატორია 1.03, ასევე ქართული კომენტარებით
* [labs/1_basics/1_04_priority_encoder](./labs/1_basics/1_04_priority_encoder/) - ლაბორატორია 1.04, ასევე ქართული კომენტარებით
* [labs/1_basics/1_05_7seven_segment_letter](./labs/1_basics/1_05_7seven_segment_letter/) - ლაბორატორია 1.05, ასევე ქართული კომენტარებით
* [labs/1_basics/1_06_binary_counter](./labs/1_basics/1_06_binary_counter/) - ლაბორატორია 1.06, ასევე ქართული კომენტარებით
* [labs/1_basics/1_07_shift_register](./labs/1_basics/1_07_shift_register/) - ლაბორატორია 1.07, ასევე ქართული კომენტარებით
* [labs/1_basics/1_08_7segment_word](./labs/1_basics/1_08_7segment_word/) - ლაბორატორია 1.08, ასევე ქართული კომენტარებით
* [labs/1_basics/1_09_hex_counter](./labs/1_basics/1_09_hex_counter/) - ლაბორატორია 1.09, ასევე ქართული კომენტარებით
* [labs/1_basics/1_10_snail_fsm](./labs/1_basics/1_10_snail_fsm/) - ლაბორატორია 1.10, ასევე ქართული კომენტარებით

### გრაფიკის ლაბორატორიები

* [2.1 — მართკუთხედი, ელიფსი და პარაბოლა](./labs/2_graphics/2_1_rectangle_ellipse_parabola/)
* [2.2 — მოძრავი ფიგურები](./labs/2_graphics/2_2_rectangle_ellipse_parabola_moving/)
* [2.3 — ფერადი ზოლები](./labs/2_graphics/2_3_color_stripes/)
* [2.4 — თამაში](./labs/2_graphics/2_4_game/)
* [2.5 — თამაში 2× — პირველი ვარიანტი](./labs/2_graphics/2_5_game_2x_variant_1/)
* [2.6 — თამაში 2× — მეორე ვარიანტი](./labs/2_graphics/2_6_game_2x_variant_2/)
* [2.7 — თამაშის შემცირებული ვარიანტი](./labs/2_graphics/2_7_game_shrink_2/)
* [2.8 — საფუძვლებისა და გრაფიკის მოკლე კურსი](./labs/2_graphics/2_8_crash_course_basics_and_graphics/)
* [2.9 — Pong](./labs/2_graphics/2_9_pong/)
* [2.10 — ფერადი ფიგურები და ფუნქციები](./labs/2_graphics/2_10_color_shapes_and_functions/)

### ლაბორატორიები

ამ repository-ში თარგმნილი file-ები იმავე folder-ებშია განლაგებული, როგორც ძირითად პროექტში. აქვეა თითოეული ლაბორატორიის გასაშვები სკრიპტებიც. ლაბორატორიების გასაშვებად ძირითადი პროექტიდან საერთო კოდი, საერთო სკრიპტები და დაფების file-ებიც დაგჭირდებათ. ქვემოთ მოცემული ბრძანებები ამ repository-ის folder-ში გაუშვით.

```bash
git clone https://github.com/yuri-panchul/basics-graphics-music.git ../basics-graphics-music
cp -r labs README_ka.md ../basics-graphics-music/
cd ../basics-graphics-music/labs/1_basics/1_01_and_or_not_xor_de_morgan
./02_simulate_rtl.bash
```

`cp` ქართულ file-ებს ინგლისურების ნაცვლად იმავე ადგილებზე ჩადებს. გრაფიკის ლაბორატორიისთვის `cd` ბრძანებაში მიუთითეთ შესაბამისი folder-ის გზა, მაგალითად `../basics-graphics-music/labs/2_graphics/2_3_color_stripes`. ლაბორატორიის დაფაზე გასაშვებად ჯერ ერთხელ აირჩიეთ დაფა `./06_choose_another_fpga_board.bash`-ით, მერე გაუშვით `./03_synthesize_for_fpga.bash`.
