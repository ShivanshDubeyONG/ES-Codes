; Program: 2's Complement of 64-bit Number in R1:R0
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
    ; Example 64-bit input: 0x00000005_00000000
    LDR R0, =0x00000000 ; Lower 32 bits
    LDR R1, =0x00000005 ; Upper 32 bits
    MOV R2, #0          ; Zero constant
    RSBS R0, R0, #0     ; R0 = 0 - R0 (sets Carry)
    SBC R1, R2, R1      ; R1 = 0 - R1 - Borrow (NOT Carry)
STOP
    B STOP
    END
