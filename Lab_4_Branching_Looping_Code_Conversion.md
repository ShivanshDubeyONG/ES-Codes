# LAB 4: BRANCHING, LOOPING, AND CODE CONVERSION

**Course:** IT 3144 Embedded Systems | **Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4

### Lab Learning Objectives & Execution Guidelines

- Master ARM conditional branching instructions (CMP, BLS, BHI, BEQ, BNE) and looping mechanisms.
- Implement Hexadecimal to Unpacked ASCII and Unpacked ASCII to Packed Hexadecimal conversions.
- Implement BCD to Hexadecimal and Hexadecimal to BCD code conversions.
- Perform bit-level manipulation, population count (Hamming weight), and word unpacking into ASCII.

> [!TIP]
> For ASCII conversion: if nibble is 0..9, add 0x30; if nibble is A..F, add 0x37 (0x30 + 7).

> [!TIP]
> BCD values only use digits 0..9 per nibble. Formula for 2-digit BCD to Hex: Hex = (Tens * 10) + Units.

> [!TIP]
> Population count tests each bit by shifting right through the Carry flag (LSRS) and accumulating with ADC.

## Table of Contents

- [Solved Exercise: Convert 2-digit Hexadecimal Number into Unpacked ASCII](#solved-exercise-convert-2-digit-hexadecimal-number-into-unpacked-ascii) ([`.s file`](assembly/lab4/01_solved_hex_to_unpacked_ascii.s))
- [Lab Exercise 1: Convert 2-digit Hex in Unpacked ASCII into Packed Hex](#lab-exercise-1-convert-2-digit-hex-in-unpacked-ascii-into-packed-hex) ([`.s file`](assembly/lab4/02_ex1_unpacked_ascii_to_packed_hex.s))
- [Lab Exercise 2: Convert 32-bit Number in Unpacked Form into Packed Form](#lab-exercise-2-convert-32-bit-number-in-unpacked-form-into-packed-form) ([`.s file`](assembly/lab4/03_ex2_unpacked_to_packed_32bit.s))
- [Lab Exercise 3: Convert 2-digit BCD Number into Hexadecimal](#lab-exercise-3-convert-2-digit-bcd-number-into-hexadecimal) ([`.s file`](assembly/lab4/04_ex3_bcd_to_hex.s))
- [Lab Exercise 4: Convert 2-digit Hexadecimal Number into BCD](#lab-exercise-4-convert-2-digit-hexadecimal-number-into-bcd) ([`.s file`](assembly/lab4/05_ex4_hex_to_bcd.s))
- [Additional Exercise 1: Unpack a 32-bit BCD Number into Eight 32-bit Numbers](#additional-exercise-1-unpack-a-32-bit-bcd-number-into-eight-32-bit-numbers) ([`.s file`](assembly/lab4/06_add_ex1_unpack_32bit_bcd_to_8_words.s))
- [Additional Exercise 2: Unpack a 32-bit BCD Number into Eight 32-bit ASCII Numbers](#additional-exercise-2-unpack-a-32-bit-bcd-number-into-eight-32-bit-ascii-numbers) ([`.s file`](assembly/lab4/07_add_ex2_unpack_32bit_bcd_to_8_ascii_words.s))
- [Additional Exercise 3: Sum of Bits (Number of 1's / Population Count) of 32-bit Number](#additional-exercise-3-sum-of-bits-number-of-1-s-population-count-of-32-bit-number) ([`.s file`](assembly/lab4/08_add_ex3_count_ones_population_count.s))

---

## Solved Exercise: Convert 2-digit Hexadecimal Number into Unpacked ASCII

### Aim / Problem Statement
Write an ARM assembly language program to convert a 2-digit hexadecimal number into unpacked ASCII format.

### Algorithm / Logic

- **Step 1: Load the 1-byte hex number from memory into R1.
- **Step 2: Lower nibble conversion (digit 1): mask with 0x0F. If digit <= 9, add 0x30; else add 0x37. Store into [R3].
- **Step 3: Upper nibble conversion (digit 2): mask with 0xF0, shift right by 4. If digit <= 9, add 0x30; else add 0x37. Store into [R3, #1].
- **Step 4: Halt execution in terminal loop STOP B STOP.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/01_solved_hex_to_unpacked_ascii.s`](assembly/lab4/01_solved_hex_to_unpacked_ascii.s)

```armasm
; Program: Convert 2-digit Hex into Unpacked ASCII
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
    LDR R0, =NUM
    LDR R3, =RESULT
    LDRB R1, [R0]       ; Load 1-byte hex number (e.g. 0x3A)
    ; Process lower nibble (LSB)
    AND R2, R1, #0x0F
    CMP R2, #09
    BLS DOWN1
    ADD R2, R2, #07     ; Adjust for A-F
DOWN1
    ADD R2, R2, #0x30   ; Add ASCII '0' bias
    STRB R2, [R3]       ; Store first ASCII char
    ; Process upper nibble (MSB)
    AND R4, R1, #0xF0
    MOV R4, R4, LSR #4
    CMP R4, #09
    BLS DOWN2
    ADD R4, R4, #07     ; Adjust for A-F
DOWN2
    ADD R4, R4, #0x30   ; Add ASCII '0' bias
    STRB R4, [R3, #1]   ; Store second ASCII char
STOP
    B STOP
NUM DCD 0x0000003A      ; Test number 0x3A
    AREA mydata, DATA, READWRITE
RESULT DCD 0            ; Store ASCII result
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x3A, R2 = 0x41 ('A'), R4 = 0x33 ('3') |
| **Memory Window** | 0x10000000 (&RESULT) |
| **Little-Endian Hex** | 41 33 00 00 |
| **Inspection Notes** | Byte 0 = 0x41 ('A'), Byte 1 = 0x33 ('3'). In Memory 1, ASCII characters display as 'A' and '3'. |

---

## Lab Exercise 1: Convert 2-digit Hex in Unpacked ASCII into Packed Hex

### Aim / Problem Statement
Write an ARM assembly language program to convert a 2-digit hexadecimal number in ASCII unpacked form into its equivalent packed hexadecimal number.

### Algorithm / Logic

- **Step 1: Read the two unpacked ASCII bytes from memory.
- **Step 2: For each ASCII byte: if byte <= '9', subtract 0x30; else subtract 0x37.
- **Step 3: Combine the two converted nibbles: Packed = (Upper_Nibble << 4) | Lower_Nibble.
- **Step 4: Store the single packed byte into data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/02_ex1_unpacked_ascii_to_packed_hex.s`](assembly/lab4/02_ex1_unpacked_ascii_to_packed_hex.s)

```armasm
; Program: Unpacked ASCII to Packed Hexadecimal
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
    LDR R0, =ASCII_IN
    LDRB R1, [R0]       ; Lower digit ASCII ('A' = 0x41)
    LDRB R2, [R0, #1]   ; Upper digit ASCII ('3' = 0x33)
    ; Convert lower digit
    CMP R1, #'9'
    BLS DIG1_NUM
    SUB R1, R1, #07
DIG1_NUM
    SUB R1, R1, #0x30
    ; Convert upper digit
    CMP R2, #'9'
    BLS DIG2_NUM
    SUB R2, R2, #07
DIG2_NUM
    SUB R2, R2, #0x30
    ; Pack: (Upper << 4) | Lower
    LSL R2, R2, #4
    ORR R3, R2, R1      ; R3 = (R2 << 4) | R1
    LDR R4, =PACKED_HEX
    STRB R3, [R4]
STOP
    B STOP
ASCII_IN DCB 0x41, 0x33 ; ASCII input: 'A', '3'
    AREA mydata, DATA, READWRITE
PACKED_HEX DCB 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x0A, R2 = 0x30, R3 = 0x3A |
| **Memory Window** | 0x10000000 (&PACKED_HEX) |
| **Little-Endian Hex** | 3A |
| **Inspection Notes** | Verify unpacked ASCII 'A' (0x41) and '3' (0x33) pack into single hex byte 0x3A. |

---

## Lab Exercise 2: Convert 32-bit Number in Unpacked Form into Packed Form

### Aim / Problem Statement
Write an ARM assembly language program to convert a 32-bit number in unpacked form (8 unpacked bytes) into packed form (one 32-bit word).

### Algorithm / Logic

- **Step 1: Initialize pointer R0 to array of 8 unpacked bytes.
- **Step 2: Initialize packed accumulator R1 = 0, counter R2 = 8.
- **Step 3: In loop: read unpacked byte using LDRB R3, [R0], #1.
- **Step 4: Mask lowest nibble: AND R3, R3, #0x0F.
- **Step 5: Shift accumulator left by 4 bits and OR with new nibble: R1 = (R1 << 4) | R3.
- **Step 6: Repeat for all 8 bytes. Store 32-bit packed word into memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/03_ex2_unpacked_to_packed_32bit.s`](assembly/lab4/03_ex2_unpacked_to_packed_32bit.s)

```armasm
; Program: Unpack to Packed 32-bit Word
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
    LDR R0, =UNPACKED_BYTES
    MOV R1, #0          ; Packed 32-bit word accumulator
    MOV R2, #8          ; 8 nibbles
PACK_LOOP
    LDRB R3, [R0], #1   ; Read unpacked byte
    AND R3, R3, #0x0F   ; Extract nibble
    LSL R1, R1, #4      ; Shift existing bits left by 4
    ORR R1, R1, R3      ; Insert new nibble
    SUBS R2, R2, #1     ; Decrement count
    BNE PACK_LOOP
    LDR R4, =PACKED_WORD
    STR R1, [R4]        ; Store 32-bit packed word
STOP
    B STOP
UNPACKED_BYTES DCB 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08
    AREA mydata, DATA, READWRITE
PACKED_WORD DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x12345678 |
| **Memory Window** | 0x10000000 (&PACKED_WORD) |
| **Little-Endian Hex** | 78 56 34 12 |
| **Inspection Notes** | Eight individual bytes (01, 02..08) are assembled into single 32-bit word 0x12345678. |

---

## Lab Exercise 3: Convert 2-digit BCD Number into Hexadecimal

### Aim / Problem Statement
Write an assembly language program to convert a 2-digit BCD number into its equivalent hexadecimal number.

### Algorithm / Logic

- **Step 1: Extract Units digit: Units = BCD & 0x0F.
- **Step 2: Extract Tens digit: Tens = (BCD >> 4) & 0x0F.
- **Step 3: Multiply Tens digit by 10 (decimal): Tens_Val = Tens * 10.
- **Step 4: Compute Hexadecimal equivalent: Hex = Tens_Val + Units.
- **Step 5: Store result into HEX_RES in data memory.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/04_ex3_bcd_to_hex.s`](assembly/lab4/04_ex3_bcd_to_hex.s)

```armasm
; Program: 2-digit BCD to Hexadecimal Conversion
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
    MOV R0, #0x25       ; 2-digit BCD (25 decimal)
    AND R1, R0, #0x0F   ; R1 = Units digit = 5
    LSR R2, R0, #4      ; R2 = Tens digit = 2
    MOV R3, #10         ; Multiplier = 10
    MUL R4, R2, R3      ; R4 = Tens * 10 = 20
    ADD R5, R4, R1      ; R5 = 20 + 5 = 25 decimal = 0x19 hex
    LDR R6, =HEX_RES
    STRB R5, [R6]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
HEX_RES DCB 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x25 (BCD), R1 = 5, R2 = 2, R5 = 0x19 (Hexadecimal) |
| **Memory Window** | 0x10000000 (&HEX_RES) |
| **Little-Endian Hex** | 19 |
| **Inspection Notes** | BCD 25 decimal converts to 0x19 in hexadecimal. |

---

## Lab Exercise 4: Convert 2-digit Hexadecimal Number into BCD

### Aim / Problem Statement
Write an assembly language program to convert a 2-digit hex number into its equivalent BCD number.

### Algorithm / Logic

- **Step 1: Load the hexadecimal number into R0.
- **Step 2: Divide by 10 using repetitive subtraction: subtract 10 from R0 and increment Tens counter R1.
- **Step 3: When R0 < 10, R1 holds Tens digit, and R0 holds Units digit (remainder).
- **Step 4: Pack into BCD: BCD = (Tens << 4) | Units.
- **Step 5: Store BCD byte into BCD_OUT.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/05_ex4_hex_to_bcd.s`](assembly/lab4/05_ex4_hex_to_bcd.s)

```armasm
; Program: 2-digit Hexadecimal to BCD Conversion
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
    MOV R0, #0x1F       ; Hex 0x1F = 31 decimal
    MOV R1, #0          ; Tens digit counter
TENS_COUNT
    CMP R0, #10
    BLO TENS_DONE
    SUB R0, R0, #10     ; Subtract 10
    ADD R1, R1, #1      ; Increment Tens
    B TENS_COUNT
TENS_DONE
    ; R1 = Tens (3), R0 = Units (1)
    LSL R1, R1, #4      ; Shift Tens to upper nibble
    ORR R2, R1, R0      ; Pack BCD = 0x31
    LDR R3, =BCD_OUT
    STRB R2, [R3]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
BCD_OUT DCB 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 1 (Units), R1 = 0x30, R2 = 0x31 (BCD) |
| **Memory Window** | 0x10000000 (&BCD_OUT) |
| **Little-Endian Hex** | 31 |
| **Inspection Notes** | Hexadecimal 0x1F (31 decimal) converts to BCD 0x31. |

---

## Additional Exercise 1: Unpack a 32-bit BCD Number into Eight 32-bit Numbers

### Aim / Problem Statement
Write an assembly language program to unpack a 32-bit BCD number into eight 32-bit numbers in memory.

### Algorithm / Logic

- **Step 1: Load 32-bit BCD value into R0.
- **Step 2: Initialize destination pointer R1 to UNPACK_WORDS, counter R2 = 8.
- **Step 3: In loop: extract lowest nibble using AND R3, R0, #0x0F.
- **Step 4: Store R3 as a 32-bit word into [R1], #4.
- **Step 5: Shift R0 right by 4 bits (LSR R0, R0, #4).
- **Step 6: Repeat until all 8 digits are extracted.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/06_add_ex1_unpack_32bit_bcd_to_8_words.s`](assembly/lab4/06_add_ex1_unpack_32bit_bcd_to_8_words.s)

```armasm
; Program: Unpack 32-bit BCD into 8 Words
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
    LDR R0, =0x12345678 ; 32-bit BCD value
    LDR R1, =UNPACK_WORDS
    MOV R2, #8          ; 8 digits
UNPACK_LOOP
    AND R3, R0, #0x0F   ; Extract digit
    STR R3, [R1], #4    ; Store as 32-bit word
    LSR R0, R0, #4      ; Shift next digit down
    SUBS R2, R2, #1
    BNE UNPACK_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
UNPACK_WORDS SPACE 32   ; 8 words (32 bytes)
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x00000000, R2 = 0x00000000 |
| **Memory Window** | 0x10000000 (&UNPACK_WORDS) |
| **Little-Endian Hex** | 08 00 00 00 07 00 00 00 06 00 00 00 05 00 00 00 04 00 00 00 03 00 00 00 02 00 00 00 01 00 00 00 |
| **Inspection Notes** | Digits 8 down to 1 stored consecutively as 32-bit words. |

---

## Additional Exercise 2: Unpack a 32-bit BCD Number into Eight 32-bit ASCII Numbers

### Aim / Problem Statement
Write an assembly language program to unpack a 32-bit BCD number into eight 32-bit ASCII numbers in memory.

### Algorithm / Logic

- **Step 1: Similar to unpacking into 32-bit numbers, extract each nibble.
- **Step 2: Add ASCII bias 0x30 to the extracted digit: ADD R3, R3, #0x30.
- **Step 3: Store each ASCII value as a 32-bit word into memory.
- **Step 4: Shift right by 4 and repeat 8 times.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/07_add_ex2_unpack_32bit_bcd_to_8_ascii_words.s`](assembly/lab4/07_add_ex2_unpack_32bit_bcd_to_8_ascii_words.s)

```armasm
; Program: Unpack 32-bit BCD into 8 ASCII Words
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
    LDR R0, =0x12345678 ; 32-bit BCD value
    LDR R1, =ASCII_WORDS
    MOV R2, #8
ASCII_UNPACK
    AND R3, R0, #0x0F   ; Extract digit
    ADD R3, R3, #0x30   ; Convert to ASCII ('0'-'9')
    STR R3, [R1], #4    ; Store as 32-bit word
    LSR R0, R0, #4      ; Shift next digit
    SUBS R2, R2, #1
    BNE ASCII_UNPACK
STOP
    B STOP
    AREA mydata, DATA, READWRITE
ASCII_WORDS SPACE 32    ; 8 words
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R0 = 0x00000000, R2 = 0x00000000 |
| **Memory Window** | 0x10000000 (&ASCII_WORDS) |
| **Little-Endian Hex** | 38 00 00 00 37 00 00 00 36 00 00 00 35 00 00 00 ... 31 00 00 00 |
| **Inspection Notes** | Each digit stored with 0x30 offset: digit 8 = 0x38 ('8'), digit 1 = 0x31 ('1'). |

---

## Additional Exercise 3: Sum of Bits (Number of 1's / Population Count) of 32-bit Number

### Aim / Problem Statement
Write an assembly language program to find the sum of bits (no. of 1's) of a 32-bit number available in memory.

### Algorithm / Logic

- **Step 1: Load the 32-bit number into R1.
- **Step 2: Clear ones counter R2 = 0 and initialize bit counter R3 = 32.
- **Step 3: In loop: execute LSRS R1, R1, #1 to shift the LSB into the Carry flag.
- **Step 4: Execute ADC R2, R2, #0 to add the Carry bit into counter R2.
- **Step 5: Decrement bit counter R3 using SUBS R3, R3, #1 and branch until 0.
- **Step 6: Store count into ONES_COUNT.

### Assembly Code (Keil µVision4 / armasm Compliant)

📁 **Source File:** [`assembly/lab4/08_add_ex3_count_ones_population_count.s`](assembly/lab4/08_add_ex3_count_ones_population_count.s)

```armasm
; Program: Count Number of 1's in 32-bit Word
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
    LDR R0, =VAL_BITS
    LDR R1, [R0]        ; Load 32-bit number
    MOV R2, #0          ; Count of 1's
    MOV R3, #32         ; 32 bits to check
COUNT_BITS
    LSRS R1, R1, #1     ; Shift LSB into Carry flag
    ADC R2, R2, #0      ; Add Carry to R2
    SUBS R3, R3, #1     ; Decrement bit loop counter
    BNE COUNT_BITS
    LDR R4, =ONES_COUNT
    STR R2, [R4]        ; Store total ones count
STOP
    B STOP
VAL_BITS DCD 0x000000F7 ; Binary: 1111 0111 (7 ones)
    AREA mydata, DATA, READWRITE
ONES_COUNT DCD 0
    END
```

### Verification & Debugger View

| Verification Item | Expected Value / Debugger View Details |
|:---|:---|
| **Target Registers** | R1 = 0x00000000, R2 = 0x00000007 |
| **Memory Window** | 0x10000000 (&ONES_COUNT) |
| **Little-Endian Hex** | 07 00 00 00 |
| **Inspection Notes** | Input 0xF7 has seven 1-bits. Output register R2 equals 7. |

---
