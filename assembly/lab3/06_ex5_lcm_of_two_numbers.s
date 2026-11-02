; Program: LCM of Two Numbers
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
    MOV R0, #12         ; a = 12
    MOV R1, #15         ; b = 15
    MUL R2, R0, R1      ; R2 = a * b = 180
    ; Find GCD of R0 and R1
    MOV R3, R0          ; Copy a
    MOV R4, R1          ; Copy b
GCD_L
    CMP R3, R4
    BEQ GCD_DONE
    BHI SUB_A
    SUB R4, R4, R3
    B GCD_L
SUB_A
    SUB R3, R3, R4
    B GCD_L
GCD_DONE
    ; R3 contains GCD = 3. Now compute R2 / R3 via repetitive subtraction
    MOV R5, #0          ; Quotient (LCM)
DIV_LOOP
    CMP R2, R3
    BLO DIV_DONE
    SUB R2, R2, R3
    ADD R5, R5, #1
    B DIV_LOOP
DIV_DONE
    LDR R6, =LCM_RES
    STR R5, [R6]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
LCM_RES DCD 0
    END
