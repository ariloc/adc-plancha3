.data
format1: .asciz "Cantidad de argumentos ingresados: %d. La suma es %d\n"
format2: .asciz "Ingrese al menos un argumento\n"

.text
.global main
main:
    decq %rdi

    cmpq $0, %rdi
    je noarg

    pushq %rbx
    pushq %r12

    movq %rdi, %rbx
    pushq %rbx
    movq %rsi, %r12
    pushq $0
loop:
    movq (%r12, %rbx, 8), %rdi
    call atoi

    popq %rdi
    imull %eax, %eax
    addl %edi, %eax
    pushq %rax

    decq %rbx

    cmpq $0, %rbx
    jg loop

    popq %rbx
    popq %rbx
    popq %r12

    leaq format1, %rdi
    movq %rbx, %rsi
    movq %rax, %rdx
    xorl %eax, %eax
    call printf

    popq %rbx
    xorl %eax, %eax
    ret

noarg:
    pushq %rbp
    leaq format2, %rdi
    xorl %eax, %eax
    call printf
    popq %rbp
    xorl %eax, %eax
    ret

