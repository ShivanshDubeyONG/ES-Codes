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
