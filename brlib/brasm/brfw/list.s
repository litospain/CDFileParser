! ==========================================================
! Modulo: list.s (Libreria: brfw)
! ==========================================================

	.global	BrAddHead
	.global	BrAddTail
	.global	BrInsert
	.global	BrNewList
	.global	BrRemHead
	.global	BrRemTail
	.global	BrRemove
	.global	BrSimpleAddHead
	.global	BrSimpleInsert
	.global	BrSimpleNewList
	.global	BrSimpleRemHead
	.global	BrSimpleRemove

	.section .text
	.align 1
BrNewList:
	mov.l	r14,@-r15
	mov	r15,r14
	mov	r4,r2
	add	#4,r2
	mov.l	r2,@r4
	mov.l	r4,@(8,r4)
	mov	#0,r1
	mov.l	r1,@r2
	rts
	mov.l	@r15+,r14
BrAddHead:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	r4,@(4,r5)
	mov.l	@r4,r1
	mov.l	r1,@r5
	mov.l	r5,@(4,r1)
	mov.l	r5,@r4
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrAddTail:
	mov.l	r14,@-r15
	mov	r15,r14
	mov	r4,r1
	add	#4,r1
	mov.l	r1,@r5
	mov.l	@(8,r4),r1
	mov.l	r1,@(4,r5)
	mov.l	r5,@r1
	mov.l	r5,@(8,r4)
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrRemHead:
	mov.l	r14,@-r15
	mov	r4,r1
	mov.l	@r1+,r0
	cmp/eq	r1,r0
	bt.s	.L_txt_0052
	mov	r15,r14
	mov.l	@r0,r1
	bra	.L_txt_0054
	mov.l	r1,@r4
.L_txt_0052:
	mov	#0,r0
.L_txt_0054:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrRemTail:
	mov.l	r14,@-r15
	mov.l	@(8,r4),r0
	cmp/eq	r4,r0
	bt.s	.L_txt_006C
	mov	r15,r14
	mov.l	@(4,r0),r1
	bra	.L_txt_006E
	mov.l	r1,@(8,r4)
.L_txt_006C:
	mov	#0,r0
.L_txt_006E:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
BrInsert:
	mov.l	r14,@-r15
	mov.l	@r5,r1
	mov	r15,r14
	mov.l	r1,@r6
	mov.l	r5,@(4,r6)
	mov.l	@r5,r1
	mov.l	r6,@(4,r1)
	mov.l	r6,@r5
	rts
	mov.l	@r15+,r14
BrRemove:
	mov.l	r14,@-r15
	mov	r4,r0
	mov.l	@r0,r2
	mov.l	@(4,r0),r1
	mov.l	r1,@(4,r2)
	mov.l	@(4,r0),r2
	mov	r15,r14
	mov.l	@r0,r1
	mov.l	r1,@r2
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrSimpleNewList:
	mov.l	r14,@-r15
	mov	r15,r14
	mov	#0,r1
	mov.l	r1,@r4
	rts
	mov.l	@r15+,r14
BrSimpleAddHead:
	mov.l	r14,@-r15
	mov.l	@r4,r1
	mov	r15,r14
	mov.l	r1,@r5
	mov.l	@r5,r1
	tst	r1,r1
	bt.s	.L_txt_00BE
	mov.l	r4,@(4,r5)
	mov.l	r5,@(4,r1)
.L_txt_00BE:
	mov.l	r5,@r4
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrSimpleRemHead:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	@r4,r8
	tst	r8,r8
	bt.s	.L_txt_00DC
	mov	r15,r14
	mov.l	.L_pool_00E8,r0
	jsr	@r0
	mov	r8,r4
.L_txt_00DC:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_00E8:
	.long	BrSimpleRemove
BrSimpleInsert:
	mov.l	r14,@-r15
	mov.l	@r5,r1
	mov	r15,r14
	mov.l	r1,@r6
	mov.l	@r6,r1
	tst	r1,r1
	bt.s	.L_txt_00FE
	mov.l	r5,@(4,r6)
	mov.l	r6,@(4,r1)
.L_txt_00FE:
	mov.l	r6,@r5
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrSimpleRemove:
	mov.l	r14,@-r15
	mov	r4,r0
	mov.l	@(4,r0),r2
	mov.l	@r0,r1
	mov.l	r1,@r2
	mov.l	@r0,r2
	tst	r2,r2
	bt.s	.L_txt_011E
	mov	r15,r14
	mov.l	@(4,r0),r1
	mov.l	r1,@(4,r2)
.L_txt_011E:
	mov	#0,r1
	mov.l	r1,@(4,r0)
	mov.l	r1,@r0
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x4E75	! raw: .word 0x4e75
	extu.b	r6,r12
	.byte	0x00

