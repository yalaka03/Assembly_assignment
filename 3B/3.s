.global _start

.text
.global rotateby90
rotateby90:
//%rsi->n
//size is 16 bit
movq $0,%rax
.l1:
cmpq $4,%rax
je .finish
movq $7,%rcx
subq %rax,%rcx
movq %rax,%rbx
.l2:
cmp %rcx,%rbx
jge .l3
movq $7,%rdx
subq %rbx,%rdx
leaq (%rax,%rax,4),%r9
leaq (%r9,%rax,2),%r9
leaq (%r9,%rax,1),%r9
leaq (%rdi,%r9,2),%r9
leaq (%r9,%rbx,2),%r9
movw (%r9),%r11w
leaq (%rdx,%rdx,4),%r10
leaq (%r10,%rdx,2),%r10
leaq (%r10,%rdx,1),%r10
leaq (%rdi,%r10,2),%r10
leaq (%r10,%rax,2),%r10
movw (%r10),%r12w
movw %r12w,(%r9)
leaq (%rcx,%rcx,4),%r9
leaq (%r9,%rcx,2),%r9
leaq (%r9,%rcx,1),%r9
leaq (%rdi,%r9,2),%r9
leaq (%r9,%rdx,2),%r9
movw (%r9),%r12w
movw %r12w,(%r10)
leaq (%rbx,%rbx,4),%r10
leaq (%r10,%rbx,2),%r10
leaq (%r10,%rbx,1),%r10
leaq (%rdi,%r10,2),%r10
leaq (%r10,%rcx,2),%r10
movw (%r10),%r12w
movw %r12w,(%r9)
movw %r11w,(%r10)
incq %rbx
jmp .l2

.l3:
incq %rax
jmp .l1

.finish:
ret











