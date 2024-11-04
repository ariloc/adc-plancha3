.text
.global main
main:
    movl $0xaa, %eax
    sall $24, %eax
    orl $0xaa, %eax
    ret
