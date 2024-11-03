.global main
main:
    push %rbp
    mov %rsp, %rbp
    sub $0x10, %rsp
    movq $7, (%rsp)                         # int i
    movq $8, 8(%rsp)                        # int j
    movb $1, %dil                           # char a
    movb $2, %sil                           # char b
    movb $3, %dl                            # char c
    movl $4, %ecx                           # int d
    movb $5, %r8b                           # char e
    movq $0x3f800000, -8(%rsp)              # float f
    movss -8(%rsp), %xmm0
    movq $0x4000000000000000, %rax          # double g
    movq %rax, -8(%rsp)
    movsd -8(%rsp), %xmm1
    movl $6, %r9d                           # int h
    call calculo
    add $0x10, %rsp
    leave
    ret
