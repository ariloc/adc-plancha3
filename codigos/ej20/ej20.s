.data
    few_args_txt:   .asciz "La cantidad de argumentos es insuficiente\n"
    args_txt:       .asciz "Cantidad de argumentos: %d, suma de los argumentos: %d\n"

.text
.global main
main:
    pushq %rbp
    movq %rsp, %rbp

    cmpl $2, %edi
    jge has_args
    leaq few_args_txt, %rdi
    xorl %eax, %eax
    call printf
    jmp fin

has_args:
    sub $0x20, %rsp             # Reservo para 3 long + 1 quad, con 1 long sobrante, manteniendo alineado a 16 bytes
    xorl %eax, %eax             # Suma (long)
    movl %edi, %ecx             # i (long)
    decl %ecx
    movl %edi, 0x8(%rsp)        # argc (long)
    movq %rsi, 0x10(%rsp)       # argv (quad)
args_loop:
    movq 0x10(%rsp), %rdi
    movq (%rdi,%rcx,8), %rdi
    movl %eax, (%rsp)
    movl %ecx, 0x4(%rsp)
    call atoi
    addl (%rsp), %eax
    movl 0x4(%rsp), %ecx
    loop args_loop

    leaq args_txt, %rdi
    movq 0x8(%rsp), %rsi
    movl %eax, %edx
    xorl %eax, %eax
    call printf

fin:
    xorl %eax, %eax
    leave
    ret
