.data
    longitud:   .long 10
    arreglo:    .byte 1, 2, 3, 4, 5, 6, 7, 8, 9, 0

.text
.global main
main:
    leaq arreglo, %rdi
    movl longitud, %esi
    call str_reverse
    xorl %eax, %eax
    ret

.global str_reverse 
# arg1: direccion de memoria del array (quad) 
# arg2: longitud del array (long)
str_reverse:
    movl %esi, %ecx

    xorq %rax, %rax # indice de desplazamiento
    xorq %rdx, %rdx
for1: # carga en la pila los elementos
    movb (%rdi,%rax,1), %dl
    pushq %rdx
    incl %eax
    loop for1

    movl %eax, %ecx         # ecx vuelve a contener la longitud
    xorl %eax, %eax
for2:                       # extrae los elementos de la pila
                            # y los guarda en orden inverso en el array
    popq %rdx
    movb %dl, (%rdi,%rax,1)
    incl %eax
    loop for2

    ret

