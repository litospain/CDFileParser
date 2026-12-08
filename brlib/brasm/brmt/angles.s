! ==========================================================
! Modulo: angles.s (Libreria: brmt)
! ==========================================================

	.global	BrFixedACos
	.global	BrFixedASin
	.global	BrFixedATan2
	.global	BrFixedATan2Fast
	.global	BrFixedCos
	.global	BrFixedSin
	.global	_L_angles_txt_0410
	.global	_L_angles_txt_041C
	.global	_L_angles_txt_0428
	.global	_L_datafile_dat_0070
	.global	_L_datafile_dat_00F0
	.global	_L_datafile_dat_02F4
	.global	_L_datafile_dat_04F6
	.global	_L_datafile_dat_06F8

	.section .text
	.align 1
	xor	r2,r2
	xor	r0,r0
	xor	r1,r1
	mov	#16,r3
.L_txt_0008:
	shal	r5
	rotcl	r2
	shal	r5
	rotcl	r2
	add	r0,r0
	add	r1,r1
	cmp/gt	r1,r2
	bf	.L_txt_001E
	subc	r1,r2
	add	#1,r0
	add	#2,r1
.L_txt_001E:
	dt	r3
	bf	.L_txt_0008
	mov	#16,r3
.L_txt_0024:
	shal	r4
	rotcl	r2
	shal	r4
	rotcl	r2
	add	r0,r0
	add	r1,r1
	cmp/gt	r1,r2
	bf	.L_txt_003A
	subc	r1,r2
	add	#1,r0
	add	#2,r1
.L_txt_003A:
	dt	r3
	bf	.L_txt_0024
	mov	#-1,r1
	shll8	r1
	mov.l	r0,@r1
	mov	#1,r0
	mov.l	r0,@(16,r1)
	xor	r0,r0
	mov.l	r0,@(20,r1)
	rts
	mov.l	@(20,r1),r0
BrFixedSin:
	mov.l	.L_pool_03F8,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	rts
	add	r0,r0
BrFixedCos:
	mov.l	.L_pool_03FC,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	rts
	add	r0,r0
BrFixedASin:
	mov.l	.L_pool_0400,r0
	shar	r4
	add	r0,r4
	mov.l	.L_pool_0404,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	rts
	add	r1,r0
BrFixedACos:
	mov.l	.L_pool_0400,r0
	shar	r4
	add	r0,r4
	mov.l	.L_pool_0408,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	rts
	add	r1,r0
.L_txt_00D8:
	cmp/pz	r5
	bf	.L_txt_00E0
	rts
	mov	#0,r0
.L_txt_00E0:
	mov	#-128,r0
	rts
	shll8	r0
BrFixedATan2:
	mov	#-1,r0
	shll8	r0
	xor	r1,r1
	cmp/eq	r1,r4
	bt	.L_txt_00D8
	cmp/pz	r4
	bf	.L_txt_01DC
	cmp/pz	r5
	bf	.L_txt_0166
	cmp/eq	r4,r5
	bt	.L_txt_012C
	cmp/gt	r4,r5
	bf	.L_txt_0132
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	rts
	add	r1,r0
.L_txt_012C:
	mov	#32,r0
	rts
	shll8	r0
.L_txt_0132:
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	neg	r0,r0
	mov	#64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_0166:
	neg	r5,r5
	cmp/eq	r4,r5
	bt	.L_txt_01A2
	cmp/gt	r5,r4
	bf	.L_txt_01A8
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	mov	#64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_01A2:
	mov	#96,r0
	rts
	shll8	r0
.L_txt_01A8:
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	neg	r0,r0
	mov	#-128,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_01DC:
	neg	r4,r4
	cmp/pz	r5
	bt	.L_txt_0258
	neg	r5,r5
	cmp/eq	r4,r5
	bt	.L_txt_021E
	cmp/gt	r4,r5
	bf	.L_txt_0224
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	mov	#-128,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_021E:
	mov	#-96,r0
	rts
	shll8	r0
.L_txt_0224:
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	neg	r0,r0
	mov	#-64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_0258:
	cmp/eq	r4,r5
	bt	.L_txt_0292
	cmp/gt	r4,r5
	bt	.L_txt_0298
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	mov	#-64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_0292:
	mov	#-32,r0
	rts
	shll8	r0
.L_txt_0298:
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r4
	mov.l	.L_pool_040C,r0
	extu.w	r4,r1
	shlr8	r1
	add	r1,r1
	add	r0,r1
	mov.w	@r1+,r0
	mov.w	@r1,r1
	sub	r0,r1
	extu.b	r4,r4
	muls	r4,r1
	sts	macl,r1
	shlr8	r1
	exts.w	r1,r1
	add	r1,r0
	rts
	neg	r0,r0
	.short	0x0000	! raw: .word 0x0000
.L_txt_02C8:
	cmp/pz	r5
	bf	.L_txt_02D0
	rts
	mov	r1,r0
.L_txt_02D0:
	mov	#-128,r0
	rts
	shll8	r0
BrFixedATan2Fast:
	mov	#-1,r0
	shll8	r0
	xor	r1,r1
	cmp/eq	r1,r4
	bt	.L_txt_02C8
	cmp/pz	r4
	bf	.L_txt_036C
	cmp/pz	r5
	bf	.L_txt_0326
	cmp/eq	r4,r5
	bt	.L_txt_0304
	cmp/gt	r4,r5
	bf	.L_txt_030A
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	rts
	shlr	r0
.L_txt_0304:
	mov	#32,r0
	rts
	shll8	r0
.L_txt_030A:
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	neg	r0,r0
	mov	#64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_0326:
	neg	r5,r5
	cmp/eq	r4,r5
	bt	.L_txt_034A
	cmp/gt	r5,r4
	bf	.L_txt_0350
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	mov	#64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_034A:
	mov	#96,r0
	rts
	shll8	r0
.L_txt_0350:
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	neg	r0,r0
	mov	#-128,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_036C:
	neg	r4,r4
	cmp/pz	r5
	bt	.L_txt_03B8
	neg	r5,r5
	cmp/eq	r4,r5
	bt	.L_txt_0396
	cmp/gt	r4,r5
	bf	.L_txt_039C
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	mov	#-128,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_0396:
	mov	#-96,r0
	rts
	shll8	r0
.L_txt_039C:
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	neg	r0,r0
	mov	#-64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_03B8:
	cmp/eq	r4,r5
	bt	.L_txt_03DA
	cmp/gt	r4,r5
	bt	.L_txt_03E0
	mov.l	r4,@r0
	swap.w	r5,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r5
	mov.l	r5,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	mov	#-64,r1
	shll8	r1
	rts
	add	r1,r0
.L_txt_03DA:
	mov	#-32,r0
	rts
	shll8	r0
.L_txt_03E0:
	mov.l	r5,@r0
	swap.w	r4,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r0)
	shll16	r4
	mov.l	r4,@(20,r0)
	mov.l	@(20,r0),r0
	shlr2	r0
	shlr	r0
	rts
	neg	r0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_03F8:
	.long	_L_datafile_dat_0070
.L_pool_03FC:
	.long	_L_datafile_dat_00F0
.L_pool_0400:
	.long	0x00008000
.L_pool_0404:
	.long	_L_datafile_dat_02F4
.L_pool_0408:
	.long	_L_datafile_dat_04F6
.L_pool_040C:
	.long	_L_datafile_dat_06F8
_L_angles_txt_0410:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
_L_angles_txt_041C:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
_L_angles_txt_0428:
	.short	0x4E75	! raw: .word 0x4e75
	extu.b	r6,r12
	mov.b	r4,@-r0
	mov.w	@r6,r9
	swap.b	r4,r7
	exts.b	r6,r1
	extu.b	r6,r4
	mov.l	@r7,r5
	.byte	0x00

