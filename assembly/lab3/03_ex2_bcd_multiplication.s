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
