.text
.global findCapitals
findCapitals :
movq %rdi,%rbx
movq $0,%rcx
movq $0,%rax



.L1:
cmp $31,%rcx
jg finish
leaq (%rdi,%rcx,1),%rbx
cmpb $65,(%rbx)
jl .L2
cmpb $90,(%rbx)
jg .L2
incq %rax
incq %rcx
jmp .L1
.L2 :
incq %rcx
jmp .L1
finish :
ret



