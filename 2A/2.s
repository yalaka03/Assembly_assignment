.global _start
.data
L :
.word 2
.word 5
.word 3
.word 7
.word 9
.word 1
.word 4
.word 6
.word 8
.word 12
.word 10
.word 11
.word 24
.word 53
.word 36
.word 78
.word 91
.word 13
.word 48
.word 65
.word 89
.word 120
.word 100
.word 11
.word 32
.word 75
.word 43
.word 87
.word 99
.word 71
.word 124
.word 576

tofind : .word 52
.text
.global main
main :
movq L@GOTPCREL(%rip),%rbx
movq tofind@GOTPCREL(%rip),%rcx
movw (%rcx),%cx
movq $0,%rax
movq $0,%r12
.L1:
cmpq $32,%rax
je .notfound
incq %r12
leaq (%rbx,%rax,2),%r9
cmpw %cx,(%r9)
jne .L2
je .found

.L2:
incq %rax
jmp .L1

.found :
movq %rax,%r11

ret

.notfound:
movq $-1,%r11

ret

