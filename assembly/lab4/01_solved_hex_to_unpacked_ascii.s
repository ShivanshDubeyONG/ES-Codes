; Program: Convert 2-digit Hex into Unpacked ASCII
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
    LDR R0, =NUM
    LDR R3, =RESULT
    LDRB R1, [R0]       ; Load 1-byte hex number (e.g. 0x3A)
    ; Process lower nibble (LSB)
    AND R2, R1, #0x0F
    CMP R2, #09
    BLS DOWN1
    ADD R2, R2, #07     ; Adjust for A-F
DOWN1
    ADD R2, R2, #0x30   ; Add ASCII '0' bias
    STRB R2, [R3]       ; Store first ASCII char
    ; Process upper nibble (MSB)
    AND R4, R1, #0xF0
    MOV R4, R4, LSR #4
    CMP R4, #09
    BLS DOWN2
    ADD R4, R4, #07     ; Adjust for A-F
DOWN2
    ADD R4, R4, #0x30   ; Add ASCII '0' bias
    STRB R4, [R3, #1]   ; Store second ASCII char
STOP
    B STOP
NUM DCD 0x0000003A      ; Test number 0x3A
    AREA mydata, DATA, READWRITE
RESULT DCD 0            ; Store ASCII result
    END
