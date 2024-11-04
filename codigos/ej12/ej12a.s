.data
list: .long 10, 20, 30, 40, 50, 60, 70, 80, 90, 100
length: .byte 10
mensaje: .asciz "Suma del arreglo: %d\nElemento maximo: %d\nElemento minimo: %d\nPromedio: %.2f\n"

.text
.global main
main:
        pushq %rbp
        movq %rsp, %rbp
   
        leaq list, %rdi   # arg1
        movb length, %sil # arg2

        # caller saved
        subq $0x20, %rsp    # reserva para después
        movq %rdi, -8(%rbp)
        movb %sil, -9(%rbp)

        call suma_arr
        movl %eax, -16(%rbp)

        movq -8(%rbp), %rdi
        movb -9(%rbp), %sil
        call max_arr
        movl %eax, -20(%rbp)

        movq -8(%rbp), %rdi
        movb -9(%rbp), %sil
        call min_arr
        movl %eax, -24(%rbp)

        movq -8(%rbp), %rdi
        movb -9(%rbp), %sil
        call prom_arr       # devuelve el prom %xmm0 para printf
     
        # preparacion de argumentos para printf
        movl -24(%rbp), %ecx
        movl -20(%rbp), %edx
        movl -16(%rbp), %esi           
        
        movb $1, %al        # registros vectoriales usados = 1
        leaq mensaje, %rdi  # dir de str formato
        
        call printf

        xorl %eax, %eax
        movq %rbp, %rsp
        popq %rbp
        ret

.global suma_arr
# arg1: dir. de memoria del arreglo (quad)
# arg2: longitud del arreglo (byte)
suma_arr: 
        xorl %ecx, %ecx 
        xorl %eax, %eax
suma_while:
        cmpb %sil, %cl
        je suma_end
suma_cuerpo:
        addl (%rdi,%rcx,4), %eax
        incb %cl
        jmp suma_while
suma_end:
        ret

.global max_arr
max_arr:
# arg1: dir. de memoria del arreglo (quad)
# arg2: longitud del arreglo (byte)
        xorl %ecx, %ecx 
        xorl %eax, %eax

        movl (%rdi), %eax
        incl %ecx
max_while:
        cmpb %sil, %cl
        je max_end
max_cuerpo:
        cmpl %eax, (%rdi,%rcx,4)
        jng max_continuar
        movl (%rdi,%rcx,4), %eax
max_continuar:
        incb %cl
        jmp max_while
max_end:
        ret

.global min_arr
min_arr:
# arg1: dir. de memoria del arreglo (quad)
# arg2: longitud del arreglo (byte)
        xorl %ecx, %ecx 
        xorl %eax, %eax

        movl (%rdi), %eax
        incl %ecx
min_while:
        cmpb %sil, %cl
        je min_end
min_cuerpo:
        cmpl %eax, (%rdi,%rcx,4)
        jnl min_continuar
        movl (%rdi,%rcx,4), %eax
min_continuar:
        incb %cl
        jmp min_while
min_end:
        ret

.global prom_arr
# arg1: dir. de memoria del arreglo (quad)
# arg2: longitud del arreglo (byte)
prom_arr:
        pushq %rsi          # preservar rsi
        call suma_arr
        popq %rsi
        
        cvtsi2sdq %rax, %xmm0

        movzb %sil, %rsi
        movb %sil, %cl
        cvtsi2sdq %rcx, %xmm1

        divsd %xmm1, %xmm0
        ret
