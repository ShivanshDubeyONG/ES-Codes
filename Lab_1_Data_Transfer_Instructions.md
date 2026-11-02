# LAB 1: DATA TRANSFER INSTRUCTIONS

**Course:** IT 3144 Embedded Systems | **Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4

### Lab Learning Objectives & Execution Guidelines

- Understand the ARM Cortex-M3 register model and Keil µVision4 assembly layout.
- Master data transfer instructions (LDR, STR, LDRB, STRB) and ARM addressing modes (Register Indirect, Pre-indexed with
- writeback, Post-indexed).
- Perform non-overlapping and overlapping block memory transfers in LPC1768 on-chip SRAM (0x10000000).
- Analyze memory alignment effects using the ALIGN assembler directive.

> [!TIP]
> LPC1768 On-Chip SRAM begins at 0x10000000. Data areas defined with 'AREA data, DATA, READWRITE' are located here.

> [!TIP]
> Do NOT use 0x40000000 for data variables; 0x40000000 is peripheral APB space, not general RAM.

> [!TIP]
> In Keil Memory Window 1, enter '0x10000000' and right-click to choose 'Hex / Decimal' or byte view.

## Table of Contents

- [Solved Exercise: Copy 32-bit Data from Code Memory to Data Memory](#solved-exercise-copy-32-bit-data-from-code-memory-to-data-memory) ([`.s file`](assembly/lab1/01_solved_copy_32bit_rom_to_ram.s))
- [Lab Exercise 1: Transfer 32-bit Number Between Data Memory Locations](#lab-exercise-1-transfer-32-bit-number-between-data-memory-locations) ([`.s file`](assembly/lab1/02_ex1_transfer_data_memory.s))
- [Lab Exercise 2(a): Block Transfer of Ten 32-bit Numbers (Non-Overlapping)](#lab-exercise-2-a-block-transfer-of-ten-32-bit-numbers-non-overlapping) ([`.s file`](assembly/lab1/03_ex2a_block_transfer_non_overlapping.s))
- [Lab Exercise 2(b): Block Transfer of Ten 32-bit Numbers (Overlapping)](#lab-exercise-2-b-block-transfer-of-ten-32-bit-numbers-overlapping) ([`.s file`](assembly/lab1/04_ex2b_block_transfer_overlapping.s))
- [Lab Exercise 3: Reverse an Array of Ten 32-bit Numbers in Memory](#lab-exercise-3-reverse-an-array-of-ten-32-bit-numbers-in-memory) ([`.s file`](assembly/lab1/05_ex3_reverse_array_10_words.s))
- [Additional Exercise 1: Memory Storage with ALIGN Directives (No ALIGN, ALIGN=2,](#additional-exercise-1-memory-storage-with-align-directives-no-align-align-2) ([`.s file`](assembly/lab1/06_add_ex1_memory_alignment.s))
- [Additional Exercise 2: Block Transfer Using Pre-Indexing Mode with Writeback](#additional-exercise-2-block-transfer-using-pre-indexing-mode-with-writeback) ([`.s file`](assembly/lab1/07_add_ex2_pre_indexing_writeback.s))

---

## Solved Exercise: Copy 32-bit Data from Code Memory to Data Memory

### Aim / Problem Statement
Write an ARM assembly language program to copy a 32-bit data item from code memory (Flash ROM) to data memory (SRAM).

### Algorithm / Logic

- **Step 1: Define the vector table with initial stack pointer (0x10001000) and Reset_Handler.
- **Step 2: Load the address of source constant SRC in code memory into R0 using pseudo-instruction LDR R0, =SRC.
- **Step 3: Load the destination address DST in data memory (SRAM) into R1 using LDR R1, =DST.
- **Step 4: Read the 32-bit word from [R0] into temporary register R3 using LDR R3, [R0].
- **Step 5: Store the 32-bit word from R3 into [R1] using STR R3, [R1].
- **Step 6: Enter an infinite loop STOP B STOP to halt execution.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/01_solved_copy_32bit_rom_to_ram.s`](assembly/lab1/01_solved_copy_32bit_rom_to_ram.s)

```armasm
; Program: Copy 32-bit Data from Code to Data Memory
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000      ; Initial Stack Pointer (MSP) for LPC1768
    DCD Reset_Handler   ; Reset Vector
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =SRC        ; Load address of source in ROM
    LDR R1, =DST        ; Load address of destination in RAM
    LDR R3, [R0]        ; Read 32-bit data from [R0]
    STR R3, [R1]        ; Store 32-bit data into [R1]
STOP
    B STOP              ; Infinite halt loop
SRC DCD 0x12345678      ; 32-bit source constant in Flash
    AREA mydata, DATA, READWRITE
DST DCD 0               ; 32-bit destination variable in SRAM
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = &SRC (e.g. 0x00000018), R1 = 0x10000000 (&DST), R3 = 0x12345678 |
| **Memory Window** | 0x10000000 (&DST) |
| **Little-Endian Hex** | 78 56 34 12 |
| **Inspection Notes** | In ARM Little-Endian architecture, LSB (0x78) is stored at lower address 0x10000000, MSB (0x12) at<br>0x10000003. |

---

## Lab Exercise 1: Transfer 32-bit Number Between Data Memory Locations

### Aim / Problem Statement
Write an ARM assembly language program to transfer a 32-bit number from one location in data memory to another location in data memory.

### Algorithm / Logic

- **Step 1: Allocate source location SRC_DATA initialized to 0xAABBCCDD and destination DST_DATA initialized to 0 in READWRITE data memory.
- **Step 2: Load address of SRC_DATA into R0 and address of DST_DATA into R1.
- **Step 3: Load the 32-bit data from [R0] into R2.
- **Step 4: Store the data from R2 into [R1].
- **Step 5: Halt execution in terminal loop.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/02_ex1_transfer_data_memory.s`](assembly/lab1/02_ex1_transfer_data_memory.s)

```armasm
; Program: Transfer 32-bit Number Between Data Memory Locations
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
    LDR R0, =SRC_DATA   ; Address of source in SRAM
    LDR R1, =DST_DATA   ; Address of destination in SRAM
    LDR R2, [R0]        ; Load 32-bit word into R2
    STR R2, [R1]        ; Store 32-bit word into [R1]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SRC_DATA DCD 0xAABBCCDD ; Source variable
DST_DATA DCD 0x00000000 ; Destination variable
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x10000000 (&SRC_DATA), R1 = 0x10000004 (&DST_DATA), R2 = 0xAABBCCDD |
| **Memory Window** | 0x10000004 (&DST_DATA) |
| **Little-Endian Hex** | DD CC BB AA |
| **Inspection Notes** | Verify both 0x10000000 and 0x10000004 hold identical 32-bit contents after execution. |

---

## Lab Exercise 2(a): Block Transfer of Ten 32-bit Numbers (Non-Overlapping)

### Aim / Problem Statement
Write an ARM assembly language program to transfer a block of ten 32-bit numbers from code memory to data memory (non-overlapping).

### Algorithm / Logic

- **Step 1: Load pointer to source block in ROM into R0.
- **Step 2: Load pointer to destination block in SRAM into R1.
- **Step 3: Initialize loop counter R2 = 10.
- **Step 4: In loop: read 32-bit word from [R0] with post-increment by 4 (LDR R3, [R0], #4).
- **Step 5: Store 32-bit word into [R1] with post-increment by 4 (STR R3, [R1], #4).
- **Step 6: Decrement loop counter using SUBS R2, R2, #1 and branch if not zero (BNE).

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/03_ex2a_block_transfer_non_overlapping.s`](assembly/lab1/03_ex2a_block_transfer_non_overlapping.s)

```armasm
; Program: Non-overlapping Block Transfer of 10 Words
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
    LDR R0, =SRC_BLOCK  ; Source block pointer (ROM)
    LDR R1, =DST_BLOCK  ; Destination block pointer (RAM)
    MOV R2, #10         ; Counter = 10 elements
COPY_LOOP
    LDR R3, [R0], #4    ; Read word from [R0] and R0 += 4
    STR R3, [R1], #4    ; Store word to [R1] and R1 += 4
    SUBS R2, R2, #1     ; Decrement count and update flags
    BNE COPY_LOOP       ; Repeat until 10 words copied
STOP
    B STOP
SRC_BLOCK DCD 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A
    AREA mydata, DATA, READWRITE
DST_BLOCK SPACE 40      ; Reserve 40 bytes (10 words) in SRAM
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = &SRC_BLOCK + 40, R1 = 0x10000028, R2 = 0x00000000, R3 = 0x0000000A |
| **Memory Window** | 0x10000000 to 0x10000027 |
| **Little-Endian Hex** | 01 00 00 00 02 00 00 00 03 00 00 00 ... 0A 00 00 00 |
| **Inspection Notes** | Inspect 40 contiguous bytes in Memory 1. Each word is incremented by 1. |

---

## Lab Exercise 2(b): Block Transfer of Ten 32-bit Numbers (Overlapping)

### Aim / Problem Statement
Write an ARM assembly language program to transfer a block of ten 32-bit numbers when the source and destination blocks are overlapping in data memory.

### Algorithm / Logic

- **Step 1: When destination address is higher than source address (DST > SRC), forward copying overwrites yet-to-be-copied data.
- **Step 2: Solution: Copy from the last element backwards (N-th element down to 1st).
- **Step 3: Point R0 to end of source: R0 = SRC_DATA + (9 * 4).
- **Step 4: Point R1 to end of destination: R1 = DST_DATA + (9 * 4).
- **Step 5: Loop 10 times: read with post-decrement by 4 (LDR R3, [R0], #-4), store with post-decrement (STR R3, [R1], #-4).

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/04_ex2b_block_transfer_overlapping.s`](assembly/lab1/04_ex2b_block_transfer_overlapping.s)

```armasm
; Program: Overlapping Block Transfer (Backward Copy)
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
    ; Transfer 10 words from SRC_DATA to DST_DATA (overlapping by 8 words)
    LDR R0, =SRC_DATA + (9 * 4)     ; Point to last element of source
    LDR R1, =SRC_DATA + 8 + (9 * 4)   ; Point to last element of dest
    MOV R2, #10                     ; Count = 10
BACKWARD_LOOP
    LDR R3, [R0], #-4               ; Read word and decrement pointer by 4
    STR R3, [R1], #-4               ; Store word and decrement pointer by 4
    SUBS R2, R2, #1                 ; Decrement counter
    BNE BACKWARD_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SRC_DATA DCD 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88, 0x99, 0xAA
EXTRA    SPACE 8                    ; Extra space for shifted overlapping block
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x10000000 - 4, R1 = 0x10000008 - 4, R2 = 0x00000000 |
| **Memory Window** | 0x10000008 (Destination start) |
| **Little-Endian Hex** | 11 00 00 00 22 00 00 00 ... AA 00 00 00 |
| **Inspection Notes** | Backward copy guarantees no data corruption even though destination starts 2 words inside source. |

---

## Lab Exercise 3: Reverse an Array of Ten 32-bit Numbers in Memory

### Aim / Problem Statement
Write an ARM assembly language program to reverse an array of ten 32-bit numbers in memory.

### Algorithm / Logic

- **Step 1: Initialize two pointers: left pointer R0 pointing to first element (ARRAY), right pointer R1 pointing to last element (ARRAY + 36).
- **Step 2: Set swap counter R2 = 5 (N / 2).
- **Step 3: In loop: read left element into R3 and right element into R4.
- **Step 4: Write right element into left address: STR R4, [R0], #4.
- **Step 5: Write left element into right address: STR R3, [R1], #-4.
- **Step 6: Decrement swap counter until 0.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/05_ex3_reverse_array_10_words.s`](assembly/lab1/05_ex3_reverse_array_10_words.s)

```armasm
; Program: Reverse an Array of 10 Words in Memory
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
    LDR R0, =ARRAY           ; Left pointer (&ARRAY[0])
    LDR R1, =ARRAY + (9 * 4) ; Right pointer (&ARRAY[9])
    MOV R2, #5               ; Number of swaps (10 / 2)
REV_LOOP
    LDR R3, [R0]             ; Load left element
    LDR R4, [R1]             ; Load right element
    STR R4, [R0], #4         ; Store right at left, increment left ptr
    STR R3, [R1], #-4        ; Store left at right, decrement right ptr
    SUBS R2, R2, #1
    BNE REV_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
ARRAY DCD 0x10, 0x20, 0x30, 0x40, 0x50, 0x60, 0x70, 0x80, 0x90, 0xA0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = &ARRAY + 20, R1 = &ARRAY + 16, R2 = 0x00000000 |
| **Memory Window** | 0x10000000 (&ARRAY) |
| **Little-Endian Hex** | A0 00 00 00 90 00 00 00 80 00 00 00 ... 10 00 00 00 |
| **Inspection Notes** | Verify in-place reversal: first word is 0xA0 and 10th word is 0x10. |

---

## Additional Exercise 1: Memory Storage with ALIGN Directives (No ALIGN, ALIGN=2,

### Aim / Problem Statement
Store two byte values in memory when: (a) No ALIGN directive is used, (b) ALIGN = 2, (c) ALIGN = 4, and observe padding.

### Algorithm / Logic

- **Step 1: Define byte pairs with DCB under different ALIGN boundaries.
- **Step 2: Load each byte using LDRB and inspect the memory layout.
- **Step 3: Observe that without ALIGN, bytes are packed contiguously. ALIGN 2 aligns to 2-byte boundaries (2^1). ALIGN 4 aligns to 4-byte boundaries (2^2).

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/06_add_ex1_memory_alignment.s`](assembly/lab1/06_add_ex1_memory_alignment.s)

```armasm
; Program: Memory Alignment Demonstration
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
    LDR R0, =B1
    LDRB R1, [R0]
    LDR R2, =B3
    LDRB R3, [R2]
    LDR R4, =B5
    LDRB R5, [R4]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
    ; Case a: No ALIGN directive
B1  DCB 0xAA
B2  DCB 0xBB
    ; Case b: ALIGN = 2 (aligns to next 2-byte boundary)
    ALIGN 2
B3  DCB 0xCC
B4  DCB 0xDD
    ; Case c: ALIGN = 4 (aligns to next 4-byte word boundary)
    ALIGN 4
B5  DCB 0xEE
B6  DCB 0xFF
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0xAA, R3 = 0xCC, R5 = 0xEE |
| **Memory Window** | 0x10000000 (&B1) |
| **Little-Endian Hex** | AA BB CC DD 00 00 EE FF (or with padding zeros) |
| **Inspection Notes** | Notice padding bytes inserted by armasm to align B5 onto a 4-byte boundary. |

---

## Additional Exercise 2: Block Transfer Using Pre-Indexing Mode with Writeback

### Aim / Problem Statement
Repeat non-overlapping block transfer of ten 32-bit numbers using pre-indexing mode with writeback [R0, #4]!.

### Algorithm / Logic

- **Step 1: Adjust starting pointers backwards by 4 bytes: R0 = SRC_BLOCK - 4, R1 = DST_BLOCK - 4.
- **Step 2: Initialize counter R2 = 10.
- **Step 3: Execute pre-indexed load with writeback: LDR R3, [R0, #4]!.
- **Step 4: Execute pre-indexed store with writeback: STR R3, [R1, #4]!.
- **Step 5: Loop until counter reaches zero.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab1/07_add_ex2_pre_indexing_writeback.s`](assembly/lab1/07_add_ex2_pre_indexing_writeback.s)

```armasm
; Program: Block Transfer Using Pre-Indexing Mode with Writeback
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
    LDR R0, =SRC_BLOCK - 4   ; Offset pointer by -4
    LDR R1, =DST_BLOCK - 4   ; Offset pointer by -4
    MOV R2, #10              ; Count
PRE_INDEX_LOOP
    LDR R3, [R0, #4]!        ; R0 += 4, then load from [R0]
    STR R3, [R1, #4]!        ; R1 += 4, then store to [R1]
    SUBS R2, R2, #1
    BNE PRE_INDEX_LOOP
STOP
    B STOP
SRC_BLOCK DCD 0x11111111, 0x22222222, 0x33333333, 0x44444444, 0x55555555
          DCD 0x66666666, 0x77777777, 0x88888888, 0x99999999, 0xAAAAAAAA
    AREA mydata, DATA, READWRITE
DST_BLOCK SPACE 40
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = &SRC_BLOCK + 36, R1 = &DST_BLOCK + 36, R2 = 0x00000000 |
| **Memory Window** | 0x10000000 (&DST_BLOCK) |
| **Little-Endian Hex** | 11 11 11 11 22 22 22 22 ... AA AA AA AA |
| **Inspection Notes** | Verify that pre-indexed writeback correctly updates pointer before each read/write. |

---
