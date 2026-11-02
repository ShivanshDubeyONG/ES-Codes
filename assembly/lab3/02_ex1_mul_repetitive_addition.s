; Program: Multiplication by Repetitive Addition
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
    LDR R0, =0x00000025 ; Multiplicand (37 decimal)
    LDR R1, =0x00000004 ; Multiplier (4 decimal)
    MOV R2, #0          ; Upper 32-bit product
    MOV R3, #0          ; Lower 32-bit product
REP_ADD_LOOP
    CMP R1, #0
    BEQ DONE_MULT
    ADDS R3, R3, R0     ; Lower sum = Lower sum + Multiplicand
    ADC R2, R2, #0      ; Upper sum = Upper sum + Carry
    SUBS R1, R1, #1     ; Decrement multiplier
    BNE REP_ADD_LOOP
DONE_MULT
    LDR R4, =PROD_RES
    STR R3, [R4]        ; Store lower product
    STR R2, [R4, #4]    ; Store upper product
STOP
    B STOP
    AREA mydata, DATA, READWRITE
PROD_RES DCD 0, 0
    END
