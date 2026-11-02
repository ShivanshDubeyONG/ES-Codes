; Program: Division by Repetitive Subtraction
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
    LDR R0, =105        ; Dividend (0x69)
    LDR R1, =10         ; Divisor (0x0A)
    MOV R2, #0          ; Quotient accumulator
DIV_REP
    CMP R0, R1          ; Compare Dividend with Divisor
    BLO DIV_END         ; If Dividend < Divisor, done
    SUB R0, R0, R1      ; Dividend = Dividend - Divisor
    ADD R2, R2, #1      ; Increment Quotient
    B DIV_REP
DIV_END
    LDR R3, =DIV_RES
    STR R2, [R3]        ; Store Quotient
    STR R0, [R3, #4]    ; Store Remainder
STOP
    B STOP
    AREA mydata, DATA, READWRITE
DIV_RES DCD 0, 0        ; Quotient, Remainder
    END
