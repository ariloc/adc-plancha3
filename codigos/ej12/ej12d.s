.global max_arr
max_arr: #arg1: dir memoria list. arg2: largo
        xorl %ecx, %ecx 
        xorl %eax, %eax

        movl (%rdi), %eax
        incl %ecx
max_while:
        cmpb %sil, %cl
        je max_end
max_cuerpo:
        cmovll (%rdi,%rcx,4), %eax
        incb %cl
        jmp max_while
max_end:
        ret

.global min_arr
min_arr: #arg1: dir memoria list. arg2: largo
        xorl %ecx, %ecx 
        xorl %eax, %eax

        movl (%rdi), %eax
        incl %ecx
min_while:
        cmpb %sil, %cl
        je min_end
min_cuerpo:
        cmovgl (%rdi,%rcx,4), %eax
        incb %cl
        jmp min_while
min_end:
        ret