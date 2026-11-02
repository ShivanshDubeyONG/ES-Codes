; Program: Reverse an Array of 10 Words in Memory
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
    LDR R0, =ARRAY           ; Left pointer (&ARRAY[0])
    LDR R1, =ARRAY + (9 * 4) ; Right pointer (&ARRAY[9])
    MOV R2, #5               ; Number of swaps (10 / 2)
REV_LOOP
    LDR R3, [R0]             ; Load left element
    LDR R4, [R1]             ; Load right element
    STR R4, [R0], #4         ; Store right at left, increment left ptr
    STR R3, [R1], #-4        ; Store left at right, decrement right ptr
    SUBS R2, R2, #1
    BNE REV_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
ARRAY DCD 0x10, 0x20, 0x30, 0x40, 0x50, 0x60, 0x70, 0x80, 0x90, 0xA0
    END
