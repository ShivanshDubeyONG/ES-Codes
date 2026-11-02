# Embedded Systems Lab (IT 3144) — Complete Codes & Reference Manual

[![Platform: LPC1768](https://img.shields.io/badge/Platform-NXP%20LPC1768%20(ARM%20Cortex--M3)-00599C?logo=arm&logoColor=white)](https://www.nxp.com)
[![IDE: Keil uVision4](https://img.shields.io/badge/IDE-Keil%20%C2%B5Vision4-blue)](https://www.keil.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Visibility: Public](https://img.shields.io/badge/Repo-Public-brightgreen.svg)]()

> Complete repository containing all **ARM Cortex-M3 Assembly** and **Embedded C Hardware Interface** programs for the **Embedded Systems (IT 3144)** laboratory course at **MIT Manipal (Department of Information Technology)**.
>
> 🚀 **Quick Copy-Paste Ready:** Every program is available both in the original PDF format and as cleanly formatted, syntax-highlighted Markdown and standalone `.s` / `.c` source files with 1-click copy support on GitHub.

---

## 📑 Quick Navigation & Documentation Index

| Module / Lab | Original PDF | Online Markdown Guide | Source Files Directory | Key Exercises / Highlights |
|:---|:---:|:---:|:---:|:---|
| **Hardware Interfacing** | [📄 Hardware Codes.pdf](Hardware%20Codes.pdf) | [📖 Hardware_Codes.md](Hardware_Codes.md) | [`hardware/`](hardware/) | LED Blink, 7-Segment (0–F), Stepper Motor, Buzzer, 4×4 Keypad + LCD |
| **Lab 1: Data Transfer** | [📄 Lab 1 PDF](Lab_1_Data_Transfer_Instructions.pdf) | [📖 Lab 1 Guide](Lab_1_Data_Transfer_Instructions.md) | [`assembly/lab1/`](assembly/lab1/) | ROM to RAM Copy, Memory-to-Memory, Overlapping & Non-Overlapping Block Transfer, Array Reversal, Memory Alignment |
| **Lab 2: Arithmetic (Add & Sub)** | [📄 Lab 2 PDF](Lab_2_Arithmetic_Addition_Subtraction.pdf) | [📖 Lab 2 Guide](Lab_2_Arithmetic_Addition_Subtraction.md) | [`assembly/lab2/`](assembly/lab2/) | 32-bit Add/Sub, 64-bit Sum Accumulator, 128-bit Addition & Subtraction (Multi-word), 2's Complement, xPSR (N, Z, C, V) Flags |
| **Lab 3: Mult, Div, GCD & LCM** | [📄 Lab 3 PDF](Lab_3_Multiplication_Division_GCD_LCM.pdf) | [📖 Lab 3 Guide](Lab_3_Multiplication_Division_GCD_LCM.md) | [`assembly/lab3/`](assembly/lab3/) | 32-bit UMULL, Repetitive Addition Mult, BCD Multiplication, Sum of N Numbers (MLA), Euclidean GCD, LCM, Fibonacci, Division, Parity |
| **Lab 4: Branching & Conversions** | [📄 Lab 4 PDF](Lab_4_Branching_Looping_Code_Conversion.pdf) | [📖 Lab 4 Guide](Lab_4_Branching_Looping_Code_Conversion.md) | [`assembly/lab4/`](assembly/lab4/) | Hex to Unpacked ASCII, ASCII to Packed Hex, Unpacked to Packed 32-bit, BCD to Hex, Hex to BCD, 32-bit BCD Unpack, Count 1's (PopCount) |
| **Lab 5: Sorting & Searching** | [📄 Lab 5 PDF](Lab_5_Sorting_and_Searching.pdf) | [📖 Lab 5 Guide](Lab_5_Sorting_and_Searching.md) | [`assembly/lab5/`](assembly/lab5/) | Bubble Sort, Selection Sort, Recursive Factorial (Stack Frame), Linear Search, Stack Sorting (FA & FD with STMDB/LDM), Count Even/Odd |

---

## 🛠️ LPC1768 Hardware Programs Summary

All hardware projects target **NXP LPC1768** with `#include <LPC17xx.h>`. Ensure **Create HEX File** is enabled under *Project > Options for Target > Output*.

| # | Experiment | Target Pins | Description | Direct Code Link |
|---|---|---|---|---|
| **1** | **LED Blink** | `P2.0` – `P2.7` | Software delay loop blinking all Port 2 LEDs at ~100 ms interval. | [`hardware/led/led.c`](hardware/led/led.c) |
| **2** | **7-Segment Display** | `P0.4`–`P0.11` (Data)<br>`P0.19`, `P0.20` (Enables) | Hexadecimal counter cycling digits `0` through `F` using lookup array. | [`hardware/7segment/7segment.c`](hardware/7segment/7segment.c) |
| **3** | **Stepper Motor** | `P2.0` – `P2.3` | Bi-directional rotation: 500 steps Clockwise followed by 50 steps Anticlockwise. | [`hardware/stepper/stepper.c`](hardware/stepper/stepper.c) |
| **4** | **Buzzer** | `P0.24` | Generates 5 beeps (500 ms ON / 500 ms OFF) using bit-toggling on `FIOPIN`. | [`hardware/buzzer/buzzer.c`](hardware/buzzer/buzzer.c) |
| **5** | **4×4 Keypad & LCD** | `P0.15`–`P0.18` (Cols)<br>`P1.20`–`P1.23` (Rows)<br>`P2.4`–`P2.9` (LCD) | Scans 4×4 matrix keypad and displays pressed key (`0`–`F`) on 16×2 LCD in 4-bit mode. | [`hardware/keypad/keypad.c`](hardware/keypad/keypad.c) |

👉 **Full code, circuit connections, and Keil setup notes:** [**Hardware_Codes.md**](Hardware_Codes.md)

---

## 💻 Assembly Programs Index (Keil µVision4 / armasm)

### [Lab 1: Data Transfer Instructions](Lab_1_Data_Transfer_Instructions.md)
1. **Solved Exercise:** [Copy 32-bit Data from Code Memory (ROM) to Data Memory (SRAM)](assembly/lab1/01_solved_copy_32bit_rom_to_ram.s)
2. **Lab Exercise 1:** [Transfer 32-bit Number Between Data Memory Locations](assembly/lab1/02_ex1_transfer_data_memory.s)
3. **Lab Exercise 2(a):** [Block Transfer of 10 Words (Non-Overlapping)](assembly/lab1/03_ex2a_block_transfer_non_overlapping.s)
4. **Lab Exercise 2(b):** [Block Transfer of 10 Words (Overlapping — Reverse Order Copy)](assembly/lab1/04_ex2b_block_transfer_overlapping.s)
5. **Lab Exercise 3:** [Reverse an Array of 10 Words In-Place (Two Pointers)](assembly/lab1/05_ex3_reverse_array_10_words.s)
6. **Additional Exercise 1:** [Memory Alignment Demonstration (`ALIGN`, `ALIGN 2`, `ALIGN 4`)](assembly/lab1/06_add_ex1_memory_alignment.s)
7. **Additional Exercise 2:** [Block Transfer Using Pre-Indexing Mode with Writeback `[R0, #4]!`](assembly/lab1/07_add_ex2_pre_indexing_writeback.s)

### [Lab 2: Arithmetic Instructions (Addition & Subtraction)](Lab_2_Arithmetic_Addition_Subtraction.md)
1. **Solved Exercise:** [Add Two 32-bit Numbers in Code Memory](assembly/lab2/01_solved_add_two_32bit.s)
2. **Lab Exercise 1:** [Add Ten 32-bit Numbers with 64-bit Sum Accumulator (`ADDS` + `ADC`)](assembly/lab2/02_ex1_add_ten_32bit_64bit_sum.s)
3. **Lab Exercise 2:** [128-bit Addition Using Indexed Addressing (4 words carry propagation)](assembly/lab2/03_ex2_add_128bit_indexed.s)
4. **Lab Exercise 3:** [Subtract Two 32-bit Numbers in Code Memory (`SUBS`)](assembly/lab2/04_ex3_subtract_two_32bit.s)
5. **Lab Exercise 4:** [128-bit Subtraction Using Indexed Addressing (4 words borrow propagation)](assembly/lab2/05_ex4_subtract_128bit_indexed.s)
6. **Additional Exercise 1:** [2's Complement of a 64-bit Number (`RSBS` + `SBC`)](assembly/lab2/06_add_ex1_twos_complement_64bit.s)
7. **Additional Exercise 2:** [Verification of Processor Condition Flags `N`, `Z`, `C`, `V` in `xPSR`](assembly/lab2/07_add_ex2_verify_nzcv_flags.s)

### [Lab 3: Multiplication, Division, GCD & LCM](Lab_3_Multiplication_Division_GCD_LCM.md)
1. **Solved Exercise:** [32-bit Unsigned Multiplication using Hardware `UMULL` (64-bit product)](assembly/lab3/01_solved_mul_32bit_umull.s)
2. **Lab Exercise 1:** [Multiply Two 32-bit Numbers via Repetitive Addition](assembly/lab3/02_ex1_mul_repetitive_addition.s)
3. **Lab Exercise 2:** [BCD Multiplication via Repetitive Addition](assembly/lab3/03_ex2_bcd_multiplication.s)
4. **Lab Exercise 3:** [Sum of 'n' Natural Numbers using Multiply-Accumulate `MLA`](assembly/lab3/04_ex3_sum_of_n_natural_numbers_mla.s)
5. **Lab Exercise 4:** [Greatest Common Divisor (GCD) via Euclidean Algorithm](assembly/lab3/05_ex4_gcd_euclidean.s)
6. **Lab Exercise 5:** [Least Common Multiple (LCM) of Two Numbers (`(A * B) / GCD`)](assembly/lab3/06_ex5_lcm_of_two_numbers.s)
7. **Additional Exercise 1:** [Fibonacci Series Generation (First 10 Terms)](assembly/lab3/07_add_ex1_fibonacci_first_10_terms.s)
8. **Additional Exercise 2:** [32-bit by 16-bit Division via Repetitive Subtraction](assembly/lab3/08_add_ex2_division_repetitive_subtraction.s)
9. **Additional Exercise 3:** [Parity Check (Test Least Significant Bit for Even / Odd)](assembly/lab3/09_add_ex3_parity_check_even_odd.s)

### [Lab 4: Branching, Looping, and Code Conversion](Lab_4_Branching_Looping_Code_Conversion.md)
1. **Solved Exercise:** [Convert 2-digit Hexadecimal Number into Unpacked ASCII](assembly/lab4/01_solved_hex_to_unpacked_ascii.s)
2. **Lab Exercise 1:** [Convert 2-digit Hex in Unpacked ASCII into Packed Hexadecimal](assembly/lab4/02_ex1_unpacked_ascii_to_packed_hex.s)
3. **Lab Exercise 2:** [Convert 32-bit Number in Unpacked Form into Packed 32-bit Word](assembly/lab4/03_ex2_unpacked_to_packed_32bit.s)
4. **Lab Exercise 3:** [Convert 2-digit BCD Number into Hexadecimal](assembly/lab4/04_ex3_bcd_to_hex.s)
5. **Lab Exercise 4:** [Convert 2-digit Hexadecimal Number into BCD](assembly/lab4/05_ex4_hex_to_bcd.s)
6. **Additional Exercise 1:** [Unpack a 32-bit BCD Number into Eight 32-bit Words](assembly/lab4/06_add_ex1_unpack_32bit_bcd_to_8_words.s)
7. **Additional Exercise 2:** [Unpack a 32-bit BCD Number into Eight 32-bit ASCII Words](assembly/lab4/07_add_ex2_unpack_32bit_bcd_to_8_ascii_words.s)
8. **Additional Exercise 3:** [Count Number of 1's (Population Count) in a 32-bit Word](assembly/lab4/08_add_ex3_count_ones_population_count.s)

### [Lab 5: Sorting and Searching Programs](Lab_5_Sorting_and_Searching.md)
1. **Solved Exercise:** [Bubble Sort an Array of Ten 32-bit Numbers in Ascending Order](assembly/lab5/01_solved_bubble_sort_10_words.s)
2. **Lab Exercise 1:** [Selection Sort on Ten 32-bit Numbers (Find Minimum & Swap)](assembly/lab5/02_ex1_selection_sort_10_words.s)
3. **Lab Exercise 2:** [Factorial of an Unsigned Number Using Recursive Subroutine & Stack Frame](assembly/lab5/03_ex2_recursive_factorial.s)
4. **Lab Exercise 3:** [Linear Search in an Array of Ten 32-bit Numbers](assembly/lab5/04_ex3_linear_search_10_words.s)
5. **Lab Exercise 4:** [Sort Registers `R1`–`R10` in Fully Ascending (FA) Stack using Selection Sort](assembly/lab5/05_ex4_stack_sort_fully_ascending.s)
6. **Additional Exercise 1:** [Sort Registers `R1`–`R10` in Fully Descending (FD) Stack using `STMDB` and `LDM`](assembly/lab5/06_add_ex1_stack_sort_fully_descending.s)
7. **Additional Exercise 2:** [Count Even Numbers, Odd Numbers, and Numbers Greater Than 10](assembly/lab5/07_add_ex2_count_even_odd_greater_10.s)

---

## 🔍 Keil µVision4 Debugger & Memory Cheat Sheet

### 1. LPC1768 Memory Map
- **Flash ROM (Code Memory):** Starts at `0x00000000`. Place read-only vector table and constants here (`AREA mycode, CODE, READONLY`).
- **On-Chip SRAM (Data Memory):** Starts at `0x10000000`. Place variables here (`AREA mydata, DATA, READWRITE`).
- **Initial Stack Pointer (MSP):** Configured as `0x10001000` (top of 4 KB SRAM block).
- **Peripheral APB/AHB Registers:** `0x40000000` – `0x50000000`. Never allocate data arrays here.

### 2. Inspecting SRAM in Keil
1. Start Debug Session (`Ctrl + F5`).
2. Open **View > Memory Windows > Memory 1**.
3. In the Address bar, type `0x10000000` and press Enter.
4. Right-click in the memory view to choose **Decimal** or **Hex - Byte** representation.

### 3. Little-Endian Byte Order Rule
The ARM Cortex-M3 processor uses **Little-Endian** byte addressing:
- **LSB** (Least Significant Byte) is stored at the **lowest** memory address.
- **MSB** (Most Significant Byte) is stored at the **highest** memory address.
- Example: Value `0x12345678` stored at `0x10000000` appears as:
  ```
  Address:   0x10000000  0x10000001  0x10000002  0x10000003
  Value:        0x78        0x56        0x34        0x12
  ```

### 4. ARM APSR Condition Flags (`xPSR`)
- **N (Negative):** Bit 31. Set to 1 when the result has MSB = 1 (negative signed value).
- **Z (Zero):** Bit 30. Set to 1 when the ALU result is zero.
- **C (Carry):** Bit 29. Set to 1 when an addition generates an unsigned carry, or when a subtraction produces **NO borrow**.
- **V (Overflow):** Bit 28. Set to 1 when a signed arithmetic operation overflows the range of a 32-bit signed integer.

---

## 📁 Repository Directory Structure

```
ES-Codes/
├── README.md                                  # Main Documentation, Index & Quick Links
├── Hardware_Codes.md                          # Comprehensive LPC1768 Hardware Manual
├── Lab_1_Data_Transfer_Instructions.md        # Lab 1 Full Guide (Algorithms + Verification)
├── Lab_2_Arithmetic_Addition_Subtraction.md   # Lab 2 Full Guide (Algorithms + Verification)
├── Lab_3_Multiplication_Division_GCD_LCM.md   # Lab 3 Full Guide (Algorithms + Verification)
├── Lab_4_Branching_Looping_Code_Conversion.md # Lab 4 Full Guide (Algorithms + Verification)
├── Lab_5_Sorting_and_Searching.md             # Lab 5 Full Guide (Algorithms + Verification)
│
├── Hardware Codes.pdf                         # Original Hardware PDF
├── Lab_1_Data_Transfer_Instructions.pdf       # Original Lab 1 PDF
├── Lab_2_Arithmetic_Addition_Subtraction.pdf  # Original Lab 2 PDF
├── Lab_3_Multiplication_Division_GCD_LCM.pdf  # Original Lab 3 PDF
├── Lab_4_Branching_Looping_Code_Conversion.pdf# Original Lab 4 PDF
├── Lab_5_Sorting_and_Searching.pdf            # Original Lab 5 PDF
│
├── hardware/                                  # Ready-to-use C Source Files for Keil
│   ├── led/led.c
│   ├── 7segment/7segment.c
│   ├── stepper/stepper.c
│   ├── buzzer/buzzer.c
│   └── keypad/keypad.c
│
└── assembly/                                  # Ready-to-use Assembly (.s) Source Files
    ├── lab1/ (7 programs)
    ├── lab2/ (7 programs)
    ├── lab3/ (9 programs)
    ├── lab4/ (8 programs)
    └── lab5/ (7 programs)
```

---

## 👤 Author & Course Details
- **Course:** IT 3144 — Embedded Systems Laboratory
- **Department:** Department of Information Technology, Manipal Institute of Technology (MIT), Manipal
- **GitHub:** [@ShivanshDubeyONG](https://github.com/ShivanshDubeyONG)
