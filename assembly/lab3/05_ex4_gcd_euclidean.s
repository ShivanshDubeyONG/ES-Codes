; Program: Euclidean GCD of Two Numbers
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
    LDR R0, =NUM_A
    LDR R1, [R0]        ; Load a (48 = 0x30)
    LDR R0, =NUM_B
    LDR R2, [R0]        ; Load b (18 = 0x12)
GCD_LOOP
    CMP R1, R2
    BEQ GCD_FOUND
    BHI A_GREATER
    SUB R2, R2, R1      ; b = b - a
    B GCD_LOOP
A_GREATER
    SUB R1, R1, R2      ; a = a - b
    B GCD_LOOP
GCD_FOUND
    LDR R3, =GCD_RES
    STR R1, [R3]        ; Store GCD
STOP
    B STOP
NUM_A DCD 48            ; First number
NUM_B DCD 18            ; Second number
    AREA mydata, DATA, READWRITE
GCD_RES DCD 0
    END
