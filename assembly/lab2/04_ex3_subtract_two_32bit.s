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
