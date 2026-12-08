! ==========================================================
! Modulo: onscreen.s (Libreria: brzs)
! ==========================================================

	.global	BrOnScreenCheck

	.section .text
	.align 1
BrOnScreenCheck:
	sts.l	pr,@-r15
	mov	#1,r1
	shll16	r1
	mov.l	@(28,gbr),r0
	mov	r0,r2
	add	#32,r2
	bsr	.L_txt_007A
	mov	#0,r5
	mov.w	@(112,gbr),r0
	shll16	r0
	cmp/gt	r3,r0
	bf	.L_txt_0074
	add	#-12,r2
	bsr	.L_txt_007A
	not	r5,r5
	cmp/pz	r3
	bf	.L_txt_0074
	mov.l	@(104,gbr),r0
	shll8	r5
	swap.w	r3,r6
	mov.l	r0,@r5
	exts.w	r6,r6
	mov.l	r6,@(16,r5)
	shll16	r3
	mov.l	r3,@(20,r5)
	bsr	.L_txt_007A
	add	#-44,r2
	mov.w	@(132,gbr),r0
	shll16	r0
	mov.l	@(28,r5),r7
	dmuls.l	r0,r7
	neg	r3,r3
	sts	macl,r6
	sts	mach,r0
	xtrct	r0,r6
	cmp/gt	r3,r6
	bf	.L_txt_0074
	add	#-12,r2
	bsr	.L_txt_007A
	not	r5,r5
	cmp/gt	r3,r6
	bf	.L_txt_0074
	bsr	.L_txt_007A
	add	#4,r2
	mov.w	@(134,gbr),r0
	shll16	r0
	dmuls.l	r0,r7
	sts	macl,r6
	sts	mach,r0
	xtrct	r0,r6
	cmp/gt	r3,r6
	bf	.L_txt_0074
	add	#-12,r2
	bsr	.L_txt_007A
	not	r5,r5
	neg	r3,r3
	cmp/gt	r3,r6
	bf	.L_txt_0074
.L_txt_0074:
	lds.l	@r15+,pr
	rts
	movt	r0
.L_txt_007A:
	mov.l	@(12,r2),r0
	dmuls.l	r1,r0
	mov.l	@r2,r0
	xor	r5,r0
	shal	r0
	bf.s	.L_txt_008A
	mov	r4,r3
	add	#12,r3
.L_txt_008A:
	mac.l	@r2+,@r3+
	add	#4,r4
	mov.l	@r2,r0
	xor	r5,r0
	shal	r0
	bf.s	.L_txt_009A
	mov	r4,r3
	add	#12,r3
.L_txt_009A:
	mac.l	@r2+,@r3+
	add	#4,r4
	mov.l	@r2,r0
	xor	r5,r0
	shal	r0
	bf.s	.L_txt_00AA
	mov	r4,r3
	add	#12,r3
.L_txt_00AA:
	mac.l	@r2+,@r3+
	sts	macl,r3
	sts	mach,r0
	xtrct	r0,r3
	rts
	add	#-8,r4
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)

