.text
.global main
main:
    movq $-48, %rax
    rolq $32, %rax 
    ret
