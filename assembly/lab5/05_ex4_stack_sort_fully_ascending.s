; Program: Fully Ascending (FA) Stack Sort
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
    ; 1. Load unsorted data into R1-R10
    MOV R1, #0x50
    MOV R2, #0x20
    MOV R3, #0x80
    MOV R4, #0x10
    MOV R5, #0x40
    MOV R6, #0x70
    MOV R7, #0x30
    MOV R8, #0x90
    MOV R9, #0x60
    MOV R10, #0x05
    ; 2. Push to FA Stack buffer using STM
    LDR R0, =STACK_BASE
    STMIA R0!, {R1-R10}  ; R0 points to STACK_BASE + 40 after store
    ; 3. Selection sort in buffer
    LDR R0, =STACK_BASE
    MOV R11, #0         ; Outer index i
FA_OUTER
    CMP R11, #9
    BGE FA_RELOAD
    ADD R12, R0, R11, LSL #2
    MOV R1, R12         ; Min_Ptr
    LDR R2, [R1]        ; Min_Val
    ADD R3, R11, #1     ; Inner index j
FA_INNER
    CMP R3, #10
    BGE FA_SWAP
    ADD R4, R0, R3, LSL #2
    LDR R5, [R4]
    CMP R5, R2
    BHS FA_SKIP
    MOV R1, R4
    MOV R2, R5
FA_SKIP
    ADD R3, R3, #1
    B FA_INNER
FA_SWAP
    LDR R5, [R12]
    STR R2, [R12]
    STR R5, [R1]
    ADD R11, R11, #1
    B FA_OUTER
FA_RELOAD
    ; 4. Pop sorted data using LDMDB
    LDR R0, =STACK_BASE + 40
    LDMDB R0, {R1-R10}  ; Restore sorted values into R1-R10
STOP
    B STOP
    AREA mydata, DATA, READWRITE
STACK_BASE SPACE 40
    END
