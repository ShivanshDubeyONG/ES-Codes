; Program: Fibonacci Series Generation (First 10 Terms)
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
    LDR R3, =FIB_SERIES
    MOV R0, #0          ; F(0)
    MOV R1, #1          ; F(1)
    STR R0, [R3], #4    ; Store F(0)
    STR R1, [R3], #4    ; Store F(1)
    MOV R2, #8          ; Generate remaining 8 terms
FIB_LOOP
    ADD R4, R0, R1      ; F(n) = F(n-1) + F(n-2)
    STR R4, [R3], #4    ; Store F(n)
    MOV R0, R1          ; Shift F(n-2) = F(n-1)
    MOV R1, R4          ; Shift F(n-1) = F(n)
    SUBS R2, R2, #1
    BNE FIB_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
FIB_SERIES SPACE 40     ; Reserve 10 words
    END
