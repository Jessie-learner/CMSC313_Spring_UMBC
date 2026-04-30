.section .bss
buffer: .skip 32        # input buffer
outbuff: .skip 32        # output buffer

.section .data
message: .ascii "The doubled number is: "
message_len = . - msg
newline: .ascii "\n"

.section .text
.globl _start

_start:
    mov $0, %rax        # sys_read
    mov $0, %rdi        # stdin
    mov $buffer, %rsi   # buffer
    mov $32, %rdx       # max length
    syscall

    mov $buffer, %rsi   # pointer to string
    mov $0, %rax        # result = 0

L1:                     # Loop for converting char to ASCII
    movzbq (%rsi), %rbx
    cmp $'\n', %bl      # stop at newline
    je L2

    sub $'0', %bl       # char -> ASCII
    imul $10, %rax      # rax *= 10
    add %rbx, %rax      # rax += digit

    inc %rsi
    jmp L1

L2:                     # double the input number
    add %rax, %rax      # rax = rax * 2

    mov $outbuff+31, %rdi
    movb $0, (%rdi)     # null terminator
    mov $10, %rcx       # rcx = 10

L3:
    dec %rdi
    mov $0, %rdx
    div %rcx            # rax / 10

    add $'0', %dl
    mov %dl, (%rdi)

    test %rax, %rax
    jnz L3
    mov $rdi, %r8       # Save pointer to the first index of the number string

    mov $outbuff+32, %rdx
    sub %r8, %rdx           # length = last - first

    mov $1, %rax        # sys_write
    mov $1, %rdi        # stdout
    mov $message, %rsi      # pointer to message
    mov $message_len, %rdx  # length of message
    syscall

    mov $1, %rax        # sys_write
    mov $1, %rdi        # stdout
    mov %r8, %rsi       
    syscall

    mov $1, $rax
    mov $1, %rdi
    mov $newline, %rsi
    mov $1, %rdx
    syscall

    mov $60, %rax       # exit
    mov $0, %rdi
    syscall
