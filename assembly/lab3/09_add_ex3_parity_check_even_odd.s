; Program: Parity Check (Even / Odd)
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
    LDR R0, =0x00000027 ; Number = 39 (Odd)
    TST R0, #0x01       ; Test LSB
    BNE IS_ODD
    MOV R1, #0x00       ; 0 indicates Even
    B STORE_PARITY
IS_ODD
    MOV R1, #0x01       ; 1 indicates Odd
STORE_PARITY
    LDR R2, =PARITY
    STR R1, [R2]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
PARITY DCD 0
    END
