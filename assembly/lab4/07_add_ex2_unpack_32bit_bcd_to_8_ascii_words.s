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
