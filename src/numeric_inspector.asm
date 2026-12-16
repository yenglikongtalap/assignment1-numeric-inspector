section .data
    ; Part A: Initialized data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37
    MULTIPLIER      equ 3

section .bss
    ; Part B: Memory locations for loaded values
    loaded_byte     resq 1
    loaded_word     resq 1
    loaded_dword    resq 1
    loaded_qword    resq 1
    loaded_first    resq 1
    loaded_second   resq 1
    ; Part C: Memory locations for arithmetic results
    addition_result        resq 1
    subtraction_result     resq 1
    multiplication_result  resq 1
    division_quotient      resq 1
    division_remainder     resq 1
    signed_result          resq 1

section .text
    global main

main:
    mov rbp, rsp; for correct debugging
    ; PART B: DATA TRANSFER
    ; Load byte_value into RAX with zero extension
    movzx rax, byte [byte_value]
    mov [loaded_byte], rax
    ; Load word_value into RAX with zero extension
    movzx rax, word [word_value]
    mov [loaded_word], rax
    ; Load dword_value into EAX.
    ; Writing to EAX automatically clears upper 32 bits of RAX.
    mov eax, dword [dword_value]
    mov [loaded_dword], rax
    ; Load qword_value into RAX
    mov rax, qword [qword_value]
    mov [loaded_qword], rax
    ; Load first_number
    mov rax, [first_number]
    mov [loaded_first], rax
    ; Load second_number
    mov rax, [second_number]
    mov [loaded_second], rax

    ; PART C: ARITHMETIC OPERATIONS
    ; 1. Addition: 125 + 8 = 133
    mov rax, [first_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [addition_result], rax
    ; 2. Subtraction: 125 - 8 = 117
    mov rax, [first_number]
    mov rbx, [second_number]
    sub rax, rbx
    mov [subtraction_result], rax
    ; 3. Multiplication: 125 * 8 = 1000
    mov rax, [first_number]
    mov rbx, [second_number]
    imul rax, rbx
    mov [multiplication_result], rax
    ; 4. Unsigned division: 125 / 8
    ; RDX:RAX contains the dividend.
    ; Clear RDX before division.
    mov rax, [first_number]
    xor rdx, rdx
    mov rbx, [second_number]
    div rbx
    ; RAX = quotient, RDX = remainder
    mov [division_quotient], rax
    mov [division_remainder], rdx
    ; 5. Signed addition: -37 + 8 = -29
    mov rax, [signed_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [signed_result], rax

    xor eax, eax
    ret