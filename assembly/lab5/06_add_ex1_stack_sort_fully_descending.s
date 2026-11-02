; Program: Fully Descending (FD) Stack Sort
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
    MOV R1, #0x99
    MOV R2, #0x11
    MOV R3, #0x55
    MOV R4, #0x22
    MOV R5, #0x88
    MOV R6, #0x44
    MOV R7, #0x77
    MOV R8, #0x33
    MOV R9, #0x66
    MOV R10, #0x02
    ; 2. Push to FD stack using STMDB
    LDR SP, =STACK_TOP
    STMDB SP!, {R1-R10} ; Pre-decrement SP and store
    ; SP now points to start of array: STACK_TOP - 40
    MOV R0, SP
    MOV R11, #0         ; Outer index
FD_OUTER
    CMP R11, #9
    BGE FD_RELOAD
    ADD R12, R0, R11, LSL #2
    MOV R1, R12
    LDR R2, [R1]
    ADD R3, R11, #1
FD_INNER
    CMP R3, #10
    BGE FD_SWAP
    ADD R4, R0, R3, LSL #2
    LDR R5, [R4]
    CMP R5, R2
    BHS FD_SKIP
    MOV R1, R4
    MOV R2, R5
FD_SKIP
    ADD R3, R3, #1
    B FD_INNER
FD_SWAP
    LDR R5, [R12]
    STR R2, [R12]
    STR R5, [R1]
    ADD R11, R11, #1
    B FD_OUTER
FD_RELOAD
    ; 3. Pop sorted data using LDM (LDMIA)
    LDMIA SP!, {R1-R10} ; Restore sorted data
STOP
    B STOP
    AREA mydata, DATA, READWRITE
    SPACE 40
STACK_TOP SPACE 4
    END
