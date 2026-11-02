; Program: 2-digit BCD to Hexadecimal Conversion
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
    MOV R0, #0x25       ; 2-digit BCD (25 decimal)
    AND R1, R0, #0x0F   ; R1 = Units digit = 5
    LSR R2, R0, #4      ; R2 = Tens digit = 2
    MOV R3, #10         ; Multiplier = 10
    MUL R4, R2, R3      ; R4 = Tens * 10 = 20
    ADD R5, R4, R1      ; R5 = 20 + 5 = 25 decimal = 0x19 hex
    LDR R6, =HEX_RES
    STRB R5, [R6]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
HEX_RES DCB 0
    END
