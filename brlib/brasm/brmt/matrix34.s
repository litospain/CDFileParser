! ==========================================================
! Modulo: matrix34.s (Libreria: brmt)
! ==========================================================

	.global	BrFixedCos
	.global	BrFixedLength2
	.global	BrFixedLength3
	.global	BrFixedSin
	.global	BrMatrix34Copy
	.global	BrMatrix34Copy4
	.global	BrMatrix34Identity
	.global	BrMatrix34Inverse
	.global	BrMatrix34LPInverse
	.global	BrMatrix34LPNormalise
	.global	BrMatrix34Mul
	.global	BrMatrix34Post
	.global	BrMatrix34PostRotate
	.global	BrMatrix34PostRotateX
	.global	BrMatrix34PostRotateY
	.global	BrMatrix34PostRotateZ
	.global	BrMatrix34PostScale
	.global	BrMatrix34PostShearX
	.global	BrMatrix34PostShearY
	.global	BrMatrix34PostShearZ
	.global	BrMatrix34PostTranslate
	.global	BrMatrix34Pre
	.global	BrMatrix34PreRotate
	.global	BrMatrix34PreRotateX
	.global	BrMatrix34PreRotateY
	.global	BrMatrix34PreRotateZ
	.global	BrMatrix34PreScale
	.global	BrMatrix34PreShearX
	.global	BrMatrix34PreShearY
	.global	BrMatrix34PreShearZ
	.global	BrMatrix34PreTranslate
	.global	BrMatrix34RollingBall
	.global	BrMatrix34Rotate
	.global	BrMatrix34RotateX
	.global	BrMatrix34RotateY
	.global	BrMatrix34RotateZ
	.global	BrMatrix34Scale
	.global	BrMatrix34ShearX
	.global	BrMatrix34ShearY
	.global	BrMatrix34ShearZ
	.global	BrMatrix34TApplyFV
	.global	BrMatrix34Translate
	.global	mattmp1
	.global	mattmp2

	.section .text
	.align 1
BrMatrix34Copy:
	mov.l	r14,@-r15
	mov.l	@r5,r1
	mov.l	r1,@r4
	mov.l	@(4,r5),r1
	mov.l	r1,@(4,r4)
	mov.l	@(8,r5),r1
	mov.l	r1,@(8,r4)
	mov.l	@(12,r5),r1
	mov.l	r1,@(12,r4)
	mov.l	@(16,r5),r1
	mov.l	r1,@(16,r4)
	mov.l	@(20,r5),r1
	mov.l	r1,@(20,r4)
	mov.l	@(24,r5),r1
	mov.l	r1,@(24,r4)
	mov.l	@(28,r5),r1
	mov.l	r1,@(28,r4)
	mov.l	@(32,r5),r1
	mov.l	r1,@(32,r4)
	mov.l	@(36,r5),r1
	mov.l	r1,@(36,r4)
	mov.l	@(40,r5),r1
	mov	r15,r14
	mov.l	r1,@(40,r4)
	mov.l	@(44,r5),r1
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
BrMatrix34Identity:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_005C,r2
	mov.l	r2,@r4
	mov	#0,r1
	mov.l	r1,@(4,r4)
	mov.l	r1,@(8,r4)
	mov.l	r1,@(12,r4)
	mov.l	r2,@(16,r4)
	mov.l	r1,@(20,r4)
	mov.l	r1,@(24,r4)
	mov.l	r1,@(28,r4)
	mov.l	r2,@(32,r4)
	mov.l	r1,@(36,r4)
	mov.l	r1,@(40,r4)
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
.L_pool_005C:
	.long	0x00010000
BrMatrix34RotateX:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	extu.w	r9,r9
	mov.l	.L_pool_00AC,r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r10
	mov.l	.L_pool_00B0,r0
	jsr	@r0
	mov	r9,r4
	mov.l	.L_pool_00B4,r1
	mov.l	r1,@r8
	mov	#0,r1
	mov.l	r1,@(4,r8)
	mov.l	r1,@(8,r8)
	mov.l	r1,@(12,r8)
	mov.l	r0,@(16,r8)
	mov.l	r10,@(20,r8)
	mov.l	r1,@(24,r8)
	neg	r10,r2
	mov.l	r2,@(28,r8)
	mov.l	r0,@(32,r8)
	mov.l	r1,@(36,r8)
	mov.l	r1,@(40,r8)
	mov.l	r1,@(44,r8)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_00AC:
	.long	BrFixedSin
.L_pool_00B0:
	.long	BrFixedCos
.L_pool_00B4:
	.long	0x00010000
BrMatrix34RotateY:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	extu.w	r9,r9
	mov.l	.L_pool_0104,r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r10
	mov.l	.L_pool_0108,r0
	jsr	@r0
	mov	r9,r4
	mov.l	r0,@r8
	mov	#0,r2
	mov.l	r2,@(4,r8)
	neg	r10,r1
	mov.l	r1,@(8,r8)
	mov.l	r2,@(12,r8)
	mov.l	.L_pool_010C,r1
	mov.l	r1,@(16,r8)
	mov.l	r2,@(20,r8)
	mov.l	r10,@(24,r8)
	mov.l	r2,@(28,r8)
	mov.l	r0,@(32,r8)
	mov.l	r2,@(36,r8)
	mov.l	r2,@(40,r8)
	mov.l	r2,@(44,r8)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0104:
	.long	BrFixedSin
.L_pool_0108:
	.long	BrFixedCos
.L_pool_010C:
	.long	0x00010000
BrMatrix34RotateZ:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	extu.w	r9,r9
	mov.l	.L_pool_015C,r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r10
	mov.l	.L_pool_0160,r0
	jsr	@r0
	mov	r9,r4
	mov.l	r0,@r8
	mov.l	r10,@(4,r8)
	mov	#0,r1
	mov.l	r1,@(8,r8)
	neg	r10,r2
	mov.l	r2,@(12,r8)
	mov.l	r0,@(16,r8)
	mov.l	r1,@(20,r8)
	mov.l	r1,@(24,r8)
	mov.l	r1,@(28,r8)
	mov.l	.L_pool_0164,r2
	mov.l	r2,@(32,r8)
	mov.l	r1,@(36,r8)
	mov.l	r1,@(40,r8)
	mov.l	r1,@(44,r8)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_015C:
	.long	BrFixedSin
.L_pool_0160:
	.long	BrFixedCos
.L_pool_0164:
	.long	0x00010000
BrMatrix34Rotate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-60,r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r8
	mov	r6,r9
	extu.w	r8,r8
	mov.l	.L_pool_02B0,r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r11
	mov.l	.L_pool_02B4,r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r8
	mov.l	.L_pool_02B8,r2
	sub	r8,r2
	mov.l	r2,@r14
	mov.l	@r9,r12
	mov	r2,r1
	mov.l	@(52,r14),r13
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	r1,@r14
	mov	r1,r6
	mov.l	r1,@r14
	mov	r1,r3
	mov.l	r2,@r14
	mov.l	@(4,r9),r1
	mov	r2,r7
	mov.l	@(8,r9),r12
	mov.l	r11,@r14
	mov.l	@(56,r14),r13
	dmuls.l	r6,r12
	sts	macl,r6
	sts	mach,r13
	xtrct	r13,r6
	mov.l	@(4,r9),r12
	mov	r11,r0
	mov.l	@(4,r14),r13
	dmuls.l	r3,r12
	sts	macl,r3
	sts	mach,r13
	xtrct	r13,r3
	mov.l	@(8,r9),r12
	mov.l	r11,@r14
	mov.l	@(12,r14),r13
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(8,r14),r12
	mov	r11,r4
	mov.l	@r9,r13
	dmuls.l	r7,r1
	sts	macl,r7
	sts	mach,r12
	xtrct	r12,r7
	mov.l	@r9,r1
	mov.l	r11,@r14
	mov.l	@(16,r14),r12
	dmuls.l	r0,r13
	sts	macl,r0
	sts	mach,r12
	xtrct	r12,r0
	mov.l	@(4,r9),r13
	mov	r11,r5
	mov.l	@(20,r14),r12
	dmuls.l	r4,r13
	sts	macl,r4
	sts	mach,r12
	xtrct	r12,r4
	mov.l	@(8,r9),r13
	mov.l	r2,@r14
	mov.l	@(24,r14),r12
	dmuls.l	r5,r13
	sts	macl,r5
	sts	mach,r12
	xtrct	r12,r5
	mov.l	@(32,r14),r13
	dmuls.l	r1,r1
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov	r2,r12
	mov.l	@(28,r14),r13
	dmuls.l	r12,r1
	sts	macl,r12
	sts	mach,r13
	xtrct	r13,r12
	mov	r12,r1
	add	r8,r1
	mov.l	r1,@r10
	mov	r3,r1
	add	r5,r1
	mov.l	r1,@(4,r10)
	mov	r6,r1
	sub	r4,r1
	mov.l	r1,@(8,r10)
	sub	r5,r3
	mov.l	r3,@(12,r10)
	mov.l	@(4,r9),r1
	mov.l	r2,@r14
	mov.l	@(40,r14),r12
	dmuls.l	r1,r1
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov	r2,r13
	add	r4,r6
	mov.l	@(36,r14),r12
	dmuls.l	r13,r1
	sts	macl,r13
	sts	mach,r12
	xtrct	r12,r13
	mov	r13,r1
	add	r8,r1
	mov.l	r1,@(16,r10)
	mov	r7,r1
	add	r0,r1
	mov.l	r1,@(20,r10)
	mov.l	r6,@(24,r10)
	sub	r0,r7
	mov.l	r7,@(28,r10)
	mov.l	@(8,r9),r1
	mov.l	r2,@r14
	mov.l	@(48,r14),r13
	dmuls.l	r1,r1
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov	r2,r12
	mov.l	@(44,r14),r13
	dmuls.l	r12,r1
	sts	macl,r12
	sts	mach,r13
	xtrct	r13,r12
	mov	r12,r1
	add	r8,r1
	mov.l	r1,@(32,r10)
	mov	#0,r1
	mov.l	r1,@(44,r10)
	mov.l	r1,@(40,r10)
	mov.l	r1,@(36,r10)
	add	#60,r14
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
.L_pool_02B0:
	.long	BrFixedSin
.L_pool_02B4:
	.long	BrFixedCos
.L_pool_02B8:
	.long	0x00010000
BrMatrix34Translate:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_02E0,r2
	mov.l	r2,@r4
	mov	#0,r1
	mov.l	r1,@(4,r4)
	mov.l	r1,@(8,r4)
	mov.l	r1,@(12,r4)
	mov.l	r2,@(16,r4)
	mov.l	r1,@(20,r4)
	mov.l	r1,@(24,r4)
	mov.l	r1,@(28,r4)
	mov.l	r2,@(32,r4)
	mov.l	r5,@(36,r4)
	mov.l	r6,@(40,r4)
	mov.l	r7,@(44,r4)
	rts
	mov.l	@r15+,r14
.L_pool_02E0:
	.long	0x00010000
BrMatrix34Scale:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	r5,@r4
	mov	#0,r1
	mov.l	r1,@(4,r4)
	mov.l	r1,@(8,r4)
	mov.l	r1,@(12,r4)
	mov.l	r6,@(16,r4)
	mov.l	r1,@(20,r4)
	mov.l	r1,@(24,r4)
	mov.l	r1,@(28,r4)
	mov.l	r7,@(32,r4)
	mov.l	r1,@(36,r4)
	mov.l	r1,@(40,r4)
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
BrMatrix34ShearX:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_032C,r2
	mov.l	r2,@r4
	mov.l	r5,@(4,r4)
	mov.l	r6,@(8,r4)
	mov	#0,r1
	mov.l	r1,@(12,r4)
	mov.l	r2,@(16,r4)
	mov.l	r1,@(20,r4)
	mov.l	r1,@(24,r4)
	mov.l	r1,@(28,r4)
	mov.l	r2,@(32,r4)
	mov.l	r1,@(36,r4)
	mov.l	r1,@(40,r4)
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
.L_pool_032C:
	.long	0x00010000
BrMatrix34ShearY:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_0354,r2
	mov.l	r2,@r4
	mov	#0,r1
	mov.l	r1,@(4,r4)
	mov.l	r1,@(8,r4)
	mov.l	r5,@(12,r4)
	mov.l	r2,@(16,r4)
	mov.l	r6,@(20,r4)
	mov.l	r1,@(24,r4)
	mov.l	r1,@(28,r4)
	mov.l	r2,@(32,r4)
	mov.l	r1,@(36,r4)
	mov.l	r1,@(40,r4)
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
.L_pool_0354:
	.long	0x00010000
BrMatrix34ShearZ:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_037C,r2
	mov.l	r2,@r4
	mov	#0,r1
	mov.l	r1,@(4,r4)
	mov.l	r1,@(8,r4)
	mov.l	r1,@(12,r4)
	mov.l	r2,@(16,r4)
	mov.l	r1,@(20,r4)
	mov.l	r5,@(24,r4)
	mov.l	r6,@(28,r4)
	mov.l	r2,@(32,r4)
	mov.l	r1,@(36,r4)
	mov.l	r1,@(40,r4)
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
.L_pool_037C:
	.long	0x00010000
BrMatrix34Inverse:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	mov.w	.L_pool_04A4,r3
	add	r3,r15
	mov	r15,r14
	mov	#0,r3
	mov.l	@r5,r6
	mov	#0,r2
	mov.l	@(16,r5),r8
	dmuls.l	r6,r8
	sts	macl,r6
	sts	mach,r1
	xtrct	r1,r6
	mov	r6,r1
	mov.l	r1,@r14
	mov.l	@(32,r5),r9
	dmuls.l	r1,r9
	sts	macl,r1
	sts	mach,r7
	xtrct	r7,r1
	cmp/pz	r1
	bf	.L_txt_03BC
	mov	r1,r2
	bra	.L_txt_03C0
	mov.l	@(4,r5),r1
.L_txt_03BC:
	mov	r1,r3
	mov.l	@(4,r5),r1
.L_txt_03C0:
	mov.l	@(20,r5),r10
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r0
	xtrct	r0,r1
	mov.l	r1,@r14
	mov.w	.L_pool_04A6,r11
	mov.l	@(24,r5),r12
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	cmp/pz	r1
	bf	.L_txt_03E6
	add	r1,r2
	bra	.L_txt_03EA
	mov.l	@(8,r5),r1
.L_txt_03E6:
	add	r1,r3
	mov.l	@(8,r5),r1
.L_txt_03EA:
	mov.w	.L_pool_04A8,r12
	mov.l	@(12,r5),r13
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r1,r13
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(28,r5),r6
	mov.l	r1,@r14
	mov.w	.L_pool_04AA,r13
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r6
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	cmp/pz	r1
	bf	.L_txt_0416
	add	r1,r2
	bra	.L_txt_041A
	mov.l	@(8,r5),r1
.L_txt_0416:
	add	r1,r3
	mov.l	@(8,r5),r1
.L_txt_041A:
	mov.w	.L_pool_04AC,r6
	mov.l	@(16,r5),r8
	add	r14,r6
	mov.l	@r6,r6
	dmuls.l	r1,r8
	sts	macl,r1
	sts	mach,r6
	xtrct	r6,r1
	mov.l	@(24,r5),r9
	mov.l	r1,@r14
	mov.w	.L_pool_04AE,r8
	add	r14,r8
	mov.l	@r8,r8
	dmuls.l	r1,r9
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	neg	r1,r1
	cmp/pz	r1
	bf	.L_txt_0448
	add	r1,r2
	bra	.L_txt_044C
	mov.l	@(4,r5),r1
.L_txt_0448:
	add	r1,r3
	mov.l	@(4,r5),r1
.L_txt_044C:
	mov.w	.L_pool_04B0,r9
	mov.l	@(12,r5),r10
	add	r14,r9
	mov.l	@r9,r9
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r9
	xtrct	r9,r1
	mov.l	@(32,r5),r11
	mov.l	r1,@r14
	mov.w	.L_pool_04B2,r10
	add	r14,r10
	mov.l	@r10,r10
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r10
	xtrct	r10,r1
	neg	r1,r1
	cmp/pz	r1
	bf	.L_txt_047A
	add	r1,r2
	bra	.L_txt_047E
	mov.l	@r5,r1
.L_txt_047A:
	add	r1,r3
	mov.l	@r5,r1
.L_txt_047E:
	mov.l	@(20,r5),r11
	mov.l	@(8,r14),r12
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(28,r5),r13
	mov.l	r1,@r14
	mov.l	@(4,r14),r6
	dmuls.l	r1,r13
	sts	macl,r1
	sts	mach,r6
	xtrct	r6,r1
	neg	r1,r1
	cmp/pz	r1
	bf	.L_txt_04B4
	add	r1,r2
	bra	.L_txt_04B8
	mov	r2,r7
.L_pool_04A4:
	.short	0xFF2C
.L_pool_04A6:
	.short	0x00B8
.L_pool_04A8:
	.short	0x00C0
.L_pool_04AA:
	.short	0x00BC
.L_pool_04AC:
	.short	0x00C8
.L_pool_04AE:
	.short	0x00C4
.L_pool_04B0:
	.short	0x00D0
.L_pool_04B2:
	.short	0x00CC
.L_txt_04B4:
	add	r1,r3
	mov	r2,r7
.L_txt_04B8:
	add	r3,r7
	cmp/pz	r7
	bt.s	.L_txt_04C2
	mov	r7,r0
	neg	r7,r0
.L_txt_04C2:
	mov	#2,r1
	cmp/gt	r1,r0
	bt	.L_txt_04CC
	bra	.L_txt_07DE
	nop
.L_txt_04CC:
	mov.l	r7,@r14
	mov	r2,r1
	sub	r3,r1
	mov.l	@(12,r14),r9
	mov	r7,r8
	mov.l	@(16,r14),r10
	mov	#-1,r10
	shll8	r10
	mov.l	r1,@r10
	swap.w	r8,r9
	exts.w	r9,r9
	mov.l	r9,@(16,r10)
	shll16	r8
	mov.l	r8,@(20,r10)
	mov.l	@(20,r10),r8
	mov	r8,r1
	cmp/pz	r1
	bt	.L_txt_04F2
	neg	r1,r1
.L_txt_04F2:
	cmp/pz	r1
	bt.s	.L_txt_04FC
	mov	#0,r0
	bra	.L_txt_07E0
	nop
.L_txt_04FC:
	mov.l	.L_pool_0814,r2
	mov.l	@(20,r14),r11
	mov.l	@(24,r14),r12
	mov.l	@(20,r5),r1
	mov.l	@(16,r5),r13
	mov.l	@(32,r5),r6
	mov.l	@(28,r5),r8
	mov.l	@(32,r14),r9
	mov.l	@(36,r14),r10
	mov	#-1,r12
	shll8	r12
	mov.l	r7,@r12
	swap.w	r2,r11
	exts.w	r11,r11
	mov.l	r11,@(16,r12)
	shll16	r2
	mov.l	r2,@(20,r12)
	mov.l	@(20,r12),r2
	mov.l	@(40,r14),r11
	mov.l	@(28,r14),r12
	neg	r1,r1
	dmuls.l	r13,r6
	sts	macl,r10
	sts	mach,r11
	dmuls.l	r1,r8
	clrt
	sts	macl,r13
	sts	mach,r9
	addc	r10,r13
	addc	r11,r9
	xtrct	r9,r13
	mov	r13,r1
	mov.l	r1,@r14
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	r1,@r4
	mov.l	@(20,r5),r1
	mov.l	@(12,r5),r13
	mov.l	@(32,r5),r6
	mov.l	@(24,r5),r8
	mov.l	@(48,r14),r9
	mov.l	@(52,r14),r10
	mov.l	@(56,r14),r11
	mov.l	@(44,r14),r12
	neg	r1,r1
	dmuls.l	r13,r6
	sts	macl,r10
	sts	mach,r11
	dmuls.l	r1,r8
	clrt
	sts	macl,r13
	sts	mach,r9
	addc	r10,r13
	addc	r11,r9
	xtrct	r9,r13
	mov	r13,r1
	mov.l	r1,@r14
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	neg	r1,r1
	mov.l	r1,@(12,r4)
	mov.l	@(16,r5),r1
	mov.l	@(12,r5),r6
	mov	#64,r13
	mov.l	@(28,r5),r8
	add	r14,r13
	mov.l	@r13,r10
	mov.l	@(24,r5),r9
	mov	#68,r13
	add	r14,r13
	mov.l	@r13,r11
	neg	r1,r1
	mov	#72,r13
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r6,r8
	sts	macl,r11
	sts	mach,r13
	dmuls.l	r1,r9
	clrt
	sts	macl,r6
	sts	mach,r10
	addc	r11,r6
	addc	r13,r10
	xtrct	r10,r6
	mov	r6,r1
	mov.l	r1,@r14
	mov.l	@(60,r14),r6
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r6
	xtrct	r6,r1
	mov.l	r1,@(24,r4)
	mov.l	@(8,r5),r1
	mov.l	@(4,r5),r9
	mov	#80,r8
	mov.l	@(32,r5),r10
	add	r14,r8
	mov.l	@r8,r12
	mov.l	@(28,r5),r11
	mov	#84,r8
	add	r14,r8
	mov.l	@r8,r13
	neg	r1,r1
	mov	#88,r8
	add	r14,r8
	mov.l	@r8,r8
	dmuls.l	r9,r10
	sts	macl,r13
	sts	mach,r8
	dmuls.l	r1,r11
	clrt
	sts	macl,r9
	sts	mach,r12
	addc	r13,r9
	addc	r8,r12
	xtrct	r12,r9
	mov	r9,r1
	mov	#76,r9
	add	r14,r9
	mov.l	r1,@r14
	mov.l	@r9,r9
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r9
	xtrct	r9,r1
	neg	r1,r1
	mov.l	r1,@(4,r4)
	mov.l	@(8,r5),r1
	mov.l	@r5,r11
	mov	#96,r10
	mov.l	@(32,r5),r12
	add	r14,r10
	mov.l	@r10,r6
	mov.l	@(24,r5),r13
	mov	#100,r10
	add	r14,r10
	mov.l	@r10,r8
	neg	r1,r1
	mov	#104,r10
	add	r14,r10
	mov.l	@r10,r10
	dmuls.l	r11,r12
	sts	macl,r8
	sts	mach,r10
	dmuls.l	r1,r13
	clrt
	sts	macl,r11
	sts	mach,r6
	addc	r8,r11
	addc	r10,r6
	xtrct	r6,r11
	mov	r11,r1
	mov	#92,r11
	add	r14,r11
	mov.l	r1,@r14
	mov.l	@r11,r11
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	r1,@(16,r4)
	mov.l	@(4,r5),r1
	mov.l	@r5,r13
	mov	#112,r12
	mov.l	@(28,r5),r6
	add	r14,r12
	mov.l	@r12,r9
	mov.l	@(24,r5),r8
	mov	#116,r12
	add	r14,r12
	mov.l	@r12,r10
	neg	r1,r1
	mov	#120,r12
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r13,r6
	sts	macl,r10
	sts	mach,r12
	dmuls.l	r1,r8
	clrt
	sts	macl,r13
	sts	mach,r9
	addc	r10,r13
	addc	r12,r9
	xtrct	r9,r13
	mov	r13,r1
	mov	#108,r13
	add	r14,r13
	mov.l	r1,@r14
	mov.l	@r13,r13
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	neg	r1,r1
	mov.l	r1,@(28,r4)
	mov.l	@(8,r5),r1
	mov.l	@(4,r5),r8
	mov.w	.L_pool_07F6,r6
	mov.l	@(20,r5),r9
	add	r14,r6
	mov.l	@r6,r11
	mov.l	@(16,r5),r10
	mov.w	.L_pool_07F8,r6
	add	r14,r6
	mov.l	@r6,r12
	neg	r1,r1
	mov.w	.L_pool_07FA,r6
	add	r14,r6
	mov.l	@r6,r6
	dmuls.l	r8,r9
	sts	macl,r12
	sts	mach,r6
	dmuls.l	r1,r10
	clrt
	sts	macl,r8
	sts	mach,r11
	addc	r12,r8
	addc	r6,r11
	xtrct	r11,r8
	mov	r8,r1
	mov	#124,r8
	add	r14,r8
	mov.l	r1,@r14
	mov.l	@r8,r8
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	mov.l	r1,@(8,r4)
	mov.l	@(8,r5),r1
	mov.l	@r5,r10
	mov.w	.L_pool_07FC,r9
	mov.l	@(20,r5),r11
	add	r14,r9
	mov.l	@r9,r13
	mov.l	@(12,r5),r12
	mov.w	.L_pool_07FE,r9
	add	r14,r9
	mov.l	@r9,r6
	neg	r1,r1
	mov.w	.L_pool_0800,r9
	add	r14,r9
	mov.l	@r9,r9
	dmuls.l	r10,r11
	sts	macl,r6
	sts	mach,r9
	dmuls.l	r1,r12
	clrt
	sts	macl,r10
	sts	mach,r13
	addc	r6,r10
	addc	r9,r13
	xtrct	r13,r10
	mov	r10,r1
	mov.w	.L_pool_0802,r10
	add	r14,r10
	mov.l	r1,@r14
	mov.l	@r10,r10
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r10
	xtrct	r10,r1
	neg	r1,r1
	mov.l	r1,@(20,r4)
	mov.l	@(4,r5),r1
	mov.l	@r5,r12
	mov.w	.L_pool_0804,r11
	mov.l	@(16,r5),r13
	add	r14,r11
	mov.l	@r11,r8
	mov.l	@(12,r5),r6
	mov.w	.L_pool_0806,r11
	add	r14,r11
	mov.l	@r11,r9
	neg	r1,r1
	mov.w	.L_pool_0808,r11
	add	r14,r11
	mov.l	@r11,r11
	dmuls.l	r12,r13
	sts	macl,r9
	sts	mach,r11
	dmuls.l	r1,r6
	clrt
	sts	macl,r12
	sts	mach,r8
	addc	r9,r12
	addc	r11,r8
	xtrct	r8,r12
	mov	r12,r1
	mov.w	.L_pool_080A,r12
	add	r14,r12
	mov.l	r1,@r14
	mov.l	@r12,r12
	mov.l	@r4,r6
	mov.l	@(12,r4),r9
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(24,r4),r11
	mov.l	r1,@(32,r4)
	mov.l	@(36,r5),r1
	mov.l	@(40,r5),r8
	mov.w	.L_pool_080C,r13
	mov.l	@(44,r5),r10
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r6
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	neg	r1,r1
	mov.l	@(28,r4),r12
	mov.l	r1,@(36,r4)
	mov.l	@(36,r5),r1
	mov.l	@(4,r4),r8
	mov.l	@(40,r5),r9
	mov.l	@(16,r4),r10
	mov.w	.L_pool_080E,r6
	mov.l	@(44,r5),r11
	add	r14,r6
	mov.l	@r6,r6
	dmuls.l	r1,r8
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r6
	xtrct	r6,r1
	neg	r1,r1
	mov.l	@(32,r4),r13
	mov.l	r1,@(40,r4)
	mov.l	@(36,r5),r1
	mov.l	@(8,r4),r9
	mov.l	@(40,r5),r10
	mov	r7,r0
	mov.l	@(20,r4),r11
	mov.w	.L_pool_0810,r8
	mov.l	@(44,r5),r12
	add	r14,r8
	mov.l	@r8,r8
	dmuls.l	r1,r9
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	neg	r1,r1
	bra	.L_txt_07E0
	mov.l	r1,@(44,r4)
.L_txt_07DE:
	mov	#0,r0
.L_txt_07E0:
	mov.w	.L_pool_0812,r3
	add	r3,r14
	mov	r14,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_07F6:
	.short	0x0080
.L_pool_07F8:
	.short	0x0084
.L_pool_07FA:
	.short	0x0088
.L_pool_07FC:
	.short	0x0090
.L_pool_07FE:
	.short	0x0094
.L_pool_0800:
	.short	0x0098
.L_pool_0802:
	.short	0x008C
.L_pool_0804:
	.short	0x00A0
.L_pool_0806:
	.short	0x00A4
.L_pool_0808:
	.short	0x00A8
.L_pool_080A:
	.short	0x009C
.L_pool_080C:
	.short	0x00AC
.L_pool_080E:
	.short	0x00B0
.L_pool_0810:
	.short	0x00B4
.L_pool_0812:
	.short	0x00D4
.L_pool_0814:
	.long	0x00010000
BrMatrix34LPInverse:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	mov.l	@r5,r1
	mov.l	r1,@r4
	mov.l	@(12,r5),r1
	mov.l	r1,@(4,r4)
	mov.l	@(24,r5),r1
	mov.l	r1,@(8,r4)
	mov.l	@(4,r5),r1
	mov.l	r1,@(12,r4)
	mov.l	@(16,r5),r1
	mov.l	r1,@(16,r4)
	mov.l	@(28,r5),r1
	mov.l	r1,@(20,r4)
	mov.l	@(8,r5),r1
	mov.l	@r4,r0
	mov.l	r1,@(24,r4)
	mov.l	@(20,r5),r1
	mov.l	@(12,r4),r8
	mov.l	r1,@(28,r4)
	mov.l	@(32,r5),r1
	mov.l	@(24,r4),r10
	mov.l	r1,@(32,r4)
	mov.l	@(36,r5),r1
	mov.l	@(40,r5),r6
	mov.l	@(44,r5),r9
	dmuls.l	r1,r0
	mov.l	r6,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r2
	xtrct	r2,r1
	mov.l	@(4,r4),r0
	mov.l	@(16,r4),r8
	neg	r1,r1
	mov.l	@(28,r4),r10
	mov.l	r1,@(36,r4)
	mov.l	@(36,r5),r1
	mov.l	@(40,r5),r6
	mov.l	@(44,r5),r9
	dmuls.l	r1,r0
	mov.l	r6,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r3
	xtrct	r3,r1
	neg	r1,r1
	mov.l	r1,@(40,r4)
	mov.l	@(36,r5),r1
	mov.l	@(8,r4),r0
	mov.l	@(40,r5),r6
	mov.l	@(20,r4),r8
	mov	r15,r14
	mov.l	@(44,r5),r9
	mov.l	@(32,r4),r10
	dmuls.l	r1,r0
	mov.l	r6,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r7
	xtrct	r7,r1
	neg	r1,r1
	mov.l	r1,@(44,r4)
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
BrMatrix34LPNormalise:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-84,r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r10
	mov	r10,r9
	mov.l	@(32,r10),r6
	mov.l	@(28,r10),r5
	add	#24,r9
	mov.l	.L_pool_0A90,r0
	jsr	@r0
	mov.l	@r9,r4
	mov	#2,r1
	cmp/gt	r1,r0
	bf	.L_txt_0936
	mov.l	r0,@r14
	mov	r0,r2
	mov	#72,r11
	add	r14,r11
	mov.l	@r11,r11
	mov	#-1,r11
	shll8	r11
	mov.l	r2,@r11
	mov	#1,r2
	mov.l	r2,@(16,r11)
	xor	r2,r2
	mov.l	r2,@(20,r11)
	mov.l	@(20,r11),r2
	mov	#76,r12
	mov.l	@r9,r1
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov	#80,r13
	mov.l	r1,@(24,r8)
	mov.l	@(4,r9),r1
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(4,r14),r11
	mov.l	r1,@(28,r8)
	mov.l	@(8,r9),r1
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	bra	.L_txt_0940
	mov.l	r1,@(32,r8)
.L_txt_0936:
	mov.l	.L_pool_0A94,r1
	mov.l	r1,@(24,r8)
	mov	#0,r1
	mov.l	r1,@(28,r8)
	mov.l	r1,@(32,r8)
.L_txt_0940:
	mov	r10,r7
	add	#12,r7
	mov	r8,r3
	mov.l	@(4,r7),r1
	add	#24,r3
	mov.l	@(8,r3),r12
	mov.l	@(8,r14),r13
	mov.l	@(8,r7),r2
	mov.l	@(4,r3),r11
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(12,r14),r12
	dmuls.l	r2,r11
	sts	macl,r2
	sts	mach,r12
	xtrct	r12,r2
	sub	r2,r1
	mov.l	r1,@r8
	mov.l	@(8,r7),r1
	mov.l	@r3,r13
	mov.l	@(16,r14),r11
	mov.l	@r7,r2
	mov.l	@(8,r3),r12
	dmuls.l	r1,r13
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	@(20,r14),r13
	dmuls.l	r2,r12
	sts	macl,r2
	sts	mach,r13
	xtrct	r13,r2
	sub	r2,r1
	mov.l	r1,@(4,r8)
	mov.l	@r7,r6
	mov.l	@(4,r3),r11
	mov.l	@(24,r14),r12
	mov.l	@(4,r7),r1
	mov.l	@(28,r14),r13
	dmuls.l	r6,r11
	sts	macl,r6
	sts	mach,r12
	xtrct	r12,r6
	mov.l	@r3,r3
	dmuls.l	r1,r3
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	sub	r1,r6
	mov.l	r6,@(8,r8)
	mov.l	@(4,r8),r5
	mov.l	.L_pool_0A90,r0
	jsr	@r0
	mov.l	@r8,r4
	mov	#2,r1
	cmp/gt	r1,r0
	bf	.L_txt_09F8
	mov.l	r0,@r14
	mov.l	@(32,r14),r11
	mov	r0,r2
	mov.l	@r8,r1
	mov	#-1,r11
	shll8	r11
	mov.l	r2,@r11
	mov	#1,r2
	mov.l	r2,@(16,r11)
	xor	r2,r2
	mov.l	r2,@(20,r11)
	mov.l	@(20,r11),r2
	mov.l	@(36,r14),r12
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r12
	xtrct	r12,r1
	mov.l	@(40,r14),r13
	mov.l	r1,@r8
	mov.l	@(4,r8),r1
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(44,r14),r11
	mov.l	r1,@(4,r8)
	mov.l	@(8,r8),r1
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	bra	.L_txt_0A02
	mov.l	r1,@(8,r8)
.L_txt_09F8:
	mov.l	.L_pool_0A94,r1
	mov.l	r1,@r8
	mov	#0,r1
	mov.l	r1,@(4,r8)
	mov.l	r1,@(8,r8)
.L_txt_0A02:
	mov	r8,r3
	add	#24,r3
	mov.l	@(4,r3),r1
	mov.l	@(8,r8),r12
	mov.l	@(48,r14),r13
	mov.l	@(8,r3),r2
	mov.l	@(4,r8),r11
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(52,r14),r12
	dmuls.l	r2,r11
	sts	macl,r2
	sts	mach,r12
	xtrct	r12,r2
	sub	r2,r1
	mov.l	r1,@(12,r8)
	mov.l	@(8,r3),r1
	mov.l	@r8,r13
	mov.l	@(56,r14),r11
	mov.l	@r3,r2
	mov.l	@(8,r8),r12
	dmuls.l	r1,r13
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	@(60,r14),r13
	dmuls.l	r2,r12
	sts	macl,r2
	sts	mach,r13
	xtrct	r13,r2
	sub	r2,r1
	mov.l	r1,@(16,r8)
	mov	#64,r11
	mov.l	@r3,r1
	add	r14,r11
	mov.l	@r11,r11
	mov.l	@(4,r3),r2
	mov.l	@(4,r8),r12
	dmuls.l	r1,r12
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	@r8,r13
	mov	#68,r12
	add	r14,r12
	mov.l	@r12,r12
	dmuls.l	r2,r13
	sts	macl,r2
	sts	mach,r12
	xtrct	r12,r2
	sub	r2,r1
	mov.l	r1,@(20,r8)
	mov.l	@(36,r10),r1
	mov.l	r1,@(36,r8)
	mov.l	@(40,r10),r1
	add	#84,r14
	mov.l	r1,@(40,r8)
	mov.l	@(44,r10),r1
	mov	r14,r15
	mov.l	r1,@(44,r8)
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0A90:
	.long	BrFixedLength3
.L_pool_0A94:
	.long	0x00010000
BrMatrix34RollingBall:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-72,r15
	mov	r15,r14
	mov	r4,r11
	mov	#68,r3
	add	r14,r3
	mov.l	r7,@r3
	mov	r6,r9
	shll16	r9
	mov	r5,r10
	shll16	r10
	mov	r9,r5
	mov.l	.L_pool_0C0C,r8
	jsr	@r8
	mov	r10,r4
	mov	r0,r12
	tst	r12,r12
	bf.s	.L_txt_0AD6
	mov.l	@(4,r14),r13
	mov.l	.L_pool_0C10,r1
	jsr	@r1
	mov	r11,r4
	bra	.L_txt_0BF8
	add	#72,r14
.L_txt_0AD6:
	mov.l	r9,@r14
	mov.l	@(8,r14),r3
	mov	#-1,r3
	shll8	r3
	mov.l	r12,@r3
	swap.w	r9,r13
	exts.w	r13,r13
	mov.l	r13,@(16,r3)
	shll16	r9
	mov.l	r9,@(20,r3)
	mov.l	@(20,r3),r9
	neg	r9,r9
	mov.l	@(12,r14),r8
	mov.l	r10,@r14
	mov.l	@(16,r14),r13
	mov	#-1,r13
	shll8	r13
	mov.l	r12,@r13
	swap.w	r10,r8
	exts.w	r8,r8
	mov.l	r8,@(16,r13)
	shll16	r10
	mov.l	r10,@(20,r13)
	mov.l	@(20,r13),r10
	mov	#68,r3
	add	r14,r3
	mov.l	@r3,r8
	mov	r12,r5
	shll16	r8
	mov.l	r8,@r3
	mov	#68,r13
	add	r14,r13
	mov.l	.L_pool_0C0C,r3
	jsr	@r3
	mov.l	@r13,r4
	mov	#68,r8
	add	r14,r8
	mov.l	@r8,r8
	mov	r12,r7
	mov.l	@(20,r14),r3
	mov.l	r8,@r14
	mov.l	@r14,r13
	mov	r9,r1
	mov.l	@(24,r14),r8
	mov	#-1,r8
	shll8	r8
	mov.l	r0,@r8
	swap.w	r13,r3
	exts.w	r3,r3
	mov.l	r3,@(16,r8)
	shll16	r13
	mov.l	r13,@(20,r8)
	mov.l	@(20,r8),r13
	mov.l	r13,@(32,r11)
	mov.l	@(28,r14),r13
	mov.l	.L_pool_0C14,r2
	mov.l	@(32,r14),r3
	mov	#-1,r3
	shll8	r3
	mov.l	r0,@r3
	swap.w	r7,r13
	exts.w	r13,r13
	mov.l	r13,@(16,r3)
	shll16	r7
	mov.l	r7,@(20,r3)
	mov.l	@(20,r3),r7
	mov.l	r12,@r14
	mov.l	r9,@r14
	mov.l	@(40,r14),r8
	dmuls.l	r1,r9
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	mov.l	r1,@r14
	mov.l	@(32,r11),r13
	mov.l	r9,@r14
	mov.l	@(36,r14),r3
	sub	r13,r2
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r3
	xtrct	r3,r1
	add	r13,r1
	mov.l	r1,@r11
	mov	r9,r1
	mov.l	@(48,r14),r8
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	mov.l	r1,@r14
	mov.l	@(44,r14),r13
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	r1,@(12,r11)
	mov	r10,r1
	mov.l	@(52,r14),r3
	dmuls.l	r1,r7
	sts	macl,r1
	sts	mach,r3
	xtrct	r3,r1
	mov.l	r1,@(24,r11)
	mov.l	@(12,r11),r1
	mov.l	r10,@r14
	mov.l	r1,@(4,r11)
	mov.l	r10,@r14
	mov	r10,r1
	mov.l	@(60,r14),r8
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	mov.l	r1,@r14
	mov.l	@(56,r14),r13
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r13
	xtrct	r13,r1
	mov.l	@(32,r11),r3
	mov.l	r9,@r14
	add	r3,r1
	mov.l	r1,@(16,r11)
	mov	r9,r1
	mov	#64,r8
	add	r14,r8
	mov.l	@r8,r8
	dmuls.l	r1,r7
	sts	macl,r1
	sts	mach,r8
	xtrct	r8,r1
	neg	r1,r1
	mov.l	r1,@(28,r11)
	mov.l	@(24,r11),r1
	neg	r1,r1
	mov.l	r1,@(8,r11)
	mov.l	@(28,r11),r1
	neg	r1,r1
	mov.l	r1,@(20,r11)
	mov	#0,r1
	mov.l	r1,@(36,r11)
	mov.l	r1,@(40,r11)
	mov.l	r1,@(44,r11)
	add	#72,r14
.L_txt_0BF8:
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
.L_pool_0C0C:
	.long	BrFixedLength2
.L_pool_0C10:
	.long	BrMatrix34Identity
.L_pool_0C14:
	.long	0x00010000
BrMatrix34Copy4:
	mov.l	r14,@-r15
	mov.l	@r5,r1
	mov.l	r1,@r4
	mov.l	@(4,r5),r1
	mov.l	r1,@(4,r4)
	mov.l	@(8,r5),r1
	mov.l	r1,@(8,r4)
	mov.l	@(16,r5),r1
	mov.l	r1,@(12,r4)
	mov.l	@(20,r5),r1
	mov.l	r1,@(16,r4)
	mov.l	@(24,r5),r1
	mov.l	r1,@(20,r4)
	mov.l	@(32,r5),r1
	mov.l	r1,@(24,r4)
	mov.l	@(36,r5),r1
	mov.l	r1,@(28,r4)
	mov.l	@(40,r5),r1
	mov.l	r1,@(32,r4)
	mov.l	@(48,r5),r1
	mov.l	r1,@(36,r4)
	mov.l	@(52,r5),r1
	mov	r15,r14
	mov.l	r1,@(40,r4)
	mov.l	@(56,r5),r1
	mov.l	r1,@(44,r4)
	rts
	mov.l	@r15+,r14
BrMatrix34TApplyFV:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	mov.w	@r5,r8
	mov	r5,r3
	mov.l	@r6,r9
	add	#2,r3
	mov.w	@r3,r10
	mov	r5,r2
	mov.l	@(4,r6),r11
	add	#4,r2
	mov.w	@r2,r12
	mov.l	@(8,r6),r13
	exts.w	r8,r1
	dmuls.l	r9,r1
	exts.w	r10,r1
	mov.l	r1,@-r15
	mov.l	r11,@-r15
	exts.w	r12,r1
	mov.l	r1,@-r15
	mov.l	r13,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r8
	sts	mach,r1
	xtrct	r1,r8
	add	r8,r8
	mov	r8,r1
	mov.l	r1,@r4
	mov.w	@r5,r1
	mov.l	@(12,r6),r8
	mov.w	@r3,r9
	mov.l	@(16,r6),r10
	mov.w	@r2,r11
	mov.l	@(20,r6),r12
	exts.w	r1,r7
	dmuls.l	r8,r7
	exts.w	r9,r7
	mov.l	r7,@-r15
	mov.l	r10,@-r15
	exts.w	r11,r7
	mov.l	r7,@-r15
	mov.l	r12,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r7
	xtrct	r7,r1
	add	r1,r1
	mov.l	r1,@(4,r4)
	mov.w	@r5,r1
	mov.l	@(24,r6),r13
	mov.w	@r3,r3
	mov.l	@(28,r6),r8
	mov	r15,r14
	mov.w	@r2,r2
	mov.l	@(32,r6),r9
	exts.w	r1,r0
	dmuls.l	r13,r0
	exts.w	r3,r0
	mov.l	r0,@-r15
	mov.l	r8,@-r15
	exts.w	r2,r0
	mov.l	r0,@-r15
	mov.l	r9,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r0
	xtrct	r0,r1
	add	r1,r1
	mov.l	r1,@(8,r4)
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
BrMatrix34Pre:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov.l	.L_pool_0D24,r8
	mov.l	.L_pool_0D28,r1
	mov	r9,r6
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0D2C,r1
	mov	r8,r5
	jsr	@r1
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0D24:
	.long	mattmp2
.L_pool_0D28:
	.long	BrMatrix34Mul
.L_pool_0D2C:
	.long	BrMatrix34Copy
BrMatrix34Post:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r6
	mov.l	.L_pool_0D5C,r8
	mov.l	.L_pool_0D60,r1
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0D64,r1
	mov	r8,r5
	jsr	@r1
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0D5C:
	.long	mattmp2
.L_pool_0D60:
	.long	BrMatrix34Mul
.L_pool_0D64:
	.long	BrMatrix34Copy
BrMatrix34PreRotateX:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0DA4,r9
	mov.l	.L_pool_0DA8,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0DAC,r8
	mov.l	.L_pool_0DB0,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0DB4,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0DA4:
	.long	mattmp1
.L_pool_0DA8:
	.long	BrMatrix34RotateX
.L_pool_0DAC:
	.long	mattmp2
.L_pool_0DB0:
	.long	BrMatrix34Mul
.L_pool_0DB4:
	.long	BrMatrix34Copy
BrMatrix34PostRotateX:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0DF4,r8
	mov.l	.L_pool_0DF8,r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0DFC,r9
	mov.l	.L_pool_0E00,r1
	mov	r8,r6
	mov	r10,r5
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0E04,r1
	mov	r9,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0DF4:
	.long	mattmp1
.L_pool_0DF8:
	.long	BrMatrix34RotateX
.L_pool_0DFC:
	.long	mattmp2
.L_pool_0E00:
	.long	BrMatrix34Mul
.L_pool_0E04:
	.long	BrMatrix34Copy
BrMatrix34PreRotateY:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0E44,r9
	mov.l	.L_pool_0E48,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0E4C,r8
	mov.l	.L_pool_0E50,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0E54,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0E44:
	.long	mattmp1
.L_pool_0E48:
	.long	BrMatrix34RotateY
.L_pool_0E4C:
	.long	mattmp2
.L_pool_0E50:
	.long	BrMatrix34Mul
.L_pool_0E54:
	.long	BrMatrix34Copy
BrMatrix34PostRotateY:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0E94,r8
	mov.l	.L_pool_0E98,r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0E9C,r9
	mov.l	.L_pool_0EA0,r1
	mov	r8,r6
	mov	r10,r5
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0EA4,r1
	mov	r9,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0E94:
	.long	mattmp1
.L_pool_0E98:
	.long	BrMatrix34RotateY
.L_pool_0E9C:
	.long	mattmp2
.L_pool_0EA0:
	.long	BrMatrix34Mul
.L_pool_0EA4:
	.long	BrMatrix34Copy
BrMatrix34PreRotateZ:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0EE4,r9
	mov.l	.L_pool_0EE8,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0EEC,r8
	mov.l	.L_pool_0EF0,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0EF4,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0EE4:
	.long	mattmp1
.L_pool_0EE8:
	.long	BrMatrix34RotateZ
.L_pool_0EEC:
	.long	mattmp2
.L_pool_0EF0:
	.long	BrMatrix34Mul
.L_pool_0EF4:
	.long	BrMatrix34Copy
BrMatrix34PostRotateZ:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0F34,r8
	mov.l	.L_pool_0F38,r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0F3C,r9
	mov.l	.L_pool_0F40,r1
	mov	r8,r6
	mov	r10,r5
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0F44,r1
	mov	r9,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0F34:
	.long	mattmp1
.L_pool_0F38:
	.long	BrMatrix34RotateZ
.L_pool_0F3C:
	.long	mattmp2
.L_pool_0F40:
	.long	BrMatrix34Mul
.L_pool_0F44:
	.long	BrMatrix34Copy
BrMatrix34PreRotate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0F84,r9
	mov.l	.L_pool_0F88,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0F8C,r8
	mov.l	.L_pool_0F90,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0F94,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0F84:
	.long	mattmp1
.L_pool_0F88:
	.long	BrMatrix34Rotate
.L_pool_0F8C:
	.long	mattmp2
.L_pool_0F90:
	.long	BrMatrix34Mul
.L_pool_0F94:
	.long	BrMatrix34Copy
BrMatrix34PostRotate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	extu.w	r5,r5
	mov.l	.L_pool_0FD4,r9
	mov.l	.L_pool_0FD8,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_0FDC,r8
	mov.l	.L_pool_0FE0,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0FE4,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0FD4:
	.long	mattmp1
.L_pool_0FD8:
	.long	BrMatrix34Rotate
.L_pool_0FDC:
	.long	mattmp2
.L_pool_0FE0:
	.long	BrMatrix34Mul
.L_pool_0FE4:
	.long	BrMatrix34Copy
BrMatrix34PreTranslate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_1020,r9
	mov.l	.L_pool_1024,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_1028,r8
	mov.l	.L_pool_102C,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_1030,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_1020:
	.long	mattmp1
.L_pool_1024:
	.long	BrMatrix34Translate
.L_pool_1028:
	.long	mattmp2
.L_pool_102C:
	.long	BrMatrix34Mul
.L_pool_1030:
	.long	BrMatrix34Copy
BrMatrix34PostTranslate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_106C,r9
	mov.l	.L_pool_1070,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_1074,r8
	mov.l	.L_pool_1078,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_107C,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_106C:
	.long	mattmp1
.L_pool_1070:
	.long	BrMatrix34Translate
.L_pool_1074:
	.long	mattmp2
.L_pool_1078:
	.long	BrMatrix34Mul
.L_pool_107C:
	.long	BrMatrix34Copy
BrMatrix34PreScale:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_10B8,r9
	mov.l	.L_pool_10BC,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_10C0,r8
	mov.l	.L_pool_10C4,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_10C8,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_10B8:
	.long	mattmp1
.L_pool_10BC:
	.long	BrMatrix34Scale
.L_pool_10C0:
	.long	mattmp2
.L_pool_10C4:
	.long	BrMatrix34Mul
.L_pool_10C8:
	.long	BrMatrix34Copy
BrMatrix34PostScale:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_1104,r9
	mov.l	.L_pool_1108,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_110C,r8
	mov.l	.L_pool_1110,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_1114,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_1104:
	.long	mattmp1
.L_pool_1108:
	.long	BrMatrix34Scale
.L_pool_110C:
	.long	mattmp2
.L_pool_1110:
	.long	BrMatrix34Mul
.L_pool_1114:
	.long	BrMatrix34Copy
BrMatrix34PreShearX:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_1150,r9
	mov.l	.L_pool_1154,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_1158,r8
	mov.l	.L_pool_115C,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_1160,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_1150:
	.long	mattmp1
.L_pool_1154:
	.long	BrMatrix34ShearX
.L_pool_1158:
	.long	mattmp2
.L_pool_115C:
	.long	BrMatrix34Mul
.L_pool_1160:
	.long	BrMatrix34Copy
BrMatrix34PostShearX:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_119C,r9
	mov.l	.L_pool_11A0,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_11A4,r8
	mov.l	.L_pool_11A8,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_11AC,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_119C:
	.long	mattmp1
.L_pool_11A0:
	.long	BrMatrix34ShearX
.L_pool_11A4:
	.long	mattmp2
.L_pool_11A8:
	.long	BrMatrix34Mul
.L_pool_11AC:
	.long	BrMatrix34Copy
BrMatrix34PreShearY:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_11E8,r9
	mov.l	.L_pool_11EC,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_11F0,r8
	mov.l	.L_pool_11F4,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_11F8,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_11E8:
	.long	mattmp1
.L_pool_11EC:
	.long	BrMatrix34ShearY
.L_pool_11F0:
	.long	mattmp2
.L_pool_11F4:
	.long	BrMatrix34Mul
.L_pool_11F8:
	.long	BrMatrix34Copy
BrMatrix34PostShearY:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_1234,r9
	mov.l	.L_pool_1238,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_123C,r8
	mov.l	.L_pool_1240,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_1244,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_1234:
	.long	mattmp1
.L_pool_1238:
	.long	BrMatrix34ShearY
.L_pool_123C:
	.long	mattmp2
.L_pool_1240:
	.long	BrMatrix34Mul
.L_pool_1244:
	.long	BrMatrix34Copy
BrMatrix34PreShearZ:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_1280,r9
	mov.l	.L_pool_1284,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_1288,r8
	mov.l	.L_pool_128C,r1
	mov	r10,r6
	mov	r9,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_1290,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_1280:
	.long	mattmp1
.L_pool_1284:
	.long	BrMatrix34ShearZ
.L_pool_1288:
	.long	mattmp2
.L_pool_128C:
	.long	BrMatrix34Mul
.L_pool_1290:
	.long	BrMatrix34Copy
BrMatrix34PostShearZ:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_12CC,r9
	mov.l	.L_pool_12D0,r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L_pool_12D4,r8
	mov.l	.L_pool_12D8,r1
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_12DC,r1
	mov	r8,r5
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_12CC:
	.long	mattmp1
.L_pool_12D0:
	.long	BrMatrix34ShearZ
.L_pool_12D4:
	.long	mattmp2
.L_pool_12D8:
	.long	BrMatrix34Mul
.L_pool_12DC:
	.long	BrMatrix34Copy

	.section .bss
	.align 2
mattmp1:
	.space	48
mattmp2:
	.space	48

