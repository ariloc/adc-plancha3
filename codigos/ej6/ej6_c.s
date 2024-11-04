.text
.global main
main:
    movl $-1, %eax
    andl $0xffffff00, %eax  # 0xffffff00 = -256
    ret
