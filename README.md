# basics-graphics-music in Georgian

Georgian translation of [basics-graphics-music](https://github.com/yuri-panchul/basics-graphics-music) by Yuri Panchul, work in progress (all of `labs/1_basics` so far).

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

## Labs

The files are at the same paths as in basics-graphics-music, but this repo has only the translated files and each lab's small wrapper scripts, not the shared scripts, board files and common code. So the labs run only inside basics-graphics-music. Run this in the folder of this repo:

```bash
git clone https://github.com/yuri-panchul/basics-graphics-music.git ../basics-graphics-music
cp -r labs README_ka.md ../basics-graphics-music/
cd ../basics-graphics-music/labs/1_basics/1_01_and_or_not_xor_de_morgan
./02_simulate_rtl.bash
```

`cp` puts the Georgian files over the English ones at the same paths. For the other labs use their folder name in the `cd` line, for example `1_02_mux`. To run the lab on a board, run `./06_choose_another_fpga_board.bash` once to pick your board, then `./03_synthesize_for_fpga.bash`.

---

## ქართულად

ეს არის იური პანჩულის [basics-graphics-music](https://github.com/yuri-panchul/basics-graphics-music)-ის ქართული თარგმანი (მუშაობა გრძელდება, ჯერჯერობით მთლიანი `labs/1_basics`).

* [README_ka.md](./README_ka.md) - მთავარი README ქართულად
* [labs/1_basics/1_01_and_or_not_xor_de_morgan](./labs/1_basics/1_01_and_or_not_xor_de_morgan/) - ლაბორატორია 1.01 ქართული კომენტარებით
* [labs/1_basics/1_02_mux](./labs/1_basics/1_02_mux/) - ლაბორატორია 1.02, იმავენაირად
* [labs/1_basics/1_03_decoder](./labs/1_basics/1_03_decoder/) - ლაბორატორია 1.03, იმავენაირად
* [labs/1_basics/1_04_priority_encoder](./labs/1_basics/1_04_priority_encoder/) - ლაბორატორია 1.04, იმავენაირად
* [labs/1_basics/1_05_7seven_segment_letter](./labs/1_basics/1_05_7seven_segment_letter/) - ლაბორატორია 1.05, იმავენაირად
* [labs/1_basics/1_06_binary_counter](./labs/1_basics/1_06_binary_counter/) - ლაბორატორია 1.06, იმავენაირად
* [labs/1_basics/1_07_shift_register](./labs/1_basics/1_07_shift_register/) - ლაბორატორია 1.07, იმავენაირად
* [labs/1_basics/1_08_7segment_word](./labs/1_basics/1_08_7segment_word/) - ლაბორატორია 1.08, იმავენაირად
* [labs/1_basics/1_09_hex_counter](./labs/1_basics/1_09_hex_counter/) - ლაბორატორია 1.09, იმავენაირად
* [labs/1_basics/1_10_snail_fsm](./labs/1_basics/1_10_snail_fsm/) - ლაბორატორია 1.10, იმავენაირად

### ლაბორატორიები

ამ repository-ში თარგმნილი file-ები იმავე folder-ებშია განლაგებული, როგორც ძირითად პროექტში. აქვეა თითოეული ლაბორატორიის გასაშვები სკრიპტებიც. ლაბორატორიების გასაშვებად ძირითადი პროექტიდან საერთო კოდი, საერთო სკრიპტები და დაფების file-ებიც დაგჭირდებათ. ქვემოთ მოცემული ბრძანებები ამ repository-ის folder-ში გაუშვით.

```bash
git clone https://github.com/yuri-panchul/basics-graphics-music.git ../basics-graphics-music
cp -r labs README_ka.md ../basics-graphics-music/
cd ../basics-graphics-music/labs/1_basics/1_01_and_or_not_xor_de_morgan
./02_simulate_rtl.bash
```

`cp` ქართულ file-ებს ინგლისურების ნაცვლად იმავე ადგილებზე ჩადებს. სხვა ლაბორატორიებისთვის `cd` ხაზში მათი folder-ის სახელი დაწერეთ, მაგალითად `1_02_mux`. ლაბორატორიის დაფაზე გასაშვებად ჯერ ერთხელ აირჩიეთ დაფა `./06_choose_another_fpga_board.bash`-ით, მერე გაუშვით `./03_synthesize_for_fpga.bash`.
