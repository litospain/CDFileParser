! ==========================================================
! Modulo: modsupt.s (Libreria: brfw)
! ==========================================================

	.global	BrMaterialAllocate
	.global	BrMaterialFree
	.global	BrMatrix34Identity
	.global	BrMatrix34PreScale
	.global	BrMatrix34PreTranslate
	.global	BrModelAllocate
	.global	BrModelAllocateCopy
	.global	BrModelFitMap
	.global	BrModelFree
	.global	BrResAllocate
	.global	BrResFree
	.global	BrResStrDup
	.global	_L_brbegin_bss_0AC4
	.global	_L_pmmem_dat_0CE0
	.global	__movstr

	.section .text
	.align 1
BrModelFitMap:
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
	mov.l	r4,@(40,r14)
	mov	r5,r8
	mov	r6,r9
	mov	r7,r12
	mov.l	.L_pool_017C,r1
	jsr	@r1
	mov	r12,r4
	mov	r8,r7
	add	r7,r7
	add	r8,r7
	shll2	r7
	mov.l	.L_pool_0180,r1
	add	r1,r7
	mov	r9,r3
	add	r3,r3
	add	r9,r3
	shll2	r3
	add	r1,r3
	mov.l	@(4,r7),r1
	mov.l	@(8,r3),r10
	mov.l	@(60,r14),r11
	mov	#64,r13
	mov.l	@(8,r7),r2
	add	r14,r13
	mov.l	@r13,r13
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	@(4,r3),r10
	dmuls.l	r2,r10
	sts	macl,r2
	sts	mach,r13
	xtrct	r13,r2
	sub	r2,r1
	mov.l	@(44,r14),r13
	mov.l	r1,@r14
	mov.l	@(8,r7),r1
	mov	#68,r10
	mov.l	@r3,r11
	add	r14,r10
	mov.l	@r10,r10
	mov.l	@r7,r2
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r10
	xtrct	r10,r1
	mov.l	@(8,r3),r11
	dmuls.l	r2,r11
	sts	macl,r2
	sts	mach,r13
	xtrct	r13,r2
	sub	r2,r1
	mov.l	r1,@(4,r14)
	mov.l	@r7,r1
	mov.l	@(4,r3),r10
	mov.l	@(48,r14),r11
	mov.l	@(4,r7),r2
	mov.l	@r3,r13
	dmuls.l	r1,r10
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	mov.l	@(52,r14),r10
	dmuls.l	r2,r13
	sts	macl,r2
	sts	mach,r10
	xtrct	r10,r2
	sub	r2,r1
	mov.l	r1,@(8,r14)
	mov	#0,r6
	mov	#2,r5
	mov	r14,r2
	mov	r12,r0
.L_txt_00A8:
	mov.l	@r7+,r1
	mov.l	r1,@r0
	mov.l	@r3+,r1
	add	#1,r6
	mov.l	r1,@(4,r0)
	mov.l	@r2+,r1
	cmp/gt	r5,r6
	mov.l	r1,@(8,r0)
	bf.s	.L_txt_00A8
	add	#12,r0
	mov	#0,r6
	mov	#2,r4
	mov.l	@(40,r14),r7
	mov	r14,r5
.L_txt_00C4:
	mov	r7,r1
	add	#80,r1
	mov.l	@r1,r2
	add	#1,r6
	mov	r2,r1
	rotl	r1
	movt	r1
	add	r1,r2
	shar	r2
	mov	r7,r1
	add	#68,r1
	mov.l	@r1,r1
	add	#4,r7
	mov	r1,r3
	rotl	r3
	movt	r3
	add	r3,r1
	shar	r1
	add	r1,r2
	neg	r2,r2
	mov.l	r2,@(12,r5)
	cmp/gt	r4,r6
	bf.s	.L_txt_00C4
	add	#4,r5
	mov	#0,r6
	mov	r14,r5
	mov.l	@(40,r14),r4
.L_txt_00FA:
	mov	r4,r1
	add	#80,r1
	mov	r4,r2
	mov.l	@r1,r3
	add	#68,r2
	mov.l	@r2,r7
	cmp/eq	r7,r3
	bt.s	.L_txt_013C
	mov	r3,r1
	rotl	r1
	movt	r1
	mov	r3,r2
	add	r1,r2
	shar	r2
	mov	r7,r1
	rotl	r1
	movt	r1
	add	r7,r1
	shar	r1
	sub	r1,r2
	mov.l	r2,@(36,r14)
	mov	r2,r1
	mov.l	@(56,r14),r11
	mov	#-1,r11
	shll8	r11
	mov.l	r1,@r11
	mov	#1,r1
	mov.l	r1,@(16,r11)
	xor	r1,r1
	mov.l	r1,@(20,r11)
	mov.l	@(20,r11),r1
	bra	.L_txt_0140
	mov.l	r1,@(24,r5)
.L_txt_013C:
	mov.l	.L_pool_0184,r1
	mov.l	r1,@(24,r5)
.L_txt_0140:
	add	#4,r5
	add	#1,r6
	mov	#2,r1
	cmp/gt	r1,r6
	bf.s	.L_txt_00FA
	add	#4,r4
	mov.l	@(32,r14),r7
	mov.l	@(28,r14),r6
	mov.l	.L_pool_0188,r1
	mov.l	@(24,r14),r5
	jsr	@r1
	mov	r12,r4
	mov.l	@(20,r14),r7
	mov.l	@(16,r14),r6
	mov.l	.L_pool_018C,r1
	mov.l	@(12,r14),r5
	jsr	@r1
	mov	r12,r4
	add	#72,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov	r12,r0
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_017C:
	.long	BrMatrix34Identity
.L_pool_0180:
	.long	_L_pmmem_dat_0CE0
.L_pool_0184:
	.long	0x00010000
.L_pool_0188:
	.long	BrMatrix34PreScale
.L_pool_018C:
	.long	BrMatrix34PreTranslate
BrModelFree:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_01A4,r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_01A4:
	.long	BrResFree
BrModelAllocate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r11
	mov	r5,r9
	mov	r6,r10
	mov.w	.L_pool_021E,r5
	mov.l	.L_pool_0220,r1
	mov.l	@r1,r4
	mov.l	.L_pool_0224,r12
	jsr	@r12
	mov	#7,r6
	mov	r0,r8
	mov	r8,r1
	add	#12,r1
	mov.w	r9,@r1
	mov	r8,r1
	add	#14,r1
	tst	r11,r11
	bt.s	.L_txt_01E6
	mov.w	r10,@r1
	mov.l	.L_pool_0228,r0
	mov	r11,r5
	jsr	@r0
	mov	r8,r4
	mov.l	r0,@r8
.L_txt_01E6:
	tst	r9,r9
	bt.s	.L_txt_01F8
	mov	#32,r1
	mul.l	r1,r9
	mov	#4,r6
	mov	r8,r4
	jsr	@r12
	sts	macl,r5
	mov.l	r0,@(4,r8)
.L_txt_01F8:
	tst	r10,r10
	bt.s	.L_txt_020A
	mov	#36,r1
	mul.l	r1,r10
	mov	#5,r6
	mov	r8,r4
	jsr	@r12
	sts	macl,r5
	mov.l	r0,@(8,r8)
.L_txt_020A:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_021E:
	.short	0x008C
.L_pool_0220:
	.long	_L_brbegin_bss_0AC4
.L_pool_0224:
	.long	BrResAllocate
.L_pool_0228:
	.long	BrResStrDup
BrModelAllocateCopy:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r8
	mov.w	.L_pool_0278,r5
	mov.l	.L_pool_027C,r1
	mov.l	@r1,r4
	mov.l	.L_pool_0280,r0
	jsr	@r0
	mov	#7,r6
	mov	r0,r9
	mov.l	.L_pool_0284,r1
	mov	r9,r4
	mov	r8,r5
	jsr	@r1
	mov	#29,r6
	tst	r10,r10
	bt.s	.L_txt_0264
	mov	r10,r5
	mov.l	.L_pool_0288,r0
	jsr	@r0
	mov	r9,r4
	bra	.L_txt_0268
	mov.l	r0,@r9
.L_txt_0264:
	mov	#0,r1
	mov.l	r1,@r9
.L_txt_0268:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0278:
	.short	0x008C
	.short	0x0000	! raw: .word 0x0000
.L_pool_027C:
	.long	_L_brbegin_bss_0AC4
.L_pool_0280:
	.long	BrResAllocate
.L_pool_0284:
	.long	__movstr
.L_pool_0288:
	.long	BrResStrDup
BrMaterialAllocate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_02D8,r8
	mov.l	.L_pool_02DC,r0
	mov	#8,r6
	mov.l	@r8,r4
	jsr	@r0
	mov	#88,r5
	mov	r0,r9
	mov.l	.L_pool_02E0,r1
	mov	r9,r4
	mov	#10,r6
	mov.l	@(8,r8),r5
	jsr	@r1
	tst	r10,r10
	bt.s	.L_txt_02C2
	mov	r10,r5
	mov.l	.L_pool_02E4,r0
	jsr	@r0
	mov	r9,r4
	bra	.L_txt_02C6
	mov.l	r0,@r9
.L_txt_02C2:
	mov	#0,r1
	mov.l	r1,@r9
.L_txt_02C6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_02D8:
	.long	_L_brbegin_bss_0AC4
.L_pool_02DC:
	.long	BrResAllocate
.L_pool_02E0:
	.long	__movstr
.L_pool_02E4:
	.long	BrResStrDup
BrMaterialFree:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_02FC,r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_02FC:
	.long	BrResFree

