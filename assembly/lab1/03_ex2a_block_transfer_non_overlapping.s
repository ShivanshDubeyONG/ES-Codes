; Program: Non-overlapping Block Transfer of 10 Words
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
    LDR R0, =SRC_BLOCK  ; Source block pointer (ROM)
    LDR R1, =DST_BLOCK  ; Destination block pointer (RAM)
    MOV R2, #10         ; Counter = 10 elements
COPY_LOOP
    LDR R3, [R0], #4    ; Read word from [R0] and R0 += 4
    STR R3, [R1], #4    ; Store word to [R1] and R1 += 4
    SUBS R2, R2, #1     ; Decrement count and update flags
    BNE COPY_LOOP       ; Repeat until 10 words copied
STOP
    B STOP
SRC_BLOCK DCD 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A
    AREA mydata, DATA, READWRITE
DST_BLOCK SPACE 40      ; Reserve 40 bytes (10 words) in SRAM
    END
