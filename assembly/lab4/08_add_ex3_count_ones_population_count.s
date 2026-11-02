; Program: Count Number of 1's in 32-bit Word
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
    LDR R0, =VAL_BITS
    LDR R1, [R0]        ; Load 32-bit number
    MOV R2, #0          ; Count of 1's
    MOV R3, #32         ; 32 bits to check
COUNT_BITS
    LSRS R1, R1, #1     ; Shift LSB into Carry flag
    ADC R2, R2, #0      ; Add Carry to R2
    SUBS R3, R3, #1     ; Decrement bit loop counter
    BNE COUNT_BITS
    LDR R4, =ONES_COUNT
    STR R2, [R4]        ; Store total ones count
STOP
    B STOP
VAL_BITS DCD 0x000000F7 ; Binary: 1111 0111 (7 ones)
    AREA mydata, DATA, READWRITE
ONES_COUNT DCD 0
    END
