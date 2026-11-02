# LAB 5: SORTING AND SEARCHING PROGRAMS

**Course:** IT 3144 Embedded Systems | **Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4

### Lab Learning Objectives & Execution Guidelines

- Implement sorting algorithms in ARM Cortex-M3 assembly: Bubble Sort and Selection Sort.
- Implement recursive subroutines with ARM stack frame preservation (PUSH/POP of LR and registers).
- Perform Linear Search on arrays with index/sentinel return values.
- Master Stack models: Fully Ascending (FA) and Fully Descending (FD) stack operations using STM and LDM variants.

> [!TIP]
> ARM Cortex-M3 default hardware stack is Fully Descending (FD), accessed via PUSH / POP or STMDB / LDMIA.

> [!TIP]
> For recursive functions, ALWAYS save the Link Register (LR) on entry and restore it before BX LR.

> [!TIP]
> Array elements must be allocated as DCD (32-bit words) or accessed with appropriate byte/halfword instructions.

## Table of Contents

- [Solved Exercise: Bubble Sort an Array of Ten 32-bit Numbers](#solved-exercise-bubble-sort-an-array-of-ten-32-bit-numbers) ([`.s file`](assembly/lab5/01_solved_bubble_sort_10_words.s))
- [Lab Exercise 1: Sort an Array Using Selection Sort](#lab-exercise-1-sort-an-array-using-selection-sort) ([`.s file`](assembly/lab5/02_ex1_selection_sort_10_words.s))
- [Lab Exercise 2: Factorial of an Unsigned Number Using Recursion](#lab-exercise-2-factorial-of-an-unsigned-number-using-recursion) ([`.s file`](assembly/lab5/03_ex2_recursive_factorial.s))
- [Lab Exercise 3: Linear Search in an Array of Ten 32-bit Numbers](#lab-exercise-3-linear-search-in-an-array-of-ten-32-bit-numbers) ([`.s file`](assembly/lab5/04_ex3_linear_search_10_words.s))
- [Lab Exercise 4: Sort R1–R10 in Fully Ascending (FA) Stack Using Selection Sort](#lab-exercise-4-sort-r1-r10-in-fully-ascending-fa-stack-using-selection-sort) ([`.s file`](assembly/lab5/05_ex4_stack_sort_fully_ascending.s))
- [Additional Exercise 1: Sort R1–R10 in Fully Descending (FD) Stack Using STMDB and LDM](#additional-exercise-1-sort-r1-r10-in-fully-descending-fd-stack-using-stmdb-and-ldm) ([`.s file`](assembly/lab5/06_add_ex1_stack_sort_fully_descending.s))
- [Additional Exercise 2: Count Even/Odd Numbers and Numbers Greater Than 10](#additional-exercise-2-count-even-odd-numbers-and-numbers-greater-than-10) ([`.s file`](assembly/lab5/07_add_ex2_count_even_odd_greater_10.s))

---

## Solved Exercise: Bubble Sort an Array of Ten 32-bit Numbers

### Aim / Problem Statement
Write an ARM assembly language program to sort a list of ten 32-bit numbers using Bubble Sort.

### Algorithm / Logic

- **Step 1: Copy array from code Flash ROM to data SRAM to allow read/write in-place sorting.
- **Step 2: Initialize outer loop counter R9 = 9 (N - 1 passes).
- **Step 3: In each outer pass, reset array pointer R5 to start of RAM buffer and set inner comparison counter R4 = R9.
- **Step 4: Compare adjacent elements: LDR R6, [R5] and LDR R7, [R5, #4].
- **Step 5: If R6 > R7 (CMP R6, R7 with BHI/BLS), swap the two elements in memory.
- **Step 6: Advance pointer by 4 bytes. Repeat inner comparisons until R4 == 0. Decrement outer pass counter until R9 == 0.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/01_solved_bubble_sort_10_words.s`](assembly/lab5/01_solved_bubble_sort_10_words.s)

```armasm
; Program: Bubble Sort on Array of 10 Words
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
    ; 1. Copy array from ROM to RAM
    LDR R0, =LIST_ROM
    LDR R1, =LIST_RAM
    MOV R2, #10
COPY_ARR
    LDR R3, [R0], #4
    STR R3, [R1], #4
    SUBS R2, R2, #1
    BNE COPY_ARR
    ; 2. Bubble Sort in RAM
    MOV R9, #9          ; Outer loop passes (N - 1)
OUTER_PASS
    LDR R5, =LIST_RAM   ; Pointer to start of array
    MOV R4, R9          ; Number of comparisons in this pass
INNER_COMP
    LDR R6, [R5]        ; Current element
    LDR R7, [R5, #4]    ; Next element
    CMP R6, R7          ; Compare adjacent pair
    BLS NO_SWAP         ; If current <= next, do not swap
    ; Swap elements in memory
    STR R7, [R5]
    STR R6, [R5, #4]
NO_SWAP
    ADD R5, R5, #4      ; Advance pointer
    SUBS R4, R4, #1     ; Decrement comparison counter
    BNE INNER_COMP
    SUBS R9, R9, #1     ; Decrement outer pass counter
    BNE OUTER_PASS
STOP
    B STOP
LIST_ROM DCD 0x33, 0x10, 0x56, 0x05, 0x77, 0x24, 0x01, 0x21, 0x87, 0x04
    AREA mydata, DATA, READWRITE
LIST_RAM SPACE 40       ; 10 words (40 bytes)
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R9 = 0x00000000, R4 = 0x00000000 |
| **Memory Window** | 0x10000000 (&LIST_RAM) |
| **Little-Endian Hex** | 01 00 00 00 04 00 00 00 05 00 00 00 10 00 00 00 21 00 00 00 24 00 00 00 33 00 00 00 56 00 00 00 77 00 00 00<br>87 00 00 00 |
| **Inspection Notes** | Original array: 0x33, 0x10, 0x56... Sorted in strictly ascending order. |

---

## Lab Exercise 1: Sort an Array Using Selection Sort

### Aim / Problem Statement
Write an ARM assembly language program to sort an array of ten 32-bit numbers using Selection Sort.

### Algorithm / Logic

- **Step 1: Initialize outer index i = 0 from 0 to N-2.
- **Step 2: For each i, assume minimum element is at index i: Min_Ptr = &A[i], Min_Val = A[i].
- **Step 3: Inner loop j from i+1 to N-1: if A[j] < Min_Val, update Min_Ptr = &A[j] and Min_Val = A[j].
- **Step 4: After inner loop, swap element at A[i] with element at Min_Ptr.
- **Step 5: Increment i and repeat until array is sorted.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/02_ex1_selection_sort_10_words.s`](assembly/lab5/02_ex1_selection_sort_10_words.s)

```armasm
; Program: Selection Sort on 10 Words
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
    LDR R0, =SEL_ARRAY
    MOV R2, #0          ; Outer index i = 0
SEL_OUTER
    CMP R2, #9          ; i < N - 1
    BGE SEL_DONE
    ADD R3, R0, R2, LSL #2 ; Pointer to A[i]
    MOV R4, R3          ; Min_Ptr = &A[i]
    LDR R5, [R4]        ; Min_Val = A[i]
    ADD R6, R2, #1      ; Inner index j = i + 1
SEL_INNER
    CMP R6, #10         ; j < N
    BGE DO_SWAP
    ADD R7, R0, R6, LSL #2 ; Pointer to A[j]
    LDR R8, [R7]        ; A[j]
    CMP R8, R5
    BHS SKIP_MIN
    MOV R4, R7          ; New Min_Ptr
    MOV R5, R8          ; New Min_Val
SKIP_MIN
    ADD R6, R6, #1
    B SEL_INNER
DO_SWAP
    ; Swap A[i] and Min_Val
    LDR R8, [R3]
    STR R5, [R3]
    STR R8, [R4]
    ADD R2, R2, #1
    B SEL_OUTER
SEL_DONE
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SEL_ARRAY DCD 0x45, 0x12, 0x89, 0x03, 0x67, 0x23, 0x55, 0x11, 0x90, 0x08
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R2 = 0x00000009 |
| **Memory Window** | 0x10000000 (&SEL_ARRAY) |
| **Little-Endian Hex** | 03 00 00 00 08 00 00 00 11 00 00 00 12 00 00 00 23 00 00 00 45 00 00 00 55 00 00 00 67 00 00 00 89 00 00 00<br>90 00 00 00 |
| **Inspection Notes** | Verify Selection Sort achieves ascending order with minimum value (0x03) at index 0. |

---

## Lab Exercise 2: Factorial of an Unsigned Number Using Recursion

### Aim / Problem Statement
Write an ARM assembly language program to find the factorial of an unsigned number using recursion.

### Algorithm / Logic

- **Step 1: Subroutine FACTORIAL accepts parameter n in R0.
- **Step 2: Base Case: If n <= 1, return 1 in R0.
- **Step 3: Recursive Case: Save current n and return address LR onto the stack using PUSH {R0, LR}.
- **Step 4: Decrement parameter: SUB R0, R0, #1.
- **Step 5: Make recursive call: BL FACTORIAL.
- **Step 6: Restore original n into R1 and return address into LR: POP {R1, LR}.
- **Step 7: Compute: R0 = R0 * R1. Return via BX LR.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/03_ex2_recursive_factorial.s`](assembly/lab5/03_ex2_recursive_factorial.s)

```armasm
; Program: Recursive Factorial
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
    MOV R0, #5          ; Compute 5!
    BL FACTORIAL
    LDR R1, =FACT_RES
    STR R0, [R1]        ; Store result
STOP
    B STOP
FACTORIAL
    PUSH {R0, LR}       ; Preserve n and Link Register on stack
    CMP R0, #1
    BHI REC_STEP
    MOV R0, #1          ; Base case: 0! or 1! = 1
    POP {R1, LR}        ; Clean stack
    BX LR               ; Return
REC_STEP
    SUB R0, R0, #1      ; Argument n - 1
    BL FACTORIAL        ; Recursive call: Factorial(n - 1)
    POP {R1, LR}        ; Restore saved n into R1, restore LR
    MUL R0, R0, R1      ; R0 = Factorial(n - 1) * n
    BX LR               ; Return to caller
    AREA mydata, DATA, READWRITE
FACT_RES DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x00000078 (120 decimal) |
| **Memory Window** | 0x10000000 (&FACT_RES) |
| **Little-Endian Hex** | 78 00 00 00 |
| **Inspection Notes** | 5! = 120 = 0x78. Verify stack pointer SP decrements and restores back to 0x10001000. |

---

## Lab Exercise 3: Linear Search in an Array of Ten 32-bit Numbers

### Aim / Problem Statement
Write an ARM assembly language program to search for an element in an array of ten 32-bit numbers using Linear Search.

### Algorithm / Logic

- **Step 1: Load base address of array into R0 and search target key into R1.
- **Step 2: Initialize counter R2 = 10, index R3 = 0.
- **Step 3: In loop: compare element [R0], #4 with key R1.
- **Step 4: If match found (BEQ FOUND), R3 holds the 0-based array index.
- **Step 5: If counter exhausts without match, set R3 = 0xFFFFFFFF (-1).
- **Step 6: Store result index into FOUND_INDEX in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/04_ex3_linear_search_10_words.s`](assembly/lab5/04_ex3_linear_search_10_words.s)

```armasm
; Program: Linear Search in Array of 10 Words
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
    LDR R0, =SEARCH_LIST
    LDR R1, =0x00000055 ; Search key
    MOV R2, #10         ; Array size
    MOV R3, #0          ; Index counter
SEARCH_LOOP
    CMP R2, #0
    BEQ NOT_FOUND
    LDR R4, [R0], #4
    CMP R4, R1
    BEQ FOUND
    ADD R3, R3, #1      ; Increment index
    SUBS R2, R2, #1
    B SEARCH_LOOP
NOT_FOUND
    MOV R3, #0xFFFFFFFF ; Return -1 if not found
FOUND
    LDR R5, =FOUND_INDEX
    STR R3, [R5]
STOP
    B STOP
SEARCH_LIST DCD 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88, 0x99, 0xAA
    AREA mydata, DATA, READWRITE
FOUND_INDEX DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x00000055, R3 = 0x00000004 (Index 4) |
| **Memory Window** | 0x10000000 (&FOUND_INDEX) |
| **Little-Endian Hex** | 04 00 00 00 |
| **Inspection Notes** | Target 0x55 resides at index 4 (5th element). If key is not present, index is 0xFFFFFFFF. |

---

## Lab Exercise 4: Sort R1–R10 in Fully Ascending (FA) Stack Using Selection Sort

### Aim / Problem Statement
Assume ten 32-bit numbers are stored in registers R1-R10. Sort these numbers in a Fully Ascending (FA) stack using Selection Sort and restore back into registers using STM and LDMDB.

### Algorithm / Logic

- **Step 1: In Fully Ascending (FA) stack: stack grows towards higher memory; SP points to last item pushed.
- **Step 2: Push registers R1-R10 to memory buffer using STMIA R0!, {R1-R10}.
- **Step 3: Execute selection sort on the 10 words in the buffer.
- **Step 4: Restore sorted values into registers using LDMDB R0, {R1-R10} where R0 points to the top of the stack.
- **Step 5: Verify registers R1 through R10 contain sorted values.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/05_ex4_stack_sort_fully_ascending.s`](assembly/lab5/05_ex4_stack_sort_fully_ascending.s)

```armasm
; Program: Fully Ascending (FA) Stack Sort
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
    ; 1. Load unsorted data into R1-R10
    MOV R1, #0x50
    MOV R2, #0x20
    MOV R3, #0x80
    MOV R4, #0x10
    MOV R5, #0x40
    MOV R6, #0x70
    MOV R7, #0x30
    MOV R8, #0x90
    MOV R9, #0x60
    MOV R10, #0x05
    ; 2. Push to FA Stack buffer using STM
    LDR R0, =STACK_BASE
    STMIA R0!, {R1-R10}  ; R0 points to STACK_BASE + 40 after store
    ; 3. Selection sort in buffer
    LDR R0, =STACK_BASE
    MOV R11, #0         ; Outer index i
FA_OUTER
    CMP R11, #9
    BGE FA_RELOAD
    ADD R12, R0, R11, LSL #2
    MOV R1, R12         ; Min_Ptr
    LDR R2, [R1]        ; Min_Val
    ADD R3, R11, #1     ; Inner index j
FA_INNER
    CMP R3, #10
    BGE FA_SWAP
    ADD R4, R0, R3, LSL #2
    LDR R5, [R4]
    CMP R5, R2
    BHS FA_SKIP
    MOV R1, R4
    MOV R2, R5
FA_SKIP
    ADD R3, R3, #1
    B FA_INNER
FA_SWAP
    LDR R5, [R12]
    STR R2, [R12]
    STR R5, [R1]
    ADD R11, R11, #1
    B FA_OUTER
FA_RELOAD
    ; 4. Pop sorted data using LDMDB
    LDR R0, =STACK_BASE + 40
    LDMDB R0, {R1-R10}  ; Restore sorted values into R1-R10
STOP
    B STOP
    AREA mydata, DATA, READWRITE
STACK_BASE SPACE 40
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x05, R2 = 0x10, R3 = 0x20, R4 = 0x30, R5 = 0x40, R6 = 0x50, R7 = 0x60, R8 = 0x70, R9 = 0x80, R10 =<br>0x90 |
| **Memory Window** | Register File R1 to R10 |
| **Little-Endian Hex** | R1: 0x05 ... R10: 0x90 |
| **Inspection Notes** | Verify all 10 registers are sorted in strictly ascending order upon reaching STOP. |

---

## Additional Exercise 1: Sort R1–R10 in Fully Descending (FD) Stack Using STMDB and LDM

### Aim / Problem Statement
Repeat the previous exercise for a Fully Descending (FD) stack using STMDB and LDM instructions.

### Algorithm / Logic

- **Step 1: In Fully Descending (FD) stack: stack grows towards lower memory; SP points to last item pushed.
- **Step 2: Push registers R1-R10 to stack using STMDB SP!, {R1-R10}.
- **Step 3: Sort the numbers in the stack buffer in ascending order.
- **Step 4: Pop sorted values back into R1-R10 using LDMIA SP!, {R1-R10}.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/06_add_ex1_stack_sort_fully_descending.s`](assembly/lab5/06_add_ex1_stack_sort_fully_descending.s)

```armasm
; Program: Fully Descending (FD) Stack Sort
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
    ; 1. Load unsorted data into R1-R10
    MOV R1, #0x99
    MOV R2, #0x11
    MOV R3, #0x55
    MOV R4, #0x22
    MOV R5, #0x88
    MOV R6, #0x44
    MOV R7, #0x77
    MOV R8, #0x33
    MOV R9, #0x66
    MOV R10, #0x02
    ; 2. Push to FD stack using STMDB
    LDR SP, =STACK_TOP
    STMDB SP!, {R1-R10} ; Pre-decrement SP and store
    ; SP now points to start of array: STACK_TOP - 40
    MOV R0, SP
    MOV R11, #0         ; Outer index
FD_OUTER
    CMP R11, #9
    BGE FD_RELOAD
    ADD R12, R0, R11, LSL #2
    MOV R1, R12
    LDR R2, [R1]
    ADD R3, R11, #1
FD_INNER
    CMP R3, #10
    BGE FD_SWAP
    ADD R4, R0, R3, LSL #2
    LDR R5, [R4]
    CMP R5, R2
    BHS FD_SKIP
    MOV R1, R4
    MOV R2, R5
FD_SKIP
    ADD R3, R3, #1
    B FD_INNER
FD_SWAP
    LDR R5, [R12]
    STR R2, [R12]
    STR R5, [R1]
    ADD R11, R11, #1
    B FD_OUTER
FD_RELOAD
    ; 3. Pop sorted data using LDM (LDMIA)
    LDMIA SP!, {R1-R10} ; Restore sorted data
STOP
    B STOP
    AREA mydata, DATA, READWRITE
    SPACE 40
STACK_TOP SPACE 4
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x02, R2 = 0x11, R3 = 0x22, R4 = 0x33, R5 = 0x44, R6 = 0x55, R7 = 0x66, R8 = 0x77, R9 = 0x88, R10 =<br>0x99 |
| **Memory Window** | Registers R1 to R10 |
| **Little-Endian Hex** | R1: 0x02 ... R10: 0x99 |
| **Inspection Notes** | Verify that SP is decremented during push and correctly restored upon LDMIA. |

---

## Additional Exercise 2: Count Even/Odd Numbers and Numbers Greater Than 10

### Aim / Problem Statement
Write an ARM assembly language program containing a list of numbers that calculates: a) Count of Even and Odd numbers, b) Count of numbers greater than 10.

### Algorithm / Logic

- **Step 1: Initialize three counters: R1 = 0 (Even), R2 = 0 (Odd), R3 = 0 (Greater than 10).
- **Step 2: Loop through array of 10 numbers:
- **Step 3: Test LSB using TST R5, #0x01: if 0, increment Even counter; else increment Odd counter.
- **Step 4: Compare value with 10 using CMP R5, #10: if BHI, increment Greater than 10 counter.
- **Step 5: Store all three counters into RESULTS in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab5/07_add_ex2_count_even_odd_greater_10.s`](assembly/lab5/07_add_ex2_count_even_odd_greater_10.s)

```armasm
; Program: Count Even, Odd, and Greater Than 10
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
    LDR R0, =NUM_ARRAY
    MOV R1, #0          ; Even counter
    MOV R2, #0          ; Odd counter
    MOV R3, #0          ; Greater than 10 counter
    MOV R4, #10         ; Array size
EVAL_LOOP
    LDR R5, [R0], #4    ; Load element
    ; Check Even / Odd
    TST R5, #0x01
    BNE COUNT_ODD
    ADD R1, R1, #1
    B CHECK_GT10
COUNT_ODD
    ADD R2, R2, #1
CHECK_GT10
    CMP R5, #10
    BLS NEXT_ITEM
    ADD R3, R3, #1
NEXT_ITEM
    SUBS R4, R4, #1
    BNE EVAL_LOOP
    ; Store results in memory
    LDR R6, =RESULTS
    STR R1, [R6]        ; Store Even count
    STR R2, [R6, #4]    ; Store Odd count
    STR R3, [R6, #8]    ; Store Greater than 10 count
STOP
    B STOP
NUM_ARRAY DCD 4, 15, 2, 8, 23, 10, 11, 6, 42, 9
    AREA mydata, DATA, READWRITE
RESULTS DCD 0, 0, 0     ; Even, Odd, Greater_10
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 6 (Even), R2 = 4 (Odd), R3 = 4 (Greater than 10) |
| **Memory Window** | 0x10000000 (&RESULTS) |
| **Little-Endian Hex** | 06 00 00 00 04 00 00 00 04 00 00 00 |
| **Inspection Notes** | Even numbers (4,2,8,10,6,42 = 6). Odd numbers (15,23,11,9 = 4). Numbers > 10 (15,23,11,42 = 4). |

---
