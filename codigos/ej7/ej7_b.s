.text
.global main
main:
    movq $64, %rcx
    movq $-48, %rbx
    xorb %al, %al  #la cantidad de 1s se almacenara en el registro 'al'
etiqueta1:
    rolq $1, %rbx
    adcb $0, %al 
    loop etiqueta1
    ret
