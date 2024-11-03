# Escribimos un programa equivalente al compilado por gcc,
# en base al comportamiento observado antes descrito.
.data
    foo1_txt:   .asciz "Ejecutando foo1...\n"
    foo2_txt:   .asciz "Ejecutando foo2...\n"
    foo_print:  .asciz "0x%x\n"
    main_txt:   .asciz "0x%x 0x%x\n "
    a:          .long 0x7fffffff
    b:          .long 1

.text
.global foo1
foo1:
    leaq foo1_txt, %rdi
    xorl %eax, %eax
    call printf
    
    movl b, %eax
    sall $31, %eax
    addl %eax, a
    movl a, %esi

    leaq foo_print, %rdi
    xorl %eax, %eax
    call printf

    movl a, %eax
    ret
    
    
.global foo2
foo2:
    leaq foo2_txt, %rdi
    xorl %eax, %eax
    call printf

    movl b, %eax
    addl %eax, a
    movl a, %esi

    leaq foo_print, %rdi
    xorl %eax, %eax
    call printf

    movl a, %eax
    ret


.global main
main:
    pushq %rbx          # Alinear stack a 16 bytes, y preservar %rbx pues es callee saved

    call foo2
    movl %eax, %ebx     # %ebx callee saved
    call foo1
    movl %eax, %esi
    movl %ebx, %edx
    
    leaq main_txt, %rdi
    xorl %eax, %eax
    call printf

    popq %rbx           # Restaurar %rbx
    xorl %eax, %eax
    ret
