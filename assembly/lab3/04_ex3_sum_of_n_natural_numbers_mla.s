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
