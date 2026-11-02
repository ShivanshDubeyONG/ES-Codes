; Program: Unpacked ASCII to Packed Hexadecimal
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
    LDR R0, =ASCII_IN
    LDRB R1, [R0]       ; Lower digit ASCII ('A' = 0x41)
    LDRB R2, [R0, #1]   ; Upper digit ASCII ('3' = 0x33)
    ; Convert lower digit
    CMP R1, #'9'
    BLS DIG1_NUM
    SUB R1, R1, #07
DIG1_NUM
    SUB R1, R1, #0x30
    ; Convert upper digit
    CMP R2, #'9'
    BLS DIG2_NUM
    SUB R2, R2, #07
DIG2_NUM
    SUB R2, R2, #0x30
    ; Pack: (Upper << 4) | Lower
    LSL R2, R2, #4
    ORR R3, R2, R1      ; R3 = (R2 << 4) | R1
    LDR R4, =PACKED_HEX
    STRB R3, [R4]
STOP
    B STOP
ASCII_IN DCB 0x41, 0x33 ; ASCII input: 'A', '3'
    AREA mydata, DATA, READWRITE
PACKED_HEX DCB 0
    END
