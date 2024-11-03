
funcA:
  movl $1, %eax
  sall $31, %eax
  ret

funcB:
  movl $1, %eax
  sall $15, %eax
  movl $1, %ebx
  sall $31, %ebx
  orl %ebx, %eax
  ret

funcC:
  movl $-1, %eax
  andl $0xffffff00, %eax
  ret

funcD:
  movl $0xaa, %eax
  sall $24, %eax
  orl $0xaa, %eax
  ret

funcE:
  movl $5, %eax
  sall $8, %eax
  ret

funcF:
  movl $-1, %eax
  movl $1, %ebx
  sall $8, %ebx
  notl %ebx
  andl %ebx, %eax
  ret

funcG:
  movl $0, %eax
  movl $1, %ebx
  subl %ebx, %eax
  ret

funcH:
  movl 0x80000000, %eax
  addl 0x80000000, %eax
  ret

ej7_a:
  movq $-48, %rax
  rolq $32, %rax 
  ret

ej7_b:
  movq $64, %rcx
  movq $-48, %rax
  movb $0, %bl 
  etiqueta1:
  rolq $1, %rax
  adcb $0, %bl 
  loop etiqueta1
  etiqueta2:
  movb %bl, %al
  ret