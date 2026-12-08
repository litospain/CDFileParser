! ==========================================================
! Modulo: fixed.s (Libreria: brmt)
! ==========================================================

	.global	BrFixedAbs
	.global	BrFixedDiv
	.global	BrFixedDivF
	.global	BrFixedDivR
	.global	BrFixedFMac2
	.global	BrFixedFMac3
	.global	BrFixedFMac4
	.global	BrFixedLength2
	.global	BrFixedLength3
	.global	BrFixedLength4
	.global	BrFixedMac2
	.global	BrFixedMac2Div
	.global	BrFixedMac3
	.global	BrFixedMac3Div
	.global	BrFixedMac4
	.global	BrFixedMac4Div
	.global	BrFixedMul
	.global	BrFixedMulDiv
	.global	BrFixedRLength2
	.global	BrFixedRLength3
	.global	BrFixedRLength4
	.global	BrFixedRcp
	.global	BrFixedSqr
	.global	BrFixedSqr2
	.global	BrFixedSqr3
	.global	BrFixedSqr4

	.section .text
	.align 1
BrFixedAbs:
	cmp/pz	r4
	bt	.L_txt_000A
	mov	r4,r0
	rts
	neg	r0,r0
.L_txt_000A:
	rts
	mov	r4,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedMul:
	dmuls.l	r4,r5
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedMulDiv:
	dmuls.l	r4,r5
	mov	#-1,r0
	shll8	r0
	mov.l	r6,@r0
	sts	mach,r2
	mov.l	r2,@(16,r0)
	sts	macl,r1
	mov.l	r1,@(20,r0)
	rts
	mov.l	@(20,r0),r0
BrFixedDiv:
	mov	#-1,r0
	shll8	r0
	swap.w	r4,r1
	mov.l	r5,@r0
	exts.w	r1,r1
	mov.l	r1,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	rts
	mov.l	@(20,r0),r0
BrFixedDivR:
	mov	#-1,r0
	shll8	r0
	swap.w	r4,r1
	mov.l	r5,@r0
	exts.w	r1,r1
	mov.l	r1,@(16,r0)
	shlr16	r1
	shll16	r4
	or	r4,r1
	mov.l	r1,@(20,r0)
	rts
	mov.l	@(20,r0),r0
BrFixedDivF:
	mov	#-1,r0
	shll8	r0
	xor	r1,r1
	mov.l	r5,@r0
	shar	r4
	mov.l	r4,@(16,r0)
	rotcr	r1
	mov.l	r1,@(20,r0)
	rts
	mov.l	@(20,r0),r0
BrFixedRcp:
	mov	#-1,r0
	shll8	r0
	mov.l	r4,@r0
	mov	#1,r1
	mov.l	r1,@(16,r0)
	xor	r1,r1
	mov.l	r1,@(20,r0)
	rts
	mov.l	@(20,r0),r0
	.short	0x0000	! raw: .word 0x0000
BrFixedMac2:
	dmuls.l	r4,r5
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	rts
	xtrct	r1,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedMac3:
	mov	r15,r1
	dmuls.l	r4,r5
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r1+,@r1+
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
BrFixedMac4:
	mov	r15,r1
	dmuls.l	r4,r5
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r1+,@r1+
	mac.l	@r1+,@r1+
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedFMac2:
	exts.w	r4,r4
	dmuls.l	r4,r5
	exts.w	r6,r6
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	xtrct	r1,r0
	rts
	add	r0,r0
BrFixedFMac3:
	exts.w	r4,r4
	dmuls.l	r4,r5
	exts.w	r6,r6
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	mov.l	@r15,r6
	exts.w	r6,r6
	mov.l	@(4,r15),r7
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	xtrct	r1,r0
	rts
	add	r0,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedFMac4:
	exts.w	r4,r4
	dmuls.l	r4,r5
	exts.w	r6,r6
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	mov.l	@r15,r6
	exts.w	r6,r6
	mov.l	@(4,r15),r7
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	mov.l	@(8,r15),r6
	exts.w	r6,r6
	mov.l	@(12,r15),r7
	dmuls.l	r6,r7
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	xtrct	r1,r0
	rts
	add	r0,r0
BrFixedMac2Div:
	dmuls.l	r4,r5
	mov	#-1,r4
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r6,r7
	shll8	r4
	sts	macl,r2
	sts	mach,r3
	clrt
	mov.l	@r15,r5
	addc	r2,r0
	mov.l	r5,@r4
	addc	r3,r1
	mov.l	r1,@(16,r4)
	mov.l	r0,@(20,r4)
	rts
	mov.l	@(20,r4),r0
	.short	0x0000	! raw: .word 0x0000
BrFixedMac3Div:
	mov	r15,r1
	dmuls.l	r4,r5
	mov	#-1,r2
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r1+,@r1+
	mov.l	@r1,r3
	shll8	r2
	mov.l	r3,@r2
	sts	mach,r1
	mov.l	r1,@(16,r2)
	sts	macl,r0
	mov.l	r0,@(20,r2)
	rts
	mov.l	@(20,r2),r0
BrFixedMac4Div:
	mov	r15,r1
	dmuls.l	r4,r5
	mov	#-1,r2
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r1+,@r1+
	mac.l	@r1+,@r1+
	mov.l	@r1,r3
	shll8	r2
	mov.l	r3,@r2
	sts	mach,r1
	mov.l	r1,@(16,r2)
	sts	macl,r0
	mov.l	r0,@(20,r2)
	rts
	mov.l	@(20,r2),r0
	.short	0x0000	! raw: .word 0x0000
BrFixedSqr:
	dmuls.l	r4,r4
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedSqr2:
	dmuls.l	r4,r4
	sts	macl,r0
	sts	mach,r1
	dmuls.l	r5,r5
	clrt
	sts	macl,r2
	sts	mach,r3
	addc	r2,r0
	addc	r3,r1
	rts
	xtrct	r1,r0
	.short	0x0000	! raw: .word 0x0000
BrFixedSqr3:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
BrFixedSqr4:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov.l	r7,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r0
	sts	mach,r1
	rts
	xtrct	r1,r0
BrFixedLength2:
	dmuls.l	r4,r4
	sts	mach,r1
	sts	macl,r0
	dmuls.l	r5,r5
	clrt
	sts	mach,r5
	sts	macl,r4
	addc	r0,r4
	bra	.L_txt_024C
	addc	r1,r5
BrFixedLength3:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r4
	bra	.L_txt_024C
	sts	mach,r5
	.short	0x0000	! raw: .word 0x0000
BrFixedLength4:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov.l	r7,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r4
	bra	.L_txt_024C
	sts	mach,r5
	.short	0x0000	! raw: .word 0x0000
.L_txt_024C:
	xor	r2,r2
	xor	r0,r0
	xor	r1,r1
	mov	#16,r3
.L_txt_0254:
	shal	r5
	rotcl	r2
	shal	r5
	rotcl	r2
	add	r0,r0
	add	r1,r1
	cmp/gt	r1,r2
	bf	.L_txt_026A
	subc	r1,r2
	add	#1,r0
	add	#2,r1
.L_txt_026A:
	dt	r3
	bf	.L_txt_0254
	mov	#16,r3
.L_txt_0270:
	shal	r4
	rotcl	r2
	shal	r4
	rotcl	r2
	add	r0,r0
	add	r1,r1
	cmp/gt	r1,r2
	bf	.L_txt_0286
	subc	r1,r2
	add	#1,r0
	add	#2,r1
.L_txt_0286:
	dt	r3
	bf	.L_txt_0270
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
BrFixedRLength2:
	dmuls.l	r4,r4
	sts	mach,r1
	sts	macl,r0
	dmuls.l	r5,r5
	clrt
	sts	mach,r5
	sts	macl,r4
	addc	r0,r4
	.short	0xA016	! raw: bra	000002d0	(slot addc	r1,r5)
	addc	r1,r5
BrFixedRLength3:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r4
	.short	0xA00D	! raw: bra	000002d0	(slot sts	mach,r5)
	sts	mach,r5
	.short	0x0000	! raw: .word 0x0000
BrFixedRLength4:
	dmuls.l	r4,r4
	mov.l	r5,@-r15
	mov.l	r6,@-r15
	mov.l	r7,@-r15
	mov	r15,r0
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	mac.l	@r0+,@r15+
	sts	macl,r4
	.short	0xA001	! raw: bra	000002d0	(slot sts	mach,r5)
	sts	mach,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)

