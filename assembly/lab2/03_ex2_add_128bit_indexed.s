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
