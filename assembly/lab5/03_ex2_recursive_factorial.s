; Program: Recursive Factorial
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
    MOV R0, #5          ; Compute 5!
    BL FACTORIAL
    LDR R1, =FACT_RES
    STR R0, [R1]        ; Store result
STOP
    B STOP
FACTORIAL
    PUSH {R0, LR}       ; Preserve n and Link Register on stack
    CMP R0, #1
    BHI REC_STEP
    MOV R0, #1          ; Base case: 0! or 1! = 1
    POP {R1, LR}        ; Clean stack
    BX LR               ; Return
REC_STEP
    SUB R0, R0, #1      ; Argument n - 1
    BL FACTORIAL        ; Recursive call: Factorial(n - 1)
    POP {R1, LR}        ; Restore saved n into R1, restore LR
    MUL R0, R0, R1      ; R0 = Factorial(n - 1) * n
    BX LR               ; Return to caller
    AREA mydata, DATA, READWRITE
FACT_RES DCD 0
    END
