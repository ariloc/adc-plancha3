.text
.global main
main:
    movl $1, %eax
    sall $15, %eax
    movl $1, %ebx
    sall $31, %ebx
    orl %ebx, %eax
    ret
