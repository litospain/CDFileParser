! ==========================================================
! Modulo: matsuprt.s (Libreria: brfw)
! ==========================================================

	.global	BrMaterialUpdate
	.global	_L_brbegin_bss_0AA8

	.section .text
	.align 1
BrMaterialUpdate:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r2
	add	#80,r2
	mov.b	@r2,r0
	and	#-4,r0
	mov.b	r0,@r2
	mov.l	@(20,r4),r1
	mov	#4,r3
	and	r3,r1
	tst	r1,r1
	bt.s	.L_txt_0020
	extu.w	r5,r5
	bra	.L_txt_0022
	or	#2,r0
.L_txt_0020:
	or	#1,r0
.L_txt_0022:
	mov.b	r0,@r2
	mov.l	@(52,r4),r1
	tst	r1,r1
	bt.s	.L_txt_0034
	mov	r4,r1
	add	#80,r1
	mov.b	@r1,r0
	or	#2,r0
	mov.b	r0,@r1
.L_txt_0034:
	mov.l	.L_pool_0048,r1
	mov.l	@r1,r1
	tst	r1,r1
	bt	.L_txt_0040
	jsr	@r1
	nop
.L_txt_0040:
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0048:
	.long	_L_brbegin_bss_0AA8

