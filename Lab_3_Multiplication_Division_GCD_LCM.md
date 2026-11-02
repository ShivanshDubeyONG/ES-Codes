# LAB 3: ARITHMETIC AND LOGICAL INSTRUCTIONS (MULT,

**Course:** IT 3144 Embedded Systems | **Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4

### Lab Learning Objectives & Execution Guidelines

- Understand hardware multiplication instructions in ARM Cortex-M3 (MUL, MLA, UMULL, SMULL).
- Implement repetitive addition algorithms for binary and BCD arithmetic multiplication.
- Perform mathematical algorithms including Euclidean Greatest Common Divisor (GCD) and Least Common Multiple (LCM).
- Implement division by repetitive subtraction and condition testing for Even/Odd numbers.

> [!TIP]
> UMULL stores lower 32-bit result into first register and upper 32-bit result into second register.

> [!TIP]
> MLA (Multiply Accumulate) computes: Rd = (Rn * Rm) + Ra in a single execution cycle.

> [!TIP]
> Always preserve original operands when computing LCM = (a * b) / GCD.

## Table of Contents

- [Solved Exercise: Multiply Two 32-bit Numbers Using UMULL](#solved-exercise-multiply-two-32-bit-numbers-using-umull) ([`.s file`](assembly/lab3/01_solved_mul_32bit_umull.s))
- [Lab Exercise 1: Multiply Two 32-bit Numbers Using Repetitive Addition](#lab-exercise-1-multiply-two-32-bit-numbers-using-repetitive-addition) ([`.s file`](assembly/lab3/02_ex1_mul_repetitive_addition.s))
- [Lab Exercise 2: BCD Multiplication Using Repetitive Addition](#lab-exercise-2-bcd-multiplication-using-repetitive-addition) ([`.s file`](assembly/lab3/03_ex2_bcd_multiplication.s))
- [Lab Exercise 3: Sum of 'n' Natural Numbers Using MLA Instruction](#lab-exercise-3-sum-of-n-natural-numbers-using-mla-instruction) ([`.s file`](assembly/lab3/04_ex3_sum_of_n_natural_numbers_mla.s))
- [Lab Exercise 4: Greatest Common Divisor (GCD) of Two Numbers](#lab-exercise-4-greatest-common-divisor-gcd-of-two-numbers) ([`.s file`](assembly/lab3/05_ex4_gcd_euclidean.s))
- [Lab Exercise 5: Least Common Multiple (LCM) of Two Numbers](#lab-exercise-5-least-common-multiple-lcm-of-two-numbers) ([`.s file`](assembly/lab3/06_ex5_lcm_of_two_numbers.s))
- [Additional Exercise 1: Fibonacci Series Generation (First 10 Terms)](#additional-exercise-1-fibonacci-series-generation-first-10-terms) ([`.s file`](assembly/lab3/07_add_ex1_fibonacci_first_10_terms.s))
- [Additional Exercise 2: 32-bit by 16-bit Division via Repetitive Subtraction](#additional-exercise-2-32-bit-by-16-bit-division-via-repetitive-subtraction) ([`.s file`](assembly/lab3/08_add_ex2_division_repetitive_subtraction.s))
- [Additional Exercise 3: Check Whether a Number is Even or Odd](#additional-exercise-3-check-whether-a-number-is-even-or-odd) ([`.s file`](assembly/lab3/09_add_ex3_parity_check_even_odd.s))

---

## Solved Exercise: Multiply Two 32-bit Numbers Using UMULL

### Aim / Problem Statement
Write an ARM assembly language program to multiply two 32-bit numbers using UMULL instruction and store the 64-bit result in data memory.

### Algorithm / Logic

- **Step 1: Load the first 32-bit operand into R1 and the second 32-bit operand into R2.
- **Step 2: Execute UMULL R3, R4, R2, R1 to produce a 64-bit unsigned product: lower 32 bits into R3, upper 32 bits into R4.
- **Step 3: Load pointer to destination RESULT into R0.
- **Step 4: Store R3 into [R0] and R4 into [R0, #4].
- **Step 5: Halt execution in terminal loop STOP B STOP.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/01_solved_mul_32bit_umull.s`](assembly/lab3/01_solved_mul_32bit_umull.s)

```armasm
; Program: 32-bit Unsigned Multiplication (UMULL)
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =VALUE1     ; Pointer to VALUE1
    LDR R1, [R0]        ; R1 = 0x54000000
    LDR R0, =VALUE2     ; Pointer to VALUE2
    LDR R2, [R0]        ; R2 = 0x00000003
    UMULL R3, R4, R2, R1; R4:R3 = R2 * R1
    LDR R0, =RESULT
    STR R3, [R0]        ; Store lower 32-bit product
    STR R4, [R0, #4]    ; Store upper 32-bit product
STOP
    B STOP
VALUE1 DCD 0x54000000
VALUE2 DCD 0x00000003
    AREA mydata, DATA, READWRITE
RESULT DCD 0, 0         ; 64-bit result space
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x54000000, R2 = 0x00000003, R3 = 0xFC000000, R4 = 0x00000000 |
| **Memory Window** | 0x10000000 (&RESULT) |
| **Little-Endian Hex** | 00 00 00 FC 00 00 00 00 |
| **Inspection Notes** | Verify 0x54000000 * 3 = 0x00000000FC000000. Lower 32 bits stored in first word. |

---

## Lab Exercise 1: Multiply Two 32-bit Numbers Using Repetitive Addition

### Aim / Problem Statement
Write an ARM assembly language program to multiply two 32-bit numbers using repetitive addition.

### Algorithm / Logic

- **Step 1: Load multiplicand into R0 and multiplier into R1.
- **Step 2: Clear product accumulators: R2 = 0 (upper 32-bit) and R3 = 0 (lower 32-bit).
- **Step 3: Check if multiplier R1 == 0; if so, jump to completion.
- **Step 4: In loop: execute ADDS R3, R3, R0 to accumulate multiplicand into lower product.
- **Step 5: Execute ADC R2, R2, #0 to accumulate any carry bit into upper product.
- **Step 6: Decrement multiplier R1 using SUBS R1, R1, #1 and branch until 0.
- **Step 7: Store 64-bit product in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/02_ex1_mul_repetitive_addition.s`](assembly/lab3/02_ex1_mul_repetitive_addition.s)

```armasm
; Program: Multiplication by Repetitive Addition
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =0x00000025 ; Multiplicand (37 decimal)
    LDR R1, =0x00000004 ; Multiplier (4 decimal)
    MOV R2, #0          ; Upper 32-bit product
    MOV R3, #0          ; Lower 32-bit product
REP_ADD_LOOP
    CMP R1, #0
    BEQ DONE_MULT
    ADDS R3, R3, R0     ; Lower sum = Lower sum + Multiplicand
    ADC R2, R2, #0      ; Upper sum = Upper sum + Carry
    SUBS R1, R1, #1     ; Decrement multiplier
    BNE REP_ADD_LOOP
DONE_MULT
    LDR R4, =PROD_RES
    STR R3, [R4]        ; Store lower product
    STR R2, [R4, #4]    ; Store upper product
STOP
    B STOP
    AREA mydata, DATA, READWRITE
PROD_RES DCD 0, 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x25 (37), R3 = 0x94 (148 decimal), R2 = 0x00000000 |
| **Memory Window** | 0x10000000 (&PROD_RES) |
| **Little-Endian Hex** | 94 00 00 00 00 00 00 00 |
| **Inspection Notes** | Verify 37 * 4 = 148 = 0x94. Lower word holds 0x94, upper word holds 0x00. |

---

## Lab Exercise 2: BCD Multiplication Using Repetitive Addition

### Aim / Problem Statement
Repeat the repetitive addition multiplication program for BCD numbers.

### Algorithm / Logic

- **Step 1: Initialize multiplicand with BCD value (e.g. 0x08) and multiplier with BCD value (e.g. 0x04).
- **Step 2: Initialize product accumulator R2 = 0.
- **Step 3: Loop multiplier times: add multiplicand to accumulator using binary addition.
- **Step 4: Perform decimal adjustment on accumulator: if lower nibble >= 10, add 6. If upper nibble >= 0xA0, add 0x60.
- **Step 5: Decrement multiplier until 0. Store final BCD product.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/03_ex2_bcd_multiplication.s`](assembly/lab3/03_ex2_bcd_multiplication.s)

```armasm
; Program: BCD Multiplication by Repetitive Addition
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    MOV R0, #0x08       ; BCD multiplicand = 8
    MOV R1, #0x04       ; BCD multiplier = 4
    MOV R2, #0          ; BCD accumulator
BCD_LOOP
    CMP R1, #0
    BEQ BCD_DONE
    ADD R2, R2, R0      ; Binary addition
    ; Decimal adjustment of lower nibble
    AND R3, R2, #0x0F
    CMP R3, #0x0A
    BLO CHECK_HIGH
    ADD R2, R2, #0x06   ; Add 6 to adjust lower nibble
CHECK_HIGH
    ; Decimal adjustment of upper nibble
    AND R3, R2, #0xF0
    CMP R3, #0xA0
    BLO NEXT_STEP
    ADD R2, R2, #0x60   ; Add 0x60 to adjust upper nibble
NEXT_STEP
    SUBS R1, R1, #1
    BNE BCD_LOOP
BCD_DONE
    LDR R4, =BCD_RES
    STR R2, [R4]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
BCD_RES DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x08, R1 = 0x00, R2 = 0x00000032 |
| **Memory Window** | 0x10000000 (&BCD_RES) |
| **Little-Endian Hex** | 32 00 00 00 |
| **Inspection Notes** | 8 * 4 = 32 decimal, represented directly as 0x32 in packed BCD. |

---

## Lab Exercise 3: Sum of 'n' Natural Numbers Using MLA Instruction

### Aim / Problem Statement
Find the sum of first 'n' natural numbers using MLA instruction (Formula: S = n*(n+1)/2).

### Algorithm / Logic

- **Step 1: Formula: S = (n^2 + n) / 2.
- **Step 2: Use MLA Rd, Rn, Rm, Ra which computes Rd = (Rn * Rm) + Ra.
- **Step 3: By substituting Rn = n, Rm = n, Ra = n, MLA computes n^2 + n in one cycle.
- **Step 4: Divide by 2 using LSR R2, R1, #1 to obtain the sum of natural numbers.
- **Step 5: Store result into SUM_N.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/04_ex3_sum_of_n_natural_numbers_mla.s`](assembly/lab3/04_ex3_sum_of_n_natural_numbers_mla.s)

```armasm
; Program: Sum of 'n' Natural Numbers Using MLA
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    MOV R0, #10         ; n = 10
    MLA R1, R0, R0, R0  ; R1 = (R0 * R0) + R0 = 10*10 + 10 = 110
    LSR R2, R1, #1      ; R2 = 110 / 2 = 55 (0x37)
    LDR R3, =SUM_N
    STR R2, [R3]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SUM_N DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 10, R1 = 0x0000006E (110 decimal), R2 = 0x00000037 (55 decimal) |
| **Memory Window** | 0x10000000 (&SUM_N) |
| **Little-Endian Hex** | 37 00 00 00 |
| **Inspection Notes** | Sum of 1..10 is 55 = 0x37. MLA computes numerator (n^2 + n) in a single instruction. |

---

## Lab Exercise 4: Greatest Common Divisor (GCD) of Two Numbers

### Aim / Problem Statement
Write an ARM assembly language program to find the Greatest Common Divisor (GCD) of two numbers using Euclid's subtraction algorithm.

### Algorithm / Logic

- **Step 1: Load the two numbers into R1 and R2.
- **Step 2: While R1 != R2:
- **Step 3: If R1 > R2: R1 = R1 - R2.
- **Step 4: Else: R2 = R2 - R1.
- **Step 5: When R1 == R2, GCD is found in R1.
- **Step 6: Store R1 into GCD_RES in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/05_ex4_gcd_euclidean.s`](assembly/lab3/05_ex4_gcd_euclidean.s)

```armasm
; Program: Euclidean GCD of Two Numbers
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =NUM_A
    LDR R1, [R0]        ; Load a (48 = 0x30)
    LDR R0, =NUM_B
    LDR R2, [R0]        ; Load b (18 = 0x12)
GCD_LOOP
    CMP R1, R2
    BEQ GCD_FOUND
    BHI A_GREATER
    SUB R2, R2, R1      ; b = b - a
    B GCD_LOOP
A_GREATER
    SUB R1, R1, R2      ; a = a - b
    B GCD_LOOP
GCD_FOUND
    LDR R3, =GCD_RES
    STR R1, [R3]        ; Store GCD
STOP
    B STOP
NUM_A DCD 48            ; First number
NUM_B DCD 18            ; Second number
    AREA mydata, DATA, READWRITE
GCD_RES DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x00000006, R2 = 0x00000006 |
| **Memory Window** | 0x10000000 (&GCD_RES) |
| **Little-Endian Hex** | 06 00 00 00 |
| **Inspection Notes** | GCD of 48 and 18 is 6. Loop terminates when both registers become identical. |

---

## Lab Exercise 5: Least Common Multiple (LCM) of Two Numbers

### Aim / Problem Statement
Write an ARM assembly language program to find the Least Common Multiple (LCM) of two numbers using the formula LCM = (a * b) / GCD.

### Algorithm / Logic

- **Step 1: Compute product P = a * b using MUL.
- **Step 2: Preserve copy of operands and calculate GCD(a, b) using Euclidean subtraction.
- **Step 3: Divide product P by GCD using repetitive subtraction: subtract GCD and increment quotient count.
- **Step 4: Store quotient as LCM in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/06_ex5_lcm_of_two_numbers.s`](assembly/lab3/06_ex5_lcm_of_two_numbers.s)

```armasm
; Program: LCM of Two Numbers
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    MOV R0, #12         ; a = 12
    MOV R1, #15         ; b = 15
    MUL R2, R0, R1      ; R2 = a * b = 180
    ; Find GCD of R0 and R1
    MOV R3, R0          ; Copy a
    MOV R4, R1          ; Copy b
GCD_L
    CMP R3, R4
    BEQ GCD_DONE
    BHI SUB_A
    SUB R4, R4, R3
    B GCD_L
SUB_A
    SUB R3, R3, R4
    B GCD_L
GCD_DONE
    ; R3 contains GCD = 3. Now compute R2 / R3 via repetitive subtraction
    MOV R5, #0          ; Quotient (LCM)
DIV_LOOP
    CMP R2, R3
    BLO DIV_DONE
    SUB R2, R2, R3
    ADD R5, R5, #1
    B DIV_LOOP
DIV_DONE
    LDR R6, =LCM_RES
    STR R5, [R6]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
LCM_RES DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R3 = 0x00000003 (GCD), R5 = 0x0000003C (60 decimal) |
| **Memory Window** | 0x10000000 (&LCM_RES) |
| **Little-Endian Hex** | 3C 00 00 00 |
| **Inspection Notes** | LCM of 12 and 15 is 60 = 0x3C. |

---

## Additional Exercise 1: Fibonacci Series Generation (First 10 Terms)

### Aim / Problem Statement
Write an ARM assembly language program to generate the first 10 terms of the Fibonacci series and store them in memory.

### Algorithm / Logic

- **Step 1: Initialize F0 = 0 in R0 and F1 = 1 in R1.
- **Step 2: Store F0 and F1 as the first two terms in memory.
- **Step 3: Initialize counter R2 = 8 for remaining terms.
- **Step 4: In loop: compute F(next) = F0 + F1.
- **Step 5: Store F(next) in memory.
- **Step 6: Update: F0 = F1, F1 = F(next). Decrement counter until 0.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/07_add_ex1_fibonacci_first_10_terms.s`](assembly/lab3/07_add_ex1_fibonacci_first_10_terms.s)

```armasm
; Program: Fibonacci Series Generation (First 10 Terms)
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R3, =FIB_SERIES
    MOV R0, #0          ; F(0)
    MOV R1, #1          ; F(1)
    STR R0, [R3], #4    ; Store F(0)
    STR R1, [R3], #4    ; Store F(1)
    MOV R2, #8          ; Generate remaining 8 terms
FIB_LOOP
    ADD R4, R0, R1      ; F(n) = F(n-1) + F(n-2)
    STR R4, [R3], #4    ; Store F(n)
    MOV R0, R1          ; Shift F(n-2) = F(n-1)
    MOV R1, R4          ; Shift F(n-1) = F(n)
    SUBS R2, R2, #1
    BNE FIB_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
FIB_SERIES SPACE 40     ; Reserve 10 words
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 21 (0x15), R1 = 34 (0x22), R2 = 0 |
| **Memory Window** | 0x10000000 (&FIB_SERIES) |
| **Little-Endian Hex** | 00 00 00 00 01 00 00 00 01 00 00 00 02 00 00 00 03 00 00 00 05 00 00 00 08 00 00 00 0D 00 00 00 15 00 00 00<br>22 00 00 00 |
| **Inspection Notes** | First 10 Fibonacci numbers: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34. |

---

## Additional Exercise 2: 32-bit by 16-bit Division via Repetitive Subtraction

### Aim / Problem Statement
Write an ARM assembly language program to divide a 32-bit number by a 16-bit number by repetitive subtraction (obtain Quotient and Remainder).

### Algorithm / Logic

- **Step 1: Load 32-bit Dividend into R0 and 16-bit Divisor into R1.
- **Step 2: Clear Quotient accumulator R2 = 0.
- **Step 3: In loop: compare Dividend R0 with Divisor R1.
- **Step 4: If R0 < R1: division is complete. R0 contains Remainder, R2 contains Quotient.
- **Step 5: Else: subtract Divisor from Dividend (SUB R0, R0, R1) and increment Quotient (ADD R2, R2, #1). Repeat.
- **Step 6: Store Quotient and Remainder in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/08_add_ex2_division_repetitive_subtraction.s`](assembly/lab3/08_add_ex2_division_repetitive_subtraction.s)

```armasm
; Program: Division by Repetitive Subtraction
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =105        ; Dividend (0x69)
    LDR R1, =10         ; Divisor (0x0A)
    MOV R2, #0          ; Quotient accumulator
DIV_REP
    CMP R0, R1          ; Compare Dividend with Divisor
    BLO DIV_END         ; If Dividend < Divisor, done
    SUB R0, R0, R1      ; Dividend = Dividend - Divisor
    ADD R2, R2, #1      ; Increment Quotient
    B DIV_REP
DIV_END
    LDR R3, =DIV_RES
    STR R2, [R3]        ; Store Quotient
    STR R0, [R3, #4]    ; Store Remainder
STOP
    B STOP
    AREA mydata, DATA, READWRITE
DIV_RES DCD 0, 0        ; Quotient, Remainder
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R2 = 0x0000000A (Quotient = 10), R0 = 0x00000005 (Remainder = 5) |
| **Memory Window** | 0x10000000 (&DIV_RES) |
| **Little-Endian Hex** | 0A 00 00 00 05 00 00 00 |
| **Inspection Notes** | 105 / 10 = Quotient 10 (0x0A), Remainder 5 (0x05). |

---

## Additional Exercise 3: Check Whether a Number is Even or Odd

### Aim / Problem Statement
Check whether a given number is even or odd using logical bit testing.

### Algorithm / Logic

- **Step 1: Load candidate number into R0.
- **Step 2: Execute TST R0, #0x01 to inspect bit 0 (LSB).
- **Step 3: If bit 0 is 0 (Zero flag Z=1): number is Even. Set status register R1 = 0.
- **Step 4: If bit 0 is 1 (Zero flag Z=0): number is Odd. Set status register R1 = 1.
- **Step 5: Store result into PARITY variable.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab3/09_add_ex3_parity_check_even_odd.s`](assembly/lab3/09_add_ex3_parity_check_even_odd.s)

```armasm
; Program: Parity Check (Even / Odd)
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =0x00000027 ; Number = 39 (Odd)
    TST R0, #0x01       ; Test LSB
    BNE IS_ODD
    MOV R1, #0x00       ; 0 indicates Even
    B STORE_PARITY
IS_ODD
    MOV R1, #0x01       ; 1 indicates Odd
STORE_PARITY
    LDR R2, =PARITY
    STR R1, [R2]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
PARITY DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x27 (39), R1 = 0x00000001 (Odd), xPSR: Z = 0 |
| **Memory Window** | 0x10000000 (&PARITY) |
| **Little-Endian Hex** | 01 00 00 00 |
| **Inspection Notes** | Verify with even number (e.g. 40) where R1 becomes 0x00. |

---
