.global fact2
fact2:
    movq $1, %rax
    movq %rdi, %rcx
fact2_for:
    cmpq $1, %rcx
    jbe fact2_end

    mulq %rcx
    dec %rcx
    jmp fact2_for
fact2_end:
    ret

.global fact1
fact1:
    # Prólogo
    pushq %rbp
    movq %rsp, %rbp

    cmpq $1, %rdi
    jbe caso_base
caso_recursivo:
    pushq %rdi
    dec %rdi
    call fact1
    popq %rdx
    mulq %rdx
    jmp fact1_end
caso_base:
    movq %rdi, %rax
fact1_end: 
    movq %rbp, %rsp
    popq %rbp
    ret

