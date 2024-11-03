.global calculo
calculo:
    pushq %rbp
    movq %rsp, %rbp

    andl $0xff, %edi
    addl %edi, %ecx
    andl $0xff, %edx
    addl %edx, %ecx
    movl 16(%rsp), %eax   # i (rsp+16, antes del push del prólogo y la dir. de retorno)
    movl 24(%rsp), %edx   # j (rsp+24, porque por SysV ABI el j va primero al stack)
    addl %edx, %eax
    mul %ecx

    movq %rbp, %rsp
    popq %rbp
    ret
