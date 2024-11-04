.data
list: .long 10, 20, 30, 40, 50, 60, 70, 80, 90, 100
length: .byte 10
mensaje: .asciz "Suma del arreglo: %d\nElemento maximo: %d\nElemento minimo: %d\nPromedio: %.2f\n"

.text
.global main
main:
        pushq %rbp # alineamiento de pila
   
        leaq list, %rdi   # arg1
        movb length, %sil # arg2

        # caller saved
        pushq %rsi
        pushq %rdi

        call suma_arr
        pushq %rax

        movq 8(%rsp),  %rdi
        movq 16(%rsp), %rsi
        call max_arr
        pushq %rax

        movq 16(%rsp),  %rdi
        movq 24(%rsp), %rsi
        call min_arr
        pushq %rax

        movq 24(%rsp),  %rdi
        movq 32(%rsp), %rsi
        call prom_arr
     
        # preparacion de argumentos para printf
        popq %rcx
        popq %rdx
        popq %rsi           
        
        addq $16, %rsp      # se 'liberan' los valores de rdi y rsi reservados
        movb $1, %al        # registros vectoriales usados = 1
        leaq mensaje, %rdi  # dir de str formato
        
        call printf

        popq %rbp # vaciado de pila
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
		# preservar rsi
		pushq %rsi
        call suma_arr
		popq %rsi
		
        cvtsi2sdq %rax, %xmm0

        movzb %sil, %rsi
        movb %sil, %cl
        cvtsi2sdq %rcx, %xmm1

        divsd %xmm1, %xmm0
        ret
