; Program: 2-digit Hexadecimal to BCD Conversion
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
    MOV R0, #0x1F       ; Hex 0x1F = 31 decimal
    MOV R1, #0          ; Tens digit counter
TENS_COUNT
    CMP R0, #10
    BLO TENS_DONE
    SUB R0, R0, #10     ; Subtract 10
    ADD R1, R1, #1      ; Increment Tens
    B TENS_COUNT
TENS_DONE
    ; R1 = Tens (3), R0 = Units (1)
    LSL R1, R1, #4      ; Shift Tens to upper nibble
    ORR R2, R1, R0      ; Pack BCD = 0x31
    LDR R3, =BCD_OUT
    STRB R2, [R3]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
BCD_OUT DCB 0
    END
