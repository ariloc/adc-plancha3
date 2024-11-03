.data
format: .asciz "%ld\n"
i:      .quad 0xDEADBEEF
a_txt:  .asciz "%rsp: %#lx\n"
b_txt:  .asciz "Direccion de la cadena de formato: %ld\n" # Asumimos que en el b) se pretende que se resuelva con %ld, pero aprovechamos para agregar texto antes para mayor claridad.
c_txt:  .asciz "Direccion de la cadena de formato (en hexadecimal): %#lx\n"
d_txt:  .asciz "quad en el tope de la pila: %#lx\n"
e_txt:  .asciz "quad en la dirección rsp + 8: %#lx\n"
f_txt:  .asciz "i: %#lx\n"
g_txt:  .asciz "Direccion de i: %#lx\n"

.text
.global main
main:
    pushq %rbx          # Alineamos el stack para el uso de printf

    movq $format, %rdi  # El primer argumento es el formato.
    movq $1234, %rsi    # El valor a imprimir.
    xorq %rax, %rax     # Cantidad de valores de punto flotante.
    call printf

    leaq a_txt, %rdi
    movq %rsp, %rsi
    xorl %eax, %eax
    call printf

    leaq b_txt, %rdi
    leaq format, %rsi
    xorl %eax, %eax
    call printf

    leaq c_txt, %rdi
    leaq format, %rsi
    xorl %eax, %eax
    call printf

    leaq d_txt, %rdi
    movq (%rsp), %rsi
    xorl %eax, %eax
    call printf

    leaq e_txt, %rdi
    movq 8(%rsp), %rsi
    xorl %eax, %eax
    call printf

    leaq f_txt, %rdi
    movq i, %rsi
    xorl %eax, %eax
    call printf

    leaq g_txt, %rdi
    leaq i, %rsi
    xorl %eax, %eax
    call printf

    popq %rbx
    xorl %eax, %eax
    ret
