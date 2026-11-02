; Program: Add Two 32-bit Numbers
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
    LDR R0, =VALUE1     ; Pointer to VALUE1
    LDR R1, [R0]        ; Load VALUE1 into R1
    LDR R0, =VALUE2     ; Pointer to VALUE2
    LDR R3, [R0]        ; Load VALUE2 into R3
    ADDS R6, R1, R3     ; Add R1 and R3, update flags
    LDR R2, =RESULT     ; Pointer to destination
    STR R6, [R2]        ; Store result into memory
STOP
    B STOP
VALUE1 DCD 0x12345678   ; First 32-bit number
VALUE2 DCD 0xABCDEF12   ; Second 32-bit number
    AREA mydata, DATA, READWRITE
RESULT DCD 0            ; Store result in SRAM
    END
