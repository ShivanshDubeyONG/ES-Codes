; Program: 32-bit Unsigned Multiplication (UMULL)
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
    LDR R0, =VALUE1     ; Pointer to VALUE1
    LDR R1, [R0]        ; R1 = 0x54000000
    LDR R0, =VALUE2     ; Pointer to VALUE2
    LDR R2, [R0]        ; R2 = 0x00000003
    UMULL R3, R4, R2, R1; R4:R3 = R2 * R1
    LDR R0, =RESULT
    STR R3, [R0]        ; Store lower 32-bit product
    STR R4, [R0, #4]    ; Store upper 32-bit product
STOP
    B STOP
VALUE1 DCD 0x54000000
VALUE2 DCD 0x00000003
    AREA mydata, DATA, READWRITE
RESULT DCD 0, 0         ; 64-bit result space
    END
