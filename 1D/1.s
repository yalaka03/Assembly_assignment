.data
list :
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

.text
.global main
main:
movq $0,%rax
movq list@GOTPCREL(%rip),%rdi
.l1:
cmpq $1,%rax
je .finish
movq $1,%rax
movq $1,%r9
.l2:
cmp $30,%r9
jg .l3
movw (%rdi,%r9,2),%r10w
movw 2(%rdi,%r9,2),%r11w
cmpw %r11w,%r10w
jg .swap
.l4:
addq $2,%r9

jmp .l2

.l3:
movq $0,%r9
.l22:
cmp $30,%r9
jg .l1
movw (%rdi,%r9,2),%r10w
movw 2(%rdi,%r9,2),%r11w
cmpw %r11w,%r10w
jg .swap2
.l24:
addq $2,%r9

jmp .l22

.swap :
movw %r10w,2(%rdi,%r9,2)
movw %r11w,(%rdi,%r9,2)
movq $0,%rax
jmp .l4

.swap2 :
movw %r10w,2(%rdi,%r9,2)
movw %r11w,(%rdi,%r9,2)
movq $0,%rax
jmp .l24

.finish :
ret
