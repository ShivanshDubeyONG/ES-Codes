; Program: Bubble Sort on Array of 10 Words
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
    ; 1. Copy array from ROM to RAM
    LDR R0, =LIST_ROM
    LDR R1, =LIST_RAM
    MOV R2, #10
COPY_ARR
    LDR R3, [R0], #4
    STR R3, [R1], #4
    SUBS R2, R2, #1
    BNE COPY_ARR
    ; 2. Bubble Sort in RAM
    MOV R9, #9          ; Outer loop passes (N - 1)
OUTER_PASS
    LDR R5, =LIST_RAM   ; Pointer to start of array
    MOV R4, R9          ; Number of comparisons in this pass
INNER_COMP
    LDR R6, [R5]        ; Current element
    LDR R7, [R5, #4]    ; Next element
    CMP R6, R7          ; Compare adjacent pair
    BLS NO_SWAP         ; If current <= next, do not swap
    ; Swap elements in memory
    STR R7, [R5]
    STR R6, [R5, #4]
NO_SWAP
    ADD R5, R5, #4      ; Advance pointer
    SUBS R4, R4, #1     ; Decrement comparison counter
    BNE INNER_COMP
    SUBS R9, R9, #1     ; Decrement outer pass counter
    BNE OUTER_PASS
STOP
    B STOP
LIST_ROM DCD 0x33, 0x10, 0x56, 0x05, 0x77, 0x24, 0x01, 0x21, 0x87, 0x04
    AREA mydata, DATA, READWRITE
LIST_RAM SPACE 40       ; 10 words (40 bytes)
    END
