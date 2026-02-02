.global _start

.global hamingdistance
hamingdistance:
xor %di,%si
movw $0,%ax
movw $1,%cx
.l1:
cmp $16,%cx
jg .l2
movw $1,%bx
and %si,%bx
addw %bx,%ax
incw %cx
sar $1,%si
jmp .l1

.l2:
ret

