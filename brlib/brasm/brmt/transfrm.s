! ==========================================================
! Modulo: transfrm.s (Libreria: brmt)
! ==========================================================

	.global	BrEulerToMatrix34
	.global	BrFixedLength3
	.global	BrMatrix34Identity
	.global	BrMatrix34LPNormalise
	.global	BrMatrix34Post
	.global	BrMatrix34PostTransform
	.global	BrMatrix34Pre
	.global	BrMatrix34PreTransform
	.global	BrMatrix34ToEuler
	.global	BrMatrix34ToQuat
	.global	BrMatrix34ToTransform
	.global	BrMatrix34Translate
	.global	BrMatrix4Pre34
	.global	BrMatrix4PreTransform
	.global	BrQuatToMatrix34
	.global	BrTransformToMatrix34
	.global	BrTransformToTransform

	.section .text
	.align 1
BrTransformToMatrix34:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-120,r15
	mov	r15,r14
	mov	r5,r9
	mov.w	@r9,r1
	extu.w	r1,r2
	mov	#6,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_0026
	mov	r4,r10
	bra	.L_txt_02B4
	nop
.L_txt_0026:
	mov	r2,r1
	add	r1,r1
	mova	.L_pool_0034,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
.L_pool_0034:
	mov.l	@(r0,r0),r0
	mov.l	@(r0,r0),r0
	sts	fpul,r0
	.short	0x0068	! raw: .word 0x0068
	stc	gbr,r1
	mov.l	r7,@(r0,r0)
	.short	0x027A	! raw: .word 0x027a
	mov	r9,r1
	add	#4,r1
	mov.l	@r1+,r2
	mov.l	r2,@r10
	mov	r10,r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1,r1
	bra	.L_txt_02B4
	mov.l	r1,@(4,r2)
	mov	r9,r5
	add	#4,r5
	mov.l	.L_pool_02CC,r0
	jsr	@r0
	mov	r10,r4
	bra	.L_txt_02A2
	mov.l	@(40,r9),r1
	mov	r9,r5
	add	#4,r5
	mov.l	.L_pool_02D0,r0
	jsr	@r0
	mov	r10,r4
	bra	.L_txt_02A2
	mov.l	@(40,r9),r1
	mov.l	@(48,r9),r7
	mov.l	@(44,r9),r6
	mov.l	.L_pool_02D4,r1
	mov.l	@(40,r9),r5
	jsr	@r1
	mov	r10,r4
	bra	.L_txt_02B6
	add	#120,r14
.L_txt_00BA:
	mov.l	r0,@(36,r14)
	mov.l	@r8,r1
	mov	#-1,r11
	shll8	r11
	mov.l	r0,@r11
	mov	#1,r0
	mov.l	r0,@(16,r11)
	xor	r0,r0
	mov.l	r0,@(20,r11)
	mov.l	@(20,r11),r0
	mov.l	@(44,r14),r12
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(48,r14),r13
	mov.l	r1,@(24,r14)
	mov.l	@(4,r8),r1
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(52,r14),r11
	mov.l	r1,@(28,r14)
	mov.l	@(8,r8),r1
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	bra	.L_txt_0166
	mov.l	r1,@(32,r14)
.L_txt_00F8:
	mov.l	r0,@(36,r14)
	add	r14,r12
	mov.l	@r12,r12
	mov	#-1,r12
	shll8	r12
	mov.l	r0,@r12
	mov	#1,r0
	mov.l	r0,@(16,r12)
	xor	r0,r0
	mov.l	r0,@(20,r12)
	mov.l	@(20,r12),r0
	mov	#72,r13
	mov.l	@r14,r1
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov	#76,r11
	mov.l	r1,@r14
	mov.l	@(4,r14),r1
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov	#80,r12
	mov.l	r1,@(4,r14)
	mov.l	@(8,r14),r1
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r1,r0
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	bra	.L_txt_0204
	mov.l	r1,@(8,r14)
	mov	r9,r8
	mov.l	@(12,r9),r6
	add	#4,r8
	mov.l	@(4,r8),r5
	mov.l	.L_pool_02D8,r0
	jsr	@r0
	mov.l	@r8,r4
	mov	#2,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_00BA
	mov.l	@(40,r14),r11
	mov.l	.L_pool_02DC,r1
	mov.l	r1,@(24,r14)
	mov	#0,r1
	mov.l	r1,@(28,r14)
	mov.l	r1,@(32,r14)
.L_txt_0166:
	mov.l	@(24,r14),r1
	neg	r1,r1
	mov.l	r1,@(24,r14)
	mov.l	@(28,r14),r1
	neg	r1,r1
	mov.l	r1,@(28,r14)
	mov.l	@(32,r14),r1
	neg	r1,r1
	mov.l	r1,@(32,r14)
	mov	r9,r2
	add	#16,r2
	mov	#108,r13
	mov.l	@(4,r2),r4
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r4,r1
	sts	macl,r4
	sts	mach,r13
	xtrct	r13,r4
	mov.l	@(8,r2),r1
	mov	#112,r11
	mov.l	@(28,r14),r12
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	sub	r1,r4
	mov.l	r4,@r14
	mov.l	@(8,r2),r5
	mov	#116,r12
	mov.l	@(24,r14),r13
	add	r14,r12
	mov.l	@r12,r12
	mov.l	@r2,r1
	mov.l	@(56,r14),r11
	dmuls.l	r5,r13
	sts	macl,r5
	sts	mach,r12
	xtrct	r12,r5
	mov.l	@(32,r14),r13
	dmuls.l	r1,r13
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	sub	r1,r5
	mov.l	r5,@(4,r14)
	mov.l	@r2,r6
	mov.l	@(28,r14),r12
	mov	#64,r11
	mov.l	@(4,r2),r1
	add	r14,r11
	mov.l	@r11,r11
	mov.l	@(60,r14),r13
	dmuls.l	r6,r12
	sts	macl,r6
	sts	mach,r13
	xtrct	r13,r6
	mov.l	@(24,r14),r12
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	sub	r1,r6
	mov.l	.L_pool_02D8,r0
	jsr	@r0
	mov.l	r6,@(8,r14)
	mov	#2,r1
	cmp/gt	r1,r0
	bf.s	.L_txt_01FA
	mov	#68,r12
	bra	.L_txt_00F8
	nop
.L_txt_01FA:
	mov.l	.L_pool_02DC,r1
	mov.l	r1,@r14
	mov	#0,r1
	mov.l	r1,@(4,r14)
	mov.l	r1,@(8,r14)
.L_txt_0204:
	mov.l	@(28,r14),r1
	mov	#84,r12
	mov.l	@(8,r14),r13
	add	r14,r12
	mov.l	@r12,r12
	mov.l	@(32,r14),r2
	dmuls.l	r1,r13
.L_txt_0212:
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(4,r14),r11
	mov	#88,r13
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r2,r11
	sts	macl,r2
	sts	mach,r13
	xtrct	r13,r2
	sub	r2,r1
	mov.l	@r14,r12
	mov	#92,r11
	mov.l	@(24,r14),r2
	mov.l	r1,@(12,r14)
	mov.l	@(32,r14),r1
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov	#96,r12
	mov.l	@(8,r14),r13
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r2,r13
	sts	macl,r2
	sts	mach,r12
	xtrct	r12,r2
	sub	r2,r1
	mov.l	@(28,r14),r2
	mov.l	r1,@(16,r14)
	mov.l	@(24,r14),r1
	mov	#100,r13
	mov.l	@(4,r14),r11
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@r14,r12
	mov	#104,r11
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r2,r12
	sts	macl,r2
	sts	mach,r11
	xtrct	r11,r2
	sub	r2,r1
	mov.l	r1,@(20,r14)
	mov.l	@r14,r1
	mov.l	r1,@r10
	mov.l	@(4,r14),r1
	mov.l	r1,@(4,r10)
	mov.l	@(8,r14),r1
	mov.l	r1,@(8,r10)
	mov.l	@(12,r14),r1
	mov.l	r1,@(12,r10)
	mov.l	@(16,r14),r1
	mov.l	r1,@(16,r10)
	mov.l	@(20,r14),r1
	mov.l	r1,@(20,r10)
	mov.l	@(24,r14),r1
	mov.l	r1,@(24,r10)
	mov.l	@(28,r14),r1
	mov.l	r1,@(28,r10)
	mov.l	@(32,r14),r1
	mov.l	r1,@(32,r10)
	mov.l	@(40,r9),r1
.L_txt_02A2:
	mov.l	r1,@(36,r10)
	mov.l	@(44,r9),r1
	mov.l	r1,@(40,r10)
	mov.l	@(48,r9),r1
	bra	.L_txt_02B4
	mov.l	r1,@(44,r10)
	mov.l	.L_pool_02E0,r1
	jsr	@r1
	mov	r10,r4
.L_txt_02B4:
	add	#120,r14
.L_txt_02B6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_02CC:
	.long	BrQuatToMatrix34
.L_pool_02D0:
	.long	BrEulerToMatrix34
.L_pool_02D4:
	.long	BrMatrix34Translate
.L_pool_02D8:
	.long	BrFixedLength3
.L_pool_02DC:
	.long	0x00010000
.L_pool_02E0:
	.long	BrMatrix34Identity
BrMatrix34PreTransform:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r15,r14
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_0306
	mov	r4,r8
	mov.l	.L_pool_0314,r1
	jsr	@r1
	mov	r14,r4
	mov.l	.L_pool_0318,r1
	mov	r14,r5
	jsr	@r1
	mov	r8,r4
.L_txt_0306:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0314:
	.long	BrTransformToMatrix34
.L_pool_0318:
	.long	BrMatrix34Pre
BrMatrix34PostTransform:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r15,r14
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_033E
	mov	r4,r8
	mov.l	.L_pool_034C,r1
	jsr	@r1
	mov	r14,r4
	mov.l	.L_pool_0350,r1
	mov	r14,r5
	jsr	@r1
	mov	r8,r4
.L_txt_033E:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_034C:
	.long	BrTransformToMatrix34
.L_pool_0350:
	.long	BrMatrix34Post
BrMatrix4PreTransform:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r15,r14
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_0376
	mov	r4,r8
	mov.l	.L_pool_0384,r1
	jsr	@r1
	mov	r14,r4
	mov.l	.L_pool_0388,r1
	mov	r14,r5
	jsr	@r1
	mov	r8,r4
.L_txt_0376:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0384:
	.long	BrTransformToMatrix34
.L_pool_0388:
	.long	BrMatrix4Pre34
BrMatrix34ToTransform:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.w	@r8,r1
	extu.w	r1,r2
	mov	#6,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_03A8
	mov	r5,r9
	bra	.L_txt_04B6
	nop
.L_txt_03A8:
	mov	r2,r1
	add	r1,r1
	mova	.L_pool_03B8,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_03B8:
	mov.l	@(r0,r0),r0
	sts	fpul,r0
	.short	0x00B0	! raw: .word 0x00b0
	mov.l	@(r0,r11),r0
	mov.l	r12,@(r0,r0)
	stc	r7_bank,r0
	mov.l	@(r0,r15),r0
	mov	r8,r2
	mov.l	@r9+,r1
	add	#4,r2
	mov.l	r1,@r2
	mov	r9,r1
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1,r1
	bra	.L_txt_04B6
	mov.l	r1,@(4,r2)
	mov	r8,r4
	add	#4,r4
	mov.l	@r9+,r1
	mov	r4,r2
	mov.l	r1,@r4
	mov	r9,r1
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1,r1
	mov.l	r1,@(4,r2)
	mov.l	.L_pool_04C4,r1
	jsr	@r1
	mov	r4,r5
	bra	.L_txt_04B8
	mov	r14,r15
	mov	r8,r4
	add	#4,r4
	mov.l	.L_pool_04C8,r0
.L_txt_046E:
	jsr	@r0
	mov	r9,r5
	bra	.L_txt_04AC
	mov.l	@(36,r9),r1
	mov	r8,r4
	mov.l	.L_pool_04CC,r0
	bra	.L_txt_046E
	add	#4,r4
	mov	r8,r2
	mov.l	@(24,r9),r1
	add	#4,r2
	mov.l	r1,@r2
	mov.l	@(28,r9),r1
	mov.l	r1,@(4,r2)
	mov.l	@(32,r9),r1
	mov.l	r1,@(12,r8)
	mov.l	@(16,r8),r1
	tst	r1,r1
	bf	.L_txt_04AA
	mov.l	@(20,r8),r1
	tst	r1,r1
	bf	.L_txt_04AA
	mov.l	@(24,r8),r1
	tst	r1,r1
	bf.s	.L_txt_04AA
	mov	#0,r2
	mov.l	r2,@(16,r8)
	mov.l	.L_pool_04D0,r1
	mov.l	r1,@(20,r8)
	mov.l	r2,@(24,r8)
.L_txt_04AA:
	mov.l	@(36,r9),r1
.L_txt_04AC:
	mov.l	r1,@(40,r8)
	mov.l	@(40,r9),r1
	mov.l	r1,@(44,r8)
	mov.l	@(44,r9),r1
	mov.l	r1,@(48,r8)
.L_txt_04B6:
	mov	r14,r15
.L_txt_04B8:
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_04C4:
	.long	BrMatrix34LPNormalise
.L_pool_04C8:
	.long	BrMatrix34ToQuat
.L_pool_04CC:
	.long	BrMatrix34ToEuler
.L_pool_04D0:
	.long	0x00010000
BrTransformToTransform:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r4,r9
	mov.w	@r9,r2
	mov	r5,r8
	mov.w	@r8,r1
	extu.w	r2,r2
	extu.w	r1,r1
	cmp/eq	r1,r2
	bf.s	.L_txt_0540
	mov	r15,r14
	mov.l	@r8+,r1
	mov	r9,r2
	mov.l	r1,@r9
	mov	r8,r1
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1+,r3
	add	#4,r2
	mov.l	r3,@r2
	mov.l	@r1,r1
	bra	.L_txt_0570
	mov.l	r1,@(4,r2)
.L_txt_0540:
	mov	#1,r1
	cmp/hi	r1,r2
	bt	.L_txt_0560
	add	#4,r9
	mov.l	.L_pool_0580,r1
	mov	r8,r5
	jsr	@r1
	mov	r9,r4
	mov.w	@r8,r1
	extu.w	r1,r1
	tst	r1,r1
	bf.s	.L_txt_0570
	mov	r9,r5
	mov.l	.L_pool_0584,r1
	bra	.L_txt_056C
	nop
.L_txt_0560:
	mov.l	.L_pool_0580,r1
	mov	r8,r5
	jsr	@r1
	mov	r14,r4
	mov.l	.L_pool_0588,r1
	mov	r14,r5
.L_txt_056C:
	jsr	@r1
	mov	r9,r4
.L_txt_0570:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0580:
	.long	BrTransformToMatrix34
.L_pool_0584:
	.long	BrMatrix34LPNormalise
.L_pool_0588:
	.long	BrMatrix34ToTransform

