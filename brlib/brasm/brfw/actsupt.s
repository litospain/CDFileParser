! ==========================================================
! Modulo: actsupt.s (Libreria: brfw)
! ==========================================================

	.global	BrActorAdd
	.global	BrActorAllocate
	.global	BrActorEnum
	.global	BrActorFree
	.global	BrActorRelink
	.global	BrActorRemove
	.global	BrActorSearch
	.global	BrActorSearchMany
	.global	BrActorToActorMatrix34
	.global	BrActorToBounds
	.global	BrActorToRoot
	.global	BrActorToScreenMatrix4
	.global	BrBoundsToMatrix34
	.global	BrCameraToScreenMatrix4
	.global	BrFailure
	.global	BrMatrix34Copy
	.global	BrMatrix34Identity
	.global	BrMatrix34Inverse
	.global	BrMatrix34LPInverse
	.global	BrMatrix34Mul
	.global	BrMatrix34PostTransform
	.global	BrMatrix34PostTranslate
	.global	BrMatrix34PreTransform
	.global	BrMatrix34PreTranslate
	.global	BrMatrix34Scale
	.global	BrMatrix34ToTransform
	.global	BrMatrix4Copy34
	.global	BrMatrix4Perspective
	.global	BrMatrix4Pre34
	.global	BrResAllocate
	.global	BrResFree
	.global	BrSimpleAddHead
	.global	BrSimpleNewList
	.global	BrSimpleRemove
	.global	BrTransformToMatrix34
	.global	BrVector3EyeInModel
	.global	NamePatternMatch
	.global	_CombineTransforms
	.global	_L_actsupt_txt_0114
	.global	_L_actsupt_txt_0370
	.global	_L_actsupt_txt_0440
	.global	_L_actsupt_txt_0460
	.global	_L_actsupt_txt_0480
	.global	_L_actsupt_txt_0888
	.global	_L_actsupt_txt_0930
	.global	_L_brbegin_bss_00EC
	.global	_L_brbegin_bss_011C
	.global	_L_brbegin_bss_04BC
	.global	_L_brbegin_bss_0AC4
	.global	_L_brbegin_bss_0AC8

	.section .text
	.align 1
BrActorEnum:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r10
	mov.l	@(8,r4),r4
	tst	r4,r4
	bt.s	.L_txt_0026
	mov	r6,r9
.L_txt_0016:
	mov.l	@r4,r8
	jsr	@r10
	mov	r9,r5
	tst	r0,r0
	bf.s	.L_txt_0028
	mov	r8,r4
	tst	r4,r4
	bf	.L_txt_0016
.L_txt_0026:
	mov	#0,r0
.L_txt_0028:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
BrActorSearchMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r5,r12
	mov.l	r7,@r14
	mov.b	@r12,r0
	mov	r6,r11
	cmp/eq	#47,r0
	bf.s	.L_txt_0066
	mov.l	@r14,r10
	add	#1,r12
.L_txt_005C:
	mov.b	@r12,r0
	cmp/eq	#47,r0
	bt.s	.L_txt_005C
	add	#1,r12
	add	#-1,r12
.L_txt_0066:
	bra	.L_txt_0070
	mov	r12,r8
.L_txt_006A:
	cmp/eq	#47,r0
	bt	.L_txt_007E
	add	#1,r8
.L_txt_0070:
	mov.b	@r8,r2
	exts.b	r2,r1
	tst	r1,r1
	bf.s	.L_txt_006A
	exts.b	r2,r0
	bra	.L_txt_0080
	mov.b	@r8,r0
.L_txt_007E:
	mov.b	@r8,r0
.L_txt_0080:
	cmp/eq	#47,r0
	bt.s	.L_txt_007E
	add	#1,r8
	mov.l	@(8,r4),r9
	tst	r9,r9
	bt.s	.L_txt_00C8
	add	#-1,r8
	mov.l	.L_pool_00E4,r13
	cmp/pl	r10
.L_txt_0092:
	bf	.L_txt_00C8
	mov.l	@(20,r9),r5
	mov.l	.L_pool_00E8,r3
	jsr	@r3
	mov	r12,r4
	tst	r0,r0
	bt	.L_txt_00C0
	mov.b	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_00BA
	mov	r10,r7
	mov	r11,r6
	mov	r8,r5
	jsr	@r13
	mov	r9,r4
	mov	r0,r1
	shll2	r1
	add	r1,r11
	bra	.L_txt_00C0
	sub	r0,r10
.L_txt_00BA:
	mov.l	r9,@r11
	add	#4,r11
	add	#-1,r10
.L_txt_00C0:
	mov.l	@r9,r9
	tst	r9,r9
	bf.s	.L_txt_0092
	cmp/pl	r10
.L_txt_00C8:
	mov.l	@r14,r0
	sub	r10,r0
	add	#4,r14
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
.L_pool_00E4:
	.long	BrActorSearchMany
.L_pool_00E8:
	.long	NamePatternMatch
BrActorSearch:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_0110,r0
	mov	#1,r7
	jsr	@r0
	mov	r14,r6
	cmp/eq	#1,r0
	bf.s	.L_txt_0104
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_0104:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0110:
	.long	BrActorSearchMany
_L_actsupt_txt_0114:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r5,r9
	mov	r4,r1
	add	#16,r1
	mov.w	r9,@r1
	mov.l	@(8,r4),r8
	tst	r8,r8
	bt.s	.L_txt_0140
	mov	r15,r14
	mov.l	.L_pool_0150,r10
	mov	r9,r5
.L_txt_0132:
	add	#1,r5
	jsr	@r10
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0132
	mov	r9,r5
.L_txt_0140:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0150:
	.long	_L_actsupt_txt_0114
BrActorAdd:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	mov.l	.L_pool_01A8,r1
	jsr	@r1
	add	#8,r4
	mov.l	r8,@(12,r9)
	mov	r9,r5
	add	#16,r8
	mov.w	@r8,r1
	add	#16,r5
	add	#1,r1
	mov.w	r1,@r5
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_0194
	mov	r5,r10
	mov.l	.L_pool_01AC,r11
.L_txt_0184:
	mov.w	@r10,r5
	mov	r8,r4
	extu.w	r5,r5
	jsr	@r11
	add	#1,r5
	mov.l	@r8,r8
	tst	r8,r8
	bf	.L_txt_0184
.L_txt_0194:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_01A8:
	.long	BrSimpleAddHead
.L_pool_01AC:
	.long	_L_actsupt_txt_0114
BrActorRemove:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_01F4,r0
	jsr	@r0
	mov	r4,r9
	mov	r9,r2
	add	#16,r2
	mov	#0,r1
	mov.w	r1,@r2
	mov	#0,r1
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_01E4
	mov.l	r1,@(12,r9)
	mov.l	.L_pool_01F8,r10
	mov	#1,r5
.L_txt_01D8:
	jsr	@r10
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_01D8
	mov	#1,r5
.L_txt_01E4:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_01F4:
	.long	BrSimpleRemove
.L_pool_01F8:
	.long	_L_actsupt_txt_0114
BrActorRelink:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r5,r8
	mov.l	@(12,r8),r1
	mov	r4,r9
	cmp/eq	r9,r1
	bt.s	.L_txt_0234
	mov	r15,r14
	mov.l	.L_pool_0244,r0
	mov	r9,r6
	jsr	@r0
	mov	r14,r4
	mov	r8,r4
	add	#40,r4
	mov.l	.L_pool_0248,r1
	jsr	@r1
	mov	r14,r5
	mov.l	.L_pool_024C,r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r1
	mov.l	.L_pool_0250,r0
	mov	r1,r5
	jsr	@r0
	mov	r9,r4
.L_txt_0234:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0244:
	.long	BrActorToActorMatrix34
.L_pool_0248:
	.long	BrMatrix34ToTransform
.L_pool_024C:
	.long	BrActorRemove
.L_pool_0250:
	.long	BrActorAdd
BrActorAllocate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r10
	extu.b	r4,r4
	mov	r4,r9
	mov.l	.L_pool_0354,r1
	mov.l	@r1,r4
	mov.l	.L_pool_0358,r0
	mov	#10,r6
	jsr	@r0
	mov	#96,r5
	mov	r0,r8
	mov	r8,r4
	mov.l	.L_pool_035C,r1
	jsr	@r1
	add	#8,r4
	mov	r8,r1
	add	#18,r1
	mov.b	r9,@r1
.L_pool_0282:
	.short	0x6183
	add	#16,r1
	mov	#0,r2
	mov.w	r2,@r1
	mov	r8,r1
	add	#40,r1
	mov.w	r2,@r1
	mov	r8,r4
	mov.l	.L_pool_0360,r1
	jsr	@r1
	add	#44,r4
	tst	r10,r10
	bt.s	.L_txt_02A4
	mov	r8,r1
	add	#92,r1
	bra	.L_txt_033E
	mov.l	r10,@r1
.L_txt_02A4:
	mov	#5,r1
	mov	r9,r4
	add	#-2,r4
	cmp/hi	r1,r4
	bt.s	.L_txt_033E
	mov	r4,r1
	add	r1,r1
	mova	.L_pool_02BC,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
.L_pool_02BC:
	mov.b	@(r0,r0),r0
	mov.l	@(r0,r3),r0
	stc	r0_bank,r0
	sts	fpscr,r0
	sts	fpscr,r0
	stc	r7_bank,r0
	mov.l	.L_pool_0358,r0
	mov	#13,r6
	mov	#28,r5
	jsr	@r0
	mov	r8,r4
	mov	r8,r1
	add	#92,r1
	mov.l	r0,@r1
	mov	r0,r2
	add	#4,r2
	mov	#1,r1
	mov.b	r1,@r2
	mov.l	.L_pool_0364,r1
	mov.l	r1,@(8,r0)
	mov.l	.L_pool_0368,r1
	mov.l	r1,@(12,r0)
	mov	r0,r2
	add	#24,r2
	mov.w	.L_pool_034E,r1
	mov.w	r1,@r2
	mov	r0,r2
	add	#26,r2
	mov.w	.L_pool_0350,r1
	bra	.L_txt_033E
	mov.w	r1,@r2
	mov.l	.L_pool_0358,r0
	mov	#14,r6
	mov	#32,r5
	jsr	@r0
	mov	r8,r4
	mov	r8,r1
	add	#92,r1
	mov.l	r0,@r1
	mov	r0,r2
	add	#4,r2
	mov	#1,r1
	mov.b	r1,@r2
	mov	r0,r2
	add	#6,r2
	mov.w	.L_pool_0352,r1
	mov.w	r1,@r2
	mov.l	.L_pool_0368,r2
	mov.l	r2,@(8,r0)
	mov.l	.L_pool_036C,r1
	mov.l	r1,@(12,r0)
	bra	.L_txt_033E
	mov.l	r2,@(16,r0)
	mov.l	.L_pool_0358,r0
	mov	#15,r6
	bra	.L_txt_0334
	mov	#24,r5
	mov.l	.L_pool_0358,r0
	mov	#15,r6
	mov	#16,r5
.L_txt_0334:
	jsr	@r0
	mov	r8,r4
	mov	r8,r1
	add	#92,r1
	mov.l	r0,@r1
.L_txt_033E:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_034E:
	.short	0x0AAA
.L_pool_0350:
	.short	0x071C
.L_pool_0352:
	.short	0x1FFE
.L_pool_0354:
	.long	_L_brbegin_bss_0AC4
.L_pool_0358:
	.long	BrResAllocate
.L_pool_035C:
	.long	BrSimpleNewList
.L_pool_0360:
	.long	BrMatrix34Identity
.L_pool_0364:
	.long	0x00FFFFFF
.L_pool_0368:
	.long	0x00010000
.L_pool_036C:
	.long	0x000A0000
_L_actsupt_txt_0370:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r8
	mov.l	@(8,r8),r4
.L_pool_037E:
	.short	0x2448
	bt.s	.L_txt_0396
	mov	r15,r14
	mov.l	.L_pool_03AC,r10
	mov.l	.L_pool_03B0,r9
.L_txt_0388:
	jsr	@r10
	nop
	jsr	@r9
	mov	r0,r4
	mov.l	@(8,r8),r4
	tst	r4,r4
	bf	.L_txt_0388
.L_txt_0396:
	mov.l	.L_pool_03B4,r1
	jsr	@r1
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_03AC:
	.long	BrSimpleRemove
.L_pool_03B0:
	.long	_L_actsupt_txt_0370
.L_pool_03B4:
	.long	BrResFree
BrActorFree:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_03CC,r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_03CC:
	.long	_L_actsupt_txt_0370
BrActorToRoot:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	cmp/eq	r9,r8
	bf.s	.L_txt_03F2
	mov	r6,r10
	mov.l	.L_pool_0434,r1
	jsr	@r1
	mov	r10,r4
	bra	.L_txt_0424
	mov	#1,r0
.L_txt_03F2:
	mov	r8,r5
	add	#40,r5
	mov.l	.L_pool_0438,r1
	jsr	@r1
	mov	r10,r4
	mov.l	@(12,r8),r8
	tst	r8,r8
	bt.s	.L_txt_0422
	cmp/eq	r9,r8
	mov.l	.L_pool_043C,r11
.L_txt_0406:
	bt.s	.L_txt_0420
	mov	r8,r5
	add	#40,r5
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt	.L_txt_0418
	jsr	@r11
	mov	r10,r4
.L_txt_0418:
	mov.l	@(12,r8),r8
	tst	r8,r8
	bf.s	.L_txt_0406
	cmp/eq	r9,r8
.L_txt_0420:
	cmp/eq	r9,r8
.L_txt_0422:
	movt	r0
.L_txt_0424:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0434:
	.long	BrMatrix34Identity
.L_pool_0438:
	.long	BrTransformToMatrix34
.L_pool_043C:
	.long	BrMatrix34PostTransform
_L_actsupt_txt_0440:
	mov.l	@(4,r6),r0
	add	#97,r2
	extu.b	r6,r12
	extu.b	r6,r5
	.short	0x2063	! raw: .word 0x2063
	extu.w	r6,r1
	mov.l	@r7,r5
	mov.b	@r2,r1
	mov.w	@r6,r8
	add	#32,r3
	add	#101,r10
	add	#111,r2
	div0s	r7,r0
	mov.b	@r6+,r9
	add	#104,r4
	.short	0x0000	! raw: .word 0x0000
_L_actsupt_txt_0460:
	mov.l	@(4,r6),r0
	add	#97,r2
	extu.b	r6,r12
	extu.b	r6,r5
	.short	0x2063	! raw: .word 0x2063
	extu.w	r6,r1
	mov.l	@r7,r5
	mov.b	@r2,r1
	mov.w	@r6,r8
	add	#32,r3
	add	#101,r10
	add	#111,r2
	tst	r6,r0
	swap.w	r6,r5
	swap.b	r6,r7
	add	#0,r4
_L_actsupt_txt_0480:
	mov.l	@(4,r6),r0
	add	#97,r2
	extu.b	r6,r12
	extu.b	r6,r5
	.short	0x2063	! raw: .word 0x2063
	extu.w	r6,r1
	mov.l	@r7,r5
	mov.b	@r2,r1
	mov.w	@r6,r8
	add	#32,r3
	exts.b	r6,r9
	add	#97,r6
	swap.w	r6,r12
	mov.b	@r2,r4
	add	#111,r9
	mov.b	@r2,r14
	exts.b	r6,r1
	mov.b	@r2,r4
	swap.w	r6,r8
	add	#104,r4
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
BrCameraToScreenMatrix4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-52,r15
	add	#92,r5
	mov.l	@r5,r8
	mov	r15,r14
	mov	r8,r1
	add	#4,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bt.s	.L_txt_04EA
	mov	r4,r9
	mov	#1,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_04E0
	tst	r0,r0
	bt.s	.L_txt_0508
	mov	#0,r0
	bra	.L_txt_0590
	nop
.L_txt_04E0:
	cmp/eq	#2,r0
	bt.s	.L_txt_0590
	mov	#1,r0
	bra	.L_txt_0590
	mov	#0,r0
.L_txt_04EA:
	mov	r8,r1
	mov.l	@(8,r8),r7
	add	#6,r1
	mov.l	@(16,r8),r6
	mov	r9,r4
	mov.w	@r1,r5
	neg	r7,r7
	mov.l	@(12,r8),r1
	neg	r1,r1
	mov.l	r1,@-r15
	mov.l	.L_pool_05A4,r1
	jsr	@r1
	extu.w	r5,r5
	bra	.L_txt_0590
	mov	#1,r0
.L_txt_0508:
	mov.l	@(20,r8),r1
	tst	r1,r1
	bf	.L_txt_0516
	mov.l	.L_pool_05A8,r4
	mov.l	.L_pool_05AC,r1
	jsr	@r1
	nop
.L_txt_0516:
	mov.l	@(24,r8),r1
	tst	r1,r1
.L_pool_051A:
	.short	0x8B03
	mov.l	.L_pool_05B0,r4
	mov.l	.L_pool_05AC,r1
	jsr	@r1
	nop
.L_txt_0524:
	mov.l	@(12,r8),r2
	mov.l	@(8,r8),r1
	cmp/gt	r1,r2
	bt	.L_txt_0534
	mov.l	.L_pool_05B4,r4
	mov.l	.L_pool_05AC,r1
	jsr	@r1
	nop
.L_txt_0534:
	mov.l	@(12,r8),r1
	mov.l	@(24,r8),r6
	mov	#-1,r11
	shll8	r11
	mov.l	r6,@r11
	mov	#1,r6
	mov.l	r6,@(16,r11)
	xor	r6,r6
	mov.l	r6,@(20,r11)
	mov.l	@(20,r11),r6
	mov.l	@(20,r8),r5
	mov	#-1,r10
	shll8	r10
	mov.l	r5,@r10
	mov	#1,r5
	mov.l	r5,@(16,r10)
	xor	r5,r5
	mov.l	r5,@(20,r10)
	mov.l	@(20,r10),r5
	mov.l	@(8,r8),r2
	mov	r14,r4
	sub	r2,r1
	mov.l	r1,@(48,r14)
	mov	r1,r7
	mov	#-1,r12
	shll8	r12
	mov.l	r7,@r12
	mov	#1,r7
	mov.l	r7,@(16,r12)
	xor	r7,r7
	mov.l	r7,@(20,r12)
	mov.l	@(20,r12),r7
	mov.l	.L_pool_05B8,r1
	jsr	@r1
	nop
	mov.l	.L_pool_05BC,r1
	mov	#0,r6
.L_txt_057E:
	mov	#0,r5
	mov.l	@(8,r8),r7
	jsr	@r1
	mov	r14,r4
	mov.l	.L_pool_05C0,r1
	mov	r14,r5
	jsr	@r1
	mov	r9,r4
	mov	#0,r0
.L_txt_0590:
	add	#52,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_05A4:
	.long	BrMatrix4Perspective
.L_pool_05A8:
	.long	_L_actsupt_txt_0440
.L_pool_05AC:
	.long	BrFailure
.L_pool_05B0:
	.long	_L_actsupt_txt_0460
.L_pool_05B4:
	.long	_L_actsupt_txt_0480
.L_pool_05B8:
	.long	BrMatrix34Scale
.L_pool_05BC:
	.long	BrMatrix34PreTranslate
.L_pool_05C0:
	.long	BrMatrix4Copy34
BrVector3EyeInModel:
	mov.l	r14,@-r15
	mov.l	.L_pool_0604,r7
	mov.l	@r7,r0
	tst	r0,r0
	bt.s	.L_txt_05DA
	mov	r15,r14
	cmp/eq	#1,r0
	bt.s	.L_txt_05EC
	mov	r7,r3
	bra	.L_txt_05FE
	mov	r14,r15
.L_txt_05DA:
	mov	r7,r3
	mov.l	.L_pool_0608,r2
	mov.l	@(24,r2),r1
	add	#4,r3
	mov.l	r1,@r3
	mov.l	@(28,r2),r1
	mov.l	r1,@(4,r3)
	bra	.L_txt_05FA
	mov.l	@(32,r2),r1
.L_txt_05EC:
	mov.l	.L_pool_0608,r2
	mov.l	@(36,r2),r1
	add	#4,r3
	mov.l	r1,@r3
	mov.l	@(40,r2),r1
	mov.l	r1,@(4,r3)
	mov.l	@(44,r2),r1
.L_txt_05FA:
	mov.l	r1,@(12,r7)
	mov	r14,r15
.L_txt_05FE:
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0604:
	.long	_L_brbegin_bss_04BC
.L_pool_0608:
	.long	_L_brbegin_bss_011C
BrActorToActorMatrix34:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_06F4,r3
	add	r3,r15
	mov	r15,r14
	mov.w	.L_pool_06F6,r0
	add	r14,r0
	mov	r5,r9
	mov	r6,r10
	cmp/eq	r10,r9
	bf.s	.L_txt_063E
	mov.l	r4,@r0
	mov.w	.L_pool_06F6,r0
	add	r14,r0
	mov.l	.L_pool_06F8,r1
	jsr	@r1
	mov.l	@r0,r4
	bra	.L_txt_0814
	mov	#6,r0
.L_txt_063E:
	mov.l	@(12,r9),r1
	cmp/eq	r10,r1
	bf.s	.L_txt_0656
	mov	r9,r8
	add	#40,r8
	mov.l	.L_pool_06FC,r1
	mov.w	.L_pool_06F6,r0
	mov.l	@(r0,r14),r4
	jsr	@r1
	mov	r8,r5
	bra	.L_txt_0810
	mov.w	@r8,r1
.L_txt_0656:
	mov.l	@(12,r10),r1
	cmp/eq	r9,r1
	bf.s	.L_txt_0698
	mov	#6,r12
	mov	r10,r8
	add	#40,r8
	mov	r14,r9
	add	#48,r9
	mov.l	.L_pool_06FC,r1
	mov	r8,r5
	jsr	@r1
	mov	r9,r4
	mov.w	@r8,r1
	extu.w	r1,r1
	tst	r1,r1
	bt	.L_txt_0684
	mov.l	.L_pool_0700,r1
	mov.w	.L_pool_06F6,r0
	mov.l	@(r0,r14),r4
	jsr	@r1
	mov	r9,r5
	bra	.L_txt_0690
	mov	r10,r1
.L_txt_0684:
	mov.w	.L_pool_06F6,r0
	mov.l	@(r0,r14),r4
	mov.l	.L_pool_0704,r0
	jsr	@r0
	mov	r9,r5
	mov	r10,r1
.L_txt_0690:
	add	#40,r1
	mov.w	@r1,r1
	bra	.L_txt_0814
	extu.b	r1,r0
.L_txt_0698:
	mov.l	.L_pool_06F8,r8
	jsr	@r8
	mov	r14,r4
	mov	r12,r11
	mov	r14,r4
	jsr	@r8
	add	#48,r4
	tst	r9,r9
	bt.s	.L_txt_079A
	tst	r10,r10
	bt.s	.L_txt_079C
	mov	r11,r0
	mov.l	.L_pool_0708,r13
	cmp/eq	r10,r9
.L_txt_06B4:
	bt.s	.L_txt_079A
	mov	r9,r1
	add	#16,r1
	mov	r10,r2
	mov.w	@r1,r1
	add	#16,r2
	mov.w	@r2,r2
	extu.w	r1,r1
	extu.w	r2,r2
	cmp/hi	r2,r1
	bf.s	.L_txt_0710
	cmp/hi	r1,r2
	mov	r9,r8
	add	#40,r8
	mov.w	@r8,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_078E
	mov	r8,r5
	mov.l	.L_pool_070C,r0
	jsr	@r0
	mov	r14,r4
	mov	#7,r0
	mul.l	r0,r12
	mov.w	@r8,r2
	extu.w	r2,r2
	sts	macl,r1
	add	r13,r1
	mov	r1,r0
	mov.b	@(r0,r2),r1
	bra	.L_txt_078E
	extu.b	r1,r12
.L_pool_06F4:
	.short	0xFF6C
.L_pool_06F6:
	.short	0x0090
.L_pool_06F8:
	.long	BrMatrix34Identity
.L_pool_06FC:
	.long	BrTransformToMatrix34
.L_pool_0700:
	.long	BrMatrix34LPInverse
.L_pool_0704:
	.long	BrMatrix34Inverse
.L_pool_0708:
	.long	_CombineTransforms
.L_pool_070C:
	.long	BrMatrix34PostTransform
.L_txt_0710:
	bf.s	.L_txt_0740
	mov	r9,r8
	mov	r10,r8
	add	#40,r8
	mov.w	@r8,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_073C
	mov	r8,r5
	mov	r14,r4
	mov.l	.L_pool_0830,r0
	jsr	@r0
	add	#48,r4
	mov	#7,r0
	mul.l	r0,r11
	mov.w	@r8,r2
	extu.w	r2,r2
	sts	macl,r1
	add	r13,r1
	mov	r1,r0
	mov.b	@(r0,r2),r1
	extu.b	r1,r11
.L_txt_073C:
	bra	.L_txt_0790
	mov.l	@(12,r10),r10
.L_txt_0740:
	add	#40,r8
	mov.w	@r8,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_0764
	mov	r8,r5
	mov.l	.L_pool_0830,r0
	jsr	@r0
	mov	r14,r4
	mov	#7,r0
	mul.l	r0,r12
	mov.w	@r8,r2
	extu.w	r2,r2
	sts	macl,r1
	add	r13,r1
	mov	r1,r0
	mov.b	@(r0,r2),r1
	extu.b	r1,r12
.L_txt_0764:
	mov	r10,r8
	add	#40,r8
	mov.w	@r8,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt.s	.L_txt_078C
	mov	r8,r5
	mov	r14,r4
	mov.l	.L_pool_0830,r0
	jsr	@r0
	add	#48,r4
	mov	#7,r0
	mul.l	r0,r11
	mov.w	@r8,r2
	extu.w	r2,r2
	sts	macl,r1
	add	r13,r1
	mov	r1,r0
	mov.b	@(r0,r2),r1
	extu.b	r1,r11
.L_txt_078C:
	mov.l	@(12,r10),r10
.L_txt_078E:
	mov.l	@(12,r9),r9
.L_txt_0790:
	tst	r9,r9
	bt.s	.L_txt_079A
	tst	r10,r10
	bf.s	.L_txt_06B4
	cmp/eq	r10,r9
.L_txt_079A:
	mov	r11,r0
.L_txt_079C:
	cmp/eq	#6,r0
	bf	.L_txt_07AE
	mov.l	.L_pool_0834,r1
	mov.w	.L_pool_082C,r0
	mov.l	@(r0,r14),r4
	jsr	@r1
	mov	r14,r5
	bra	.L_txt_0814
	mov	r12,r0
.L_txt_07AE:
	mov	r12,r0
	cmp/eq	#6,r0
	bf.s	.L_txt_07D8
	tst	r11,r11
	bt.s	.L_txt_07CA
	mov	r14,r5
	add	#48,r5
	mov.w	.L_pool_082C,r0
	add	r14,r0
	mov.l	.L_pool_0838,r1
	jsr	@r1
	mov.l	@r0,r4
	bra	.L_txt_0814
	mov	r11,r0
.L_txt_07CA:
	mov.w	.L_pool_082C,r0
	mov.l	@(r0,r14),r4
	mov.l	.L_pool_083C,r0
	jsr	@r0
	add	#48,r5
	bra	.L_txt_0814
	mov	r11,r0
.L_txt_07D8:
	bt.s	.L_txt_07EA
	mov	r14,r5
	add	#48,r5
	mov	r14,r4
	mov.l	.L_pool_0838,r1
	jsr	@r1
	add	#96,r4
	bra	.L_txt_07F6
	mov	r14,r6
.L_txt_07EA:
	add	#48,r5
	mov	r14,r4
	mov.l	.L_pool_083C,r0
	jsr	@r0
	add	#96,r4
	mov	r14,r6
.L_txt_07F6:
	add	#96,r6
	mov.l	.L_pool_0840,r1
	mov.w	.L_pool_082C,r0
	mov.l	@(r0,r14),r4
	jsr	@r1
	mov	r14,r5
	mov	#7,r1
	mul.l	r1,r12
	mov.l	.L_pool_0844,r2
	sts	macl,r1
	add	r2,r1
.L_pool_080C:
	.long	0x601301BC
.L_txt_0810:
	extu.b	r1,r1
	mov	r1,r0
.L_txt_0814:
	mov.w	.L_pool_082E,r3
	add	r3,r14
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
.L_pool_082C:
	.short	0x0090
.L_pool_082E:
	.short	0x0094
.L_pool_0830:
	.long	BrMatrix34PostTransform
.L_pool_0834:
	.long	BrMatrix34Copy
.L_pool_0838:
	.long	BrMatrix34LPInverse
.L_pool_083C:
	.long	BrMatrix34Inverse
.L_pool_0840:
	.long	BrMatrix34Mul
.L_pool_0844:
	.long	_CombineTransforms
BrActorToScreenMatrix4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r9
	mov	r6,r8
	mov.l	.L_pool_0880,r0
	jsr	@r0
	mov	r8,r5
	cmp/eq	r8,r9
	bt.s	.L_txt_086E
	mov	r14,r5
	mov.l	.L_pool_0884,r1
	jsr	@r1
	mov	r10,r4
.L_txt_086E:
	add	#48,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0880:
	.long	BrCameraToScreenMatrix4
.L_pool_0884:
	.long	BrMatrix4Pre34
_L_actsupt_txt_0888:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	add	#-20,r15
	mov	r15,r14
	mov	r6,r13
	mov.l	@(36,r13),r1
	mov.l	r5,@r14
	mov.l	r1,@(12,r4)
	mov.l	r1,@r4
	mov.l	@(40,r13),r1
	mov	#0,r10
	mov.l	r1,@(16,r4)
	mov.l	r1,@(4,r4)
	mov.l	@(44,r13),r1
	mov	#2,r12
	mov.l	r1,@(20,r4)
	mov.l	r1,@(8,r4)
.L_txt_08B4:
	mov	#0,r9
	mov	r10,r7
	shll2	r7
	mov.l	r7,@(12,r14)
	mov	r4,r0
	add	#12,r0
	mov.l	@r14,r6
	mov	r13,r5
.L_txt_08C4:
	mov.l	@(12,r14),r2
	mov.l	@r6,r11
	mov	r6,r1
	mov.l	@(4,r14),r7
	add	#12,r1
	mov.l	@r1,r1
	add	r5,r2
	mov.l	@r2,r3
	dmuls.l	r3,r11
	sts	macl,r3
	sts	mach,r7
	xtrct	r7,r3
	mov.l	@(8,r14),r11
	mov	r3,r8
	mov.l	@r2,r2
	dmuls.l	r2,r1
	sts	macl,r2
	sts	mach,r11
	xtrct	r11,r2
	cmp/ge	r2,r3
	bt.s	.L_txt_08FC
	mov.l	r2,@(16,r14)
	mov.l	@r4,r1
	add	r3,r1
	mov.l	r1,@r4
	mov.l	@r0,r1
	bra	.L_txt_0908
	add	r2,r1
.L_txt_08FC:
	mov.l	@r4,r1
	mov.l	@(16,r14),r7
	add	r7,r1
	mov.l	r1,@r4
	mov.l	@r0,r1
	add	r8,r1
.L_txt_0908:
	mov.l	r1,@r0
	add	#4,r6
	add	#1,r9
	cmp/gt	r12,r9
	bf.s	.L_txt_08C4
	add	#12,r5
	add	#1,r10
	cmp/gt	r12,r10
	bf.s	.L_txt_08B4
	add	#4,r4
	add	#20,r14
	mov	r14,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
_L_actsupt_txt_0930:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-72,r15
	mov	r15,r14
	mov	r4,r11
	mov	r5,r8
	mov.l	@(24,r8),r1
	tst	r1,r1
	bt.s	.L_txt_094E
	mov	r6,r10
	mov	r1,r10
.L_txt_094E:
	mov.l	.L_pool_0A50,r9
	mov	r9,r1
	mov.l	@r1+,r2
	mov.l	r2,@(24,r14)
	mov.l	@r1+,r2
	mov.l	r2,@(28,r14)
	mov.l	@r1+,r2
	mov.l	r2,@(32,r14)
	mov.l	@r1+,r2
	mov.l	r2,@(36,r14)
	mov.l	@r1+,r2
	mov.l	r2,@(40,r14)
	mov.l	@r1+,r2
	mov.l	r2,@(44,r14)
	mov.l	@r1+,r2
	mov	r14,r3
	mov.l	r2,@(48,r14)
	mov.l	@r1+,r2
	add	#64,r3
	mov.l	r2,@(52,r14)
	mov.l	@r1+,r2
	mov	r8,r5
	mov.l	r2,@(56,r14)
	mov.l	@r1+,r2
	add	#40,r5
	mov.l	r2,@(60,r14)
	mov.l	@r1+,r2
	mov.l	r2,@r3
	mov	r14,r3
	mov.l	@r1,r1
	add	#68,r3
	mov.l	r1,@r3
	mov.l	.L_pool_0A54,r1
	jsr	@r1
	mov	r9,r4
	mov	r8,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bf	.L_txt_09D6
	mov	r10,r5
	add	#68,r5
	mov.l	.L_pool_0A58,r1
	mov	r9,r6
	jsr	@r1
	mov	r14,r4
	mov	#0,r5
	mov	#2,r4
	mov	r11,r7
	mov	r14,r6
.L_txt_09B4:
	mov.l	@r6,r2
	mov.l	@r7,r1
	cmp/ge	r1,r2
	bt	.L_txt_09BE
	mov.l	r2,@r7
.L_txt_09BE:
	mov	r7,r3
	mov.l	@(12,r6),r2
	add	#12,r3
	mov.l	@r3,r1
	cmp/gt	r1,r2
	bf	.L_txt_09CC
	mov.l	r2,@r3
.L_txt_09CC:
	add	#4,r7
	add	#1,r5
	cmp/gt	r4,r5
	bf.s	.L_txt_09B4
	add	#4,r6
.L_txt_09D6:
	mov.l	@(8,r8),r8
	tst	r8,r8
	bt.s	.L_txt_09F2
	mov.l	@(24,r14),r2
	mov.l	.L_pool_0A5C,r9
	mov	r10,r6
.L_txt_09E2:
	mov	r8,r5
	jsr	@r9
	mov	r11,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_09E2
	mov	r10,r6
	mov.l	@(24,r14),r2
.L_txt_09F2:
	mov.l	.L_pool_0A50,r1
	mov.l	r2,@r1
	mov.l	@(28,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(32,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(36,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(40,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(44,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(48,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(52,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(56,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov.l	@(60,r14),r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r14,r2
	add	#64,r2
	mov.l	@r2,r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r14,r2
	add	#68,r2
	add	#72,r14
	mov.l	@r2,r2
	mov	r14,r15
	mov.l	r2,@(4,r1)
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0A50:
	.long	_L_brbegin_bss_00EC
.L_pool_0A54:
	.long	BrMatrix34PreTransform
.L_pool_0A58:
	.long	_L_actsupt_txt_0888
.L_pool_0A5C:
	.long	_L_actsupt_txt_0930
BrActorToBounds:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov.l	.L_pool_0BA4,r1
	mov.l	@r1+,r2
	mov	r15,r14
	mov.l	r2,@r14
	mov	r14,r2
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
	mov	r5,r8
	mov.l	r1,@(4,r2)
	mov.l	@(24,r8),r6
	tst	r6,r6
	bf.s	.L_txt_0AC8
	mov	r4,r10
	mov.l	.L_pool_0BA8,r1
	bra	.L_txt_0ACA
	mov.l	@r1,r9
.L_txt_0AC8:
	mov	r6,r9
.L_txt_0ACA:
	mov.l	.L_pool_0BA4,r4
	mov.l	.L_pool_0BAC,r1
	jsr	@r1
	nop
	mov	r8,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bf.s	.L_txt_0B1A
	mov	r9,r1
	add	#68,r1
	mov	r9,r2
	mov.l	@r1,r1
	add	#72,r2
	mov.l	r1,@r10
	mov	r10,r1
	mov.l	@r2,r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r9,r2
	add	#76,r2
	mov.l	@r2,r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r9,r2
	add	#80,r2
	mov.l	@r2,r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r9,r2
	add	#84,r2
	mov.l	@r2,r2
	add	#4,r1
	mov.l	r2,@r1
	mov	r9,r2
	add	#88,r2
	mov.l	@r2,r2
	bra	.L_txt_0B2A
	mov.l	r2,@(4,r1)
.L_txt_0B1A:
	mov.l	.L_pool_0BB0,r1
	mov.l	r1,@(8,r10)
	mov.l	r1,@(4,r10)
	mov.l	r1,@r10
	mov.l	.L_pool_0BB4,r1
	mov.l	r1,@(20,r10)
	mov.l	r1,@(16,r10)
	mov.l	r1,@(12,r10)
.L_txt_0B2A:
	mov.l	@(8,r8),r8
	tst	r8,r8
	bt.s	.L_txt_0B46
	mov.l	@r14,r1
	mov.l	.L_pool_0BB8,r11
	mov	r9,r6
.L_txt_0B36:
	mov	r8,r5
	jsr	@r11
	mov	r10,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0B36
	mov	r9,r6
	mov.l	@r14,r1
.L_txt_0B46:
	mov.l	.L_pool_0BA4,r2
	mov.l	r1,@r2
	add	#4,r2
	mov	r14,r1
	add	#4,r1
	mov.l	@r1+,r3
	add	#48,r14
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
	mov	r14,r15
	mov.l	r1,@(4,r2)
	lds.l	@r15+,pr
.L_pool_0B94:
	.long	0x6EF66BF6
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0BA4:
	.long	_L_brbegin_bss_00EC
.L_pool_0BA8:
	.long	_L_brbegin_bss_0AC8
.L_pool_0BAC:
	.long	BrMatrix34Identity
.L_pool_0BB0:
	.long	0x7FFFFFFF
.L_pool_0BB4:
	.long	0x80000000
.L_pool_0BB8:
	.long	_L_actsupt_txt_0930
BrBoundsToMatrix34:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-24,r15
	mov	r15,r14
	mov	r4,r8
	mov	#0,r6
	mov	#2,r0
	mov	r14,r4
	mov	r5,r7
.L_txt_0BD0:
	mov.l	@(12,r7),r2
	add	#1,r6
	mov	r2,r1
	rotl	r1
	movt	r1
	add	r1,r2
	mov.l	@r7+,r1
	shar	r2
	mov	r1,r3
	rotl	r3
	movt	r3
	add	r3,r1
	shar	r1
	add	r1,r2
	mov.l	r2,@r4
	cmp/gt	r0,r6
	bf.s	.L_txt_0BD0
	add	#4,r4
	mov	#0,r6
	mov.l	.L_pool_0C50,r4
	mov	r14,r7
.L_txt_0BFA:
	mov.l	@(12,r5),r2
	mov.l	@r5,r3
	cmp/eq	r3,r2
	bt.s	.L_txt_0C1C
	mov	r2,r1
	rotl	r1
	movt	r1
	add	r1,r2
	shar	r2
	mov	r3,r1
	rotl	r1
	movt	r1
	add	r3,r1
	shar	r1
	sub	r1,r2
	bra	.L_txt_0C1E
	mov.l	r2,@(12,r7)
.L_txt_0C1C:
	mov.l	r4,@(12,r7)
.L_txt_0C1E:
	add	#4,r7
	add	#1,r6
	mov	#2,r1
	cmp/gt	r1,r6
	bf.s	.L_txt_0BFA
	add	#4,r5
	mov.l	@(20,r14),r7
	mov.l	@(16,r14),r6
	mov.l	.L_pool_0C54,r1
	mov.l	@(12,r14),r5
	jsr	@r1
	mov	r8,r4
	mov.l	@(8,r14),r7
	mov.l	@(4,r14),r6
	mov.l	.L_pool_0C58,r1
	mov.l	@r14,r5
	jsr	@r1
	mov	r8,r4
	add	#24,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_0C50:
	.long	0x00010000
.L_pool_0C54:
	.long	BrMatrix34Scale
.L_pool_0C58:
	.long	BrMatrix34PostTranslate

