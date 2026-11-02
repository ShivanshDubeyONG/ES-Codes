# LAB 2: ARITHMETIC INSTRUCTIONS (ADDITION &

**Course:** IT 3144 Embedded Systems | **Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4

### Lab Learning Objectives & Execution Guidelines

- Master ARM arithmetic instructions (ADD, ADDS, ADC, SUB, SUBS, SBC, RSBS).
- Understand condition flag generation (Negative, Zero, Carry, Overflow) and multi-word carry propagation.
- Implement multi-word (64-bit and 128-bit) addition and subtraction routines.
- Perform 2's complement on 64-bit data structures.

> [!TIP]
> ADDS and SUBS update the APSR flags (N, Z, C, V). Plain ADD and SUB do NOT update flags.

> [!TIP]
> For multi-word operations, always use ADDS/SUBS for the least significant word, followed by ADC/SBC for higher words.

> [!TIP]
> In ARM subtraction, C=1 signifies NO borrow, whereas C=0 signifies a borrow occurred.

## Table of Contents

- [Solved Exercise: Add Two 32-bit Numbers in Code Memory](#solved-exercise-add-two-32-bit-numbers-in-code-memory) ([`.s file`](assembly/lab2/01_solved_add_two_32bit.s))
- [Lab Exercise 1: Add Ten 32-bit Numbers with 64-bit Sum Accumulation](#lab-exercise-1-add-ten-32-bit-numbers-with-64-bit-sum-accumulation) ([`.s file`](assembly/lab2/02_ex1_add_ten_32bit_64bit_sum.s))
- [Lab Exercise 2: Add Two 128-bit Numbers Using Indexed Addressing](#lab-exercise-2-add-two-128-bit-numbers-using-indexed-addressing) ([`.s file`](assembly/lab2/03_ex2_add_128bit_indexed.s))
- [Lab Exercise 3: Subtract Two 32-bit Numbers in Code Memory](#lab-exercise-3-subtract-two-32-bit-numbers-in-code-memory) ([`.s file`](assembly/lab2/04_ex3_subtract_two_32bit.s))
- [Lab Exercise 4: Subtract Two 128-bit Numbers in Code Memory](#lab-exercise-4-subtract-two-128-bit-numbers-in-code-memory) ([`.s file`](assembly/lab2/05_ex4_subtract_128bit_indexed.s))
- [Additional Exercise 1: 2's Complement of a 64-bit Data Structure](#additional-exercise-1-2-s-complement-of-a-64-bit-data-structure) ([`.s file`](assembly/lab2/06_add_ex1_twos_complement_64bit.s))
- [Additional Exercise 2: Verify All Processor Condition Flags (N, Z, C, V)](#additional-exercise-2-verify-all-processor-condition-flags-n-z-c-v) ([`.s file`](assembly/lab2/07_add_ex2_verify_nzcv_flags.s))

---

## Solved Exercise: Add Two 32-bit Numbers in Code Memory

### Aim / Problem Statement
Write an ARM assembly language program to add two 32-bit numbers available in the code memory and store the result in the data memory.

### Algorithm / Logic

- **Step 1: Load the address of VALUE1 into R0 and load its content into R1.
- **Step 2: Load the address of VALUE2 into R0 and load its content into R3.
- **Step 3: Execute ADDS R6, R1, R3 to compute the sum and update processor flags.
- **Step 4: Load address of RESULT into R2 and store the sum from R6 into [R2].
- **Step 5: Halt execution in terminal loop STOP B STOP.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/01_solved_add_two_32bit.s`](assembly/lab2/01_solved_add_two_32bit.s)

```armasm
; Program: Add Two 32-bit Numbers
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
    LDR R1, [R0]        ; Load VALUE1 into R1
    LDR R0, =VALUE2     ; Pointer to VALUE2
    LDR R3, [R0]        ; Load VALUE2 into R3
    ADDS R6, R1, R3     ; Add R1 and R3, update flags
    LDR R2, =RESULT     ; Pointer to destination
    STR R6, [R2]        ; Store result into memory
STOP
    B STOP
VALUE1 DCD 0x12345678   ; First 32-bit number
VALUE2 DCD 0xABCDEF12   ; Second 32-bit number
    AREA mydata, DATA, READWRITE
RESULT DCD 0            ; Store result in SRAM
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x12345678, R3 = 0xABCDEF12, R6 = 0xBE02458A |
| **Memory Window** | 0x10000000 (&RESULT) |
| **Little-Endian Hex** | 8A 45 02 BE |
| **Inspection Notes** | xPSR Flags: N=1 (bit 31 is 1), Z=0, C=0 (no unsigned carry), V=0 (no signed overflow). |

---

## Lab Exercise 1: Add Ten 32-bit Numbers with 64-bit Sum Accumulation

### Aim / Problem Statement
Write an ARM assembly language program to add ten 32-bit numbers available in code memory and store the full 64-bit result (Sum + Carry) in data memory.

### Algorithm / Logic

- **Step 1: Initialize pointer R0 to the list of 10 words in code memory.
- **Step 2: Initialize lower sum accumulator R1 = 0 and upper carry accumulator R2 = 0.
- **Step 3: Initialize loop counter R4 = 10.
- **Step 4: In loop: read next 32-bit word using LDR R3, [R0], #4.
- **Step 5: Add to lower accumulator: ADDS R1, R1, R3.
- **Step 6: Add any generated carry to upper accumulator: ADC R2, R2, #0.
- **Step 7: Decrement counter until 0. Store R1 and R2 into 64-bit result space.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/02_ex1_add_ten_32bit_64bit_sum.s`](assembly/lab2/02_ex1_add_ten_32bit_64bit_sum.s)

```armasm
; Program: Add Ten 32-bit Numbers (64-bit Result)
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
    LDR R0, =NUM_LIST   ; Pointer to array of 10 words
    MOV R4, #10         ; Counter = 10
    MOV R1, #0          ; Lower 32-bit sum accumulator
    MOV R2, #0          ; Upper 32-bit carry accumulator
SUM_LOOP
    LDR R3, [R0], #4    ; Load element and advance pointer
    ADDS R1, R1, R3     ; Accumulate into lower sum, update Carry
    ADC R2, R2, #0      ; Add Carry into upper accumulator
    SUBS R4, R4, #1     ; Decrement loop count
    BNE SUM_LOOP
    LDR R5, =SUM_64
    STR R1, [R5]        ; Store lower 32-bit sum
    STR R2, [R5, #4]    ; Store upper 32-bit carry
STOP
    B STOP
NUM_LIST DCD 0x20000000, 0x30000000, 0x40000000, 0x50000000, 0x60000000
         DCD 0x70000000, 0x80000000, 0x10000000, 0x15000000, 0x25000000
    AREA mydata, DATA, READWRITE
SUM_64   DCD 0, 0       ; Lower 32-bit, Upper 32-bit
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x3A000000 (Lower sum), R2 = 0x00000002 (Carry accumulator) |
| **Memory Window** | 0x10000000 (&SUM_64) |
| **Little-Endian Hex** | 00 00 00 3A 02 00 00 00 |
| **Inspection Notes** | Sum total is 0x23A000000, requiring 64 bits to avoid overflow truncation. |

---

## Lab Exercise 2: Add Two 128-bit Numbers Using Indexed Addressing

### Aim / Problem Statement
Write an ARM assembly language program to add two 128-bit numbers available in code memory and store the result in data memory using indexed addressing mode.

### Algorithm / Logic

- **Step 1: A 128-bit number spans 4 words (16 bytes), arranged from least significant to most significant word.
- **Step 2: Set index offset R4 = 0.
- **Step 3: Add Word 0 using ADDS to set the carry flag. Store into [R2, R4]. Advance index by 4.
- **Step 4: Add Words 1, 2, and 3 using ADCS to propagate carry from preceding words.
- **Step 5: Store each word into destination array RES_128.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/03_ex2_add_128bit_indexed.s`](assembly/lab2/03_ex2_add_128bit_indexed.s)

```armasm
; Program: 128-bit Addition Using Indexed Addressing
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
    LDR R0, =NUM1       ; Base address of first 128-bit number
    LDR R1, =NUM2       ; Base address of second 128-bit number
    LDR R2, =RES_128    ; Base address of destination
    MOV R4, #0          ; Byte offset index
    ; Word 0 (bits 0-31)
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    ADDS R8, R6, R7     ; ADDS establishes Carry
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 1 (bits 32-63)
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    ADCS R8, R6, R7     ; ADCS propagates Carry
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 2 (bits 64-95)
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    ADCS R8, R6, R7
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 3 (bits 96-127)
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    ADCS R8, R6, R7
    STR R8, [R2, R4]
STOP
    B STOP
NUM1 DCD 0xFFFFFFFF, 0x00000001, 0x12345678, 0xAAAA0000
NUM2 DCD 0x00000001, 0x00000002, 0x11111111, 0x11110000
    AREA mydata, DATA, READWRITE
RES_128 SPACE 16        ; 4 words (128 bits)
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R8 (Word 0) = 0x00000000, Word 1 = 0x00000004, Word 2 = 0x23456789, Word 3 = 0xBBBB0000 |
| **Memory Window** | 0x10000000 (&RES_128) |
| **Little-Endian Hex** | 00 00 00 00 04 00 00 00 89 67 45 23 00 00 BB BB |
| **Inspection Notes** | Word 0 addition (0xFFFFFFFF + 1) generates a carry that ripples into Word 1 (1 + 2 + 1 = 4). |

---

## Lab Exercise 3: Subtract Two 32-bit Numbers in Code Memory

### Aim / Problem Statement
Write an ARM assembly language program to subtract two 32-bit numbers available in code memory and store the result in data memory.

### Algorithm / Logic

- **Step 1: Load the address of VAL_A into R0 and load its value into R1.
- **Step 2: Load the address of VAL_B into R0 and load its value into R2.
- **Step 3: Execute SUBS R3, R1, R2 to compute the difference and update flags.
- **Step 4: Store result R3 into DIFF in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/04_ex3_subtract_two_32bit.s`](assembly/lab2/04_ex3_subtract_two_32bit.s)

```armasm
; Program: Subtract Two 32-bit Numbers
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
    LDR R0, =VAL_A
    LDR R1, [R0]        ; Load minuend
    LDR R0, =VAL_B
    LDR R2, [R0]        ; Load subtrahend
    SUBS R3, R1, R2     ; R3 = R1 - R2
    LDR R4, =DIFF
    STR R3, [R4]        ; Store difference
STOP
    B STOP
VAL_A DCD 0x55555555
VAL_B DCD 0x22222222
    AREA mydata, DATA, READWRITE
DIFF  DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x55555555, R2 = 0x22222222, R3 = 0x33333333 |
| **Memory Window** | 0x10000000 (&DIFF) |
| **Little-Endian Hex** | 33 33 33 33 |
| **Inspection Notes** | xPSR Flags: C=1 (in ARM subtraction, C=1 denotes No Borrow), Z=0, N=0, V=0. |

---

## Lab Exercise 4: Subtract Two 128-bit Numbers in Code Memory

### Aim / Problem Statement
Write an ARM assembly language program to subtract two 128-bit numbers available in code memory and store the result in data memory.

### Algorithm / Logic

- **Step 1: Index offset R4 = 0.
- **Step 2: Subtract Word 0 using SUBS R8, R6, R7 to set the carry/borrow flag.
- **Step 3: Subtract subsequent words (Words 1, 2, 3) using SBCS R8, R6, R7 to subtract with borrow.
- **Step 4: Store all 4 difference words into DIFF_128.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/05_ex4_subtract_128bit_indexed.s`](assembly/lab2/05_ex4_subtract_128bit_indexed.s)

```armasm
; Program: 128-bit Subtraction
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
    LDR R0, =NUM1
    LDR R1, =NUM2
    LDR R2, =DIFF_128
    MOV R4, #0          ; Offset index
    ; Word 0
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    SUBS R8, R6, R7     ; Sets Borrow flag if R6 < R7
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 1
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    SBCS R8, R6, R7     ; Subtract with Borrow
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 2
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    SBCS R8, R6, R7
    STR R8, [R2, R4]
    ADD R4, R4, #4
    ; Word 3
    LDR R6, [R0, R4]
    LDR R7, [R1, R4]
    SBCS R8, R6, R7
    STR R8, [R2, R4]
STOP
    B STOP
NUM1 DCD 0x00000000, 0x20000000, 0x88888888, 0x99999999
NUM2 DCD 0x00000001, 0x10000000, 0x11111111, 0x22222222
    AREA mydata, DATA, READWRITE
DIFF_128 SPACE 16
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | Word 0 = 0xFFFFFFFF, Word 1 = 0x0FFFFFFF, Word 2 = 0x77777777, Word 3 = 0x77777777 |
| **Memory Window** | 0x10000000 (&DIFF_128) |
| **Little-Endian Hex** | FF FF FF FF FF FF FF 0F 77 77 77 77 77 77 77 77 |
| **Inspection Notes** | Word 0 (0x00000000 - 1) borrows from Word 1, yielding 0xFFFFFFFF and decrementing Word 1 result. |

---

## Additional Exercise 1: 2's Complement of a 64-bit Data Structure

### Aim / Problem Statement
Write an ARM assembly language program to find the 2's complement of a 64-bit data in R0 and R1 (R0 holds lower 32 bits, R1 holds upper 32 bits).

### Algorithm / Logic

- **Step 1: 2's complement is defined as 0 - X.
- **Step 2: For 64 bits, compute lower word as 0 - R0 using RSBS R0, R0, #0. This sets the carry flag.
- **Step 3: Compute upper word as 0 - R1 - borrow using SBC R1, R2, R1 with constant R2 = 0.
- **Step 4: Result remains in R0 and R1.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/06_add_ex1_twos_complement_64bit.s`](assembly/lab2/06_add_ex1_twos_complement_64bit.s)

```armasm
; Program: 2's Complement of 64-bit Number in R1:R0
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
    ; Example 64-bit input: 0x00000005_00000000
    LDR R0, =0x00000000 ; Lower 32 bits
    LDR R1, =0x00000005 ; Upper 32 bits
    MOV R2, #0          ; Zero constant
    RSBS R0, R0, #0     ; R0 = 0 - R0 (sets Carry)
    SBC R1, R2, R1      ; R1 = 0 - R1 - Borrow (NOT Carry)
STOP
    B STOP
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | Input: R1:R0 = 0x00000005_00000000; Output: R0 = 0x00000000, R1 = 0xFFFFFFFB |
| **Memory Window** | Internal CPU Registers R0 and R1 |
| **Little-Endian Hex** | R0 = 0x00000000, R1 = 0xFFFFFFFB (-5) |
| **Inspection Notes** | Verify that 0 - 5 = -5 (0xFFFFFFFB in 2's complement representation). |

---

## Additional Exercise 2: Verify All Processor Condition Flags (N, Z, C, V)

### Aim / Problem Statement
Add and subtract two 32-bit numbers and check all flags (Negative, Zero, Carry, Overflow) with appropriate test data.

### Algorithm / Logic

- **Step 1: Zero Flag (Z=1): Execute SUBS on equal numbers (5 - 5 = 0).
- **Step 2: Negative Flag (N=1): Execute SUBS where minuend < subtrahend (3 - 7 = -4, bit 31 is 1).
- **Step 3: Carry Flag (C=1): Execute ADDS causing unsigned overflow (0xFFFFFFFF + 1 = 0).
- **Step 4: Overflow Flag (V=1): Execute ADDS on large positive numbers (0x7FFFFFFF + 1 = 0x80000000, positive + positive = negative).

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab2/07_add_ex2_verify_nzcv_flags.s`](assembly/lab2/07_add_ex2_verify_nzcv_flags.s)

```armasm
; Program: Verification of N, Z, C, V Flags in xPSR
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
    ; 1. Generate Zero Flag (Z = 1)
    MOV R0, #5
    MOV R1, #5
    SUBS R2, R0, R1     ; R2 = 0 -> Z=1, C=1, N=0, V=0
    ; 2. Generate Negative Flag (N = 1)
    MOV R0, #3
    MOV R1, #7
    SUBS R2, R0, R1     ; R2 = -4 (0xFFFFFFFC) -> N=1, Z=0, C=0, V=0
    ; 3. Generate Carry Flag (C = 1)
    LDR R0, =0xFFFFFFFF
    MOV R1, #1
    ADDS R2, R0, R1     ; R2 = 0x00000000 -> C=1, Z=1, N=0, V=0
    ; 4. Generate Overflow Flag (V = 1)
    LDR R0, =0x7FFFFFFF ; Maximum signed 32-bit positive integer
    MOV R1, #1
    ADDS R2, R0, R1     ; R2 = 0x80000000 -> V=1, N=1, Z=0, C=0
STOP
    B STOP
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | Observe xPSR register in Keil Register Window after single-stepping each instruction |
| **Memory Window** | Core Register xPSR / APSR |
| **Little-Endian Hex** | Z=1 (bit 30), N=1 (bit 31), C=1 (bit 29), V=1 (bit 28) |
| **Inspection Notes** | In Keil µVision4 debugger, the status flags N, Z, C, V are displayed directly at the top of the Registers pane. |

---
