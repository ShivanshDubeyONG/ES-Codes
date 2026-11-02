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
