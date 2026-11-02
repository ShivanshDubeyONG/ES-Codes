; Program: Add Ten 32-bit Numbers (64-bit Result)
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
    LDR R0, =NUM_LIST   ; Pointer to array of 10 words
    MOV R4, #10         ; Counter = 10
    MOV R1, #0          ; Lower 32-bit sum accumulator
    MOV R2, #0          ; Upper 32-bit carry accumulator
SUM_LOOP
    LDR R3, [R0], #4    ; Load element and advance pointer
    ADDS R1, R1, R3     ; Accumulate into lower sum, update Carry
    ADC R2, R2, #0      ; Add Carry into upper accumulator
    SUBS R4, R4, #1     ; Decrement loop count
    BNE SUM_LOOP
    LDR R5, =SUM_64
    STR R1, [R5]        ; Store lower 32-bit sum
    STR R2, [R5, #4]    ; Store upper 32-bit carry
STOP
    B STOP
NUM_LIST DCD 0x20000000, 0x30000000, 0x40000000, 0x50000000, 0x60000000
         DCD 0x70000000, 0x80000000, 0x10000000, 0x15000000, 0x25000000
    AREA mydata, DATA, READWRITE
SUM_64   DCD 0, 0       ; Lower 32-bit, Upper 32-bit
    END
