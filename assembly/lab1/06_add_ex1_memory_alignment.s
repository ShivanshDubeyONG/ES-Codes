; Program: Memory Alignment Demonstration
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
    LDR R0, =B1
    LDRB R1, [R0]
    LDR R2, =B3
    LDRB R3, [R2]
    LDR R4, =B5
    LDRB R5, [R4]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
    ; Case a: No ALIGN directive
B1  DCB 0xAA
B2  DCB 0xBB
    ; Case b: ALIGN = 2 (aligns to next 2-byte boundary)
    ALIGN 2
B3  DCB 0xCC
B4  DCB 0xDD
    ; Case c: ALIGN = 4 (aligns to next 4-byte word boundary)
    ALIGN 4
B5  DCB 0xEE
B6  DCB 0xFF
    END
