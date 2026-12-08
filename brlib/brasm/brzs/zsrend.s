! ==========================================================
! Modulo: zsrend.s (Libreria: brzs)
! ==========================================================

	.global	BrFailure
	.global	BrMatrix34Inverse
	.global	BrMatrix34PostTransform
	.global	BrOnScreenCheck
	.global	BrTransformToMatrix34
	.global	BrZsModelRender
	.global	BrZsSceneRender
	.global	BrZsSceneRenderAdd
	.global	BrZsSceneRenderBegin
	.global	BrZsSceneRenderEnd
	.global	BrZsSetRenderBoundsCallback
	.global	Current
	.global	SurfacePerScene
	.global	ZsMaterialUpdate
	.global	_L_brbegin_bss_0034
	.global	_L_brbegin_bss_063C
	.global	_L_brbegin_bss_0ACC
	.global	_L_zsbegin_bss_01F4
	.global	_L_zsrend_txt_0084
	.global	_L_zsrend_txt_018C
	.global	_L_zsrend_txt_03A0
	.global	fw
	.global	slMultiMatrix
	.global	slPopMatrix
	.global	slPushMatrix
	.global	slPutPolygon
	.global	slScale
	.global	slTranslate
	.global	slUnitMatrix

	.section .text
	.align 1
ZsMaterialUpdate:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
BrZsModelRender:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r11
	mov	r5,r8
	mov	r6,r10
	mov.l	@(28,r14),r1
	extu.b	r7,r9
	tst	r1,r1
	bt.s	.L_txt_004A
	mov.l	@(24,r14),r2
	mov	r8,r1
	add	#28,r1
	mov.w	@r1,r0
	and	#32,r0
	tst	r0,r0
	bt.s	.L_txt_004A
	mov	#0,r1
	mov.l	r1,@-r15
	mov.l	r1,@-r15
	mov.l	r2,@-r15
	mov.l	r9,@-r15
	mov.l	@(32,r8),r1
	jsr	@r1
	mov	#0,r7
	bra	.L_txt_0052
	add	#16,r15
.L_txt_004A:
	mov	r8,r4
	mov.l	.L_pool_007C,r0
	jsr	@r0
	add	#40,r4
.L_txt_0052:
	mov.l	.L_pool_0080,r1
	mov.l	@r1,r2
	tst	r2,r2
	bt.s	.L_txt_006C
	mov	#0,r1
	mov.l	r1,@-r15
	mov.l	r1,@-r15
	mov.l	r9,@-r15
	mov	#0,r7
	mov	r10,r6
	mov	r8,r5
	jsr	@r2
	mov	r11,r4
.L_txt_006C:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_007C:
	.long	slPutPolygon
.L_pool_0080:
	.long	_L_zsbegin_bss_01F4
_L_zsrend_txt_0084:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov.l	@(28,r9),r11
	tst	r11,r11
	bf.s	.L_txt_00A2
	extu.b	r7,r13
	mov	r6,r11
.L_txt_00A2:
	mov.l	@(24,r9),r10
	tst	r10,r10
	bf	.L_txt_00AA
	mov	r5,r10
.L_txt_00AA:
	mov	r9,r1
	add	#32,r1
	mov.b	@r1,r1
	extu.b	r1,r1
	tst	r1,r1
	bt	.L_txt_00B8
	mov	r1,r13
.L_txt_00B8:
	mov	r9,r12
	add	#40,r12
	mov.w	@r12,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bf.s	.L_txt_0104
	mov	r9,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bf.s	.L_txt_00E6
	movt	r2
	mov.l	r2,@-r15
	mov	#2,r1
	mov.l	r1,@-r15
	mov.l	.L_pool_0170,r1
	mov	r13,r7
	mov	r11,r6
	mov	r10,r5
	jsr	@r1
	mov	r9,r4
	add	#8,r15
.L_txt_00E6:
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_015C
	mov	r13,r7
	mov.l	.L_pool_0174,r9
.L_txt_00F0:
	mov	r11,r6
	mov	r10,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_00F0
	mov	r13,r7
	bra	.L_txt_015E
	mov	r14,r15
.L_txt_0104:
	mov.l	.L_pool_0178,r0
	jsr	@r0
	nop
	mov.l	.L_pool_017C,r8
	mov.l	.L_pool_0180,r1
	mov	r12,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0184,r1
	jsr	@r1
	mov	r8,r4
	mov	r9,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bf.s	.L_txt_013C
	movt	r2
	mov.l	r2,@-r15
	mov	#2,r1
	mov.l	r1,@-r15
	mov.l	.L_pool_0170,r1
	mov	r13,r7
	mov	r11,r6
	mov	r10,r5
	jsr	@r1
	mov	r9,r4
	add	#8,r15
.L_txt_013C:
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_0156
	mov	r13,r7
	mov.l	.L_pool_0174,r9
.L_txt_0146:
	mov	r11,r6
	mov	r10,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0146
	mov	r13,r7
.L_txt_0156:
	mov.l	.L_pool_0188,r0
	jsr	@r0
	nop
.L_txt_015C:
	mov	r14,r15
.L_txt_015E:
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0170:
	.long	BrZsModelRender
.L_pool_0174:
	.long	_L_zsrend_txt_0084
.L_pool_0178:
	.long	slPushMatrix
.L_pool_017C:
	.long	_L_brbegin_bss_0034
.L_pool_0180:
	.long	BrTransformToMatrix34
.L_pool_0184:
	.long	slMultiMatrix
.L_pool_0188:
	.long	slPopMatrix
_L_zsrend_txt_018C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov.l	@(8,r9),r1
	tst	r1,r1
	bf.s	.L_txt_01B8
	extu.b	r7,r13
	mov	r9,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bt	.L_txt_01B8
	bra	.L_txt_0366
	nop
.L_txt_01B8:
	mov	r9,r1
	add	#32,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#1,r0
	bf	.L_txt_01C8
	bra	.L_txt_0366
	nop
.L_txt_01C8:
	mov.l	@(28,r9),r12
	tst	r12,r12
	bf	.L_txt_01D0
	mov	r6,r12
.L_txt_01D0:
	mov.l	@(24,r9),r11
	tst	r11,r11
	bf	.L_txt_01D8
	mov	r5,r11
.L_txt_01D8:
	tst	r0,r0
	bt	.L_txt_01DE
	mov	r0,r13
.L_txt_01DE:
	mov.l	.L_pool_037C,r8
	mov	r8,r1
	add	#100,r1
	mov.l	@(28,gbr),r0
	mov	r0,r2
	mov.l	r2,@r1
	mov	r9,r10
	add	#40,r10
	mov.w	@r10,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bf.s	.L_txt_02A6
	mov	r9,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#5,r0
	bt.s	.L_txt_023E
	mov	#5,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_0212
	cmp/eq	#1,r0
	bt.s	.L_txt_021C
	mov	r11,r4
	bra	.L_txt_028A
	mov.l	@(8,r9),r8
.L_txt_0212:
	cmp/eq	#6,r0
	bt.s	.L_txt_0258
	mov	r9,r1
	bra	.L_txt_028A
	mov.l	@(8,r9),r8
.L_txt_021C:
	mov.l	.L_pool_0380,r0
	jsr	@r0
	add	#68,r4
	extu.b	r0,r0
	tst	r0,r0
	bt.s	.L_txt_0288
	mov	#1,r1
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov.l	.L_pool_0384,r1
	mov	r13,r7
	mov	r12,r6
	mov	r11,r5
	jsr	@r1
	mov	r9,r4
	bra	.L_txt_0288
	add	#8,r15
.L_txt_023E:
	mov	r9,r1
	add	#92,r1
	mov.l	.L_pool_0380,r0
	jsr	@r0
	mov.l	@r1,r4
	extu.b	r0,r1
	tst	r1,r1
	bf	.L_txt_0252
	bra	.L_txt_0366
	nop
.L_txt_0252:
	mov.l	@(8,r9),r8
	bra	.L_txt_028A
	nop
.L_txt_0258:
	add	#92,r1
	mov.l	.L_pool_0380,r0
	jsr	@r0
	mov.l	@r1,r4
	extu.b	r0,r0
	tst	r0,r0
	bt.s	.L_txt_0366
	cmp/eq	#2,r0
	bf	.L_txt_0288
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_0366
	mov	r13,r7
	mov.l	.L_pool_0388,r9
.L_txt_0274:
	mov	r12,r6
	mov	r11,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0274
	mov	r13,r7
	bra	.L_txt_0368
	mov	r14,r15
.L_txt_0288:
	mov.l	@(8,r9),r8
.L_txt_028A:
	tst	r8,r8
	bt.s	.L_txt_0366
	mov	r13,r7
	mov.l	.L_pool_038C,r9
.L_txt_0292:
	mov	r12,r6
	mov	r11,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0292
	mov	r13,r7
	bra	.L_txt_0368
	mov	r14,r15
.L_txt_02A6:
	mov.l	.L_pool_0390,r0
	jsr	@r0
	add	#52,r8
	mov.l	.L_pool_0394,r1
	mov	r10,r5
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0398,r1
	jsr	@r1
	mov	r8,r4
	mov	r9,r1
	add	#18,r1
	mov.b	@r1,r1
	extu.b	r1,r0
	cmp/eq	#5,r0
	bt.s	.L_txt_0302
	mov	#5,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_02D6
	cmp/eq	#1,r0
	bt.s	.L_txt_02E0
	mov	r11,r4
	bra	.L_txt_0348
	mov.l	@(8,r9),r8
.L_txt_02D6:
	cmp/eq	#6,r0
	bt.s	.L_txt_0316
	mov	r9,r1
	bra	.L_txt_0348
	mov.l	@(8,r9),r8
.L_txt_02E0:
	mov.l	.L_pool_0380,r0
	jsr	@r0
	add	#68,r4
	extu.b	r0,r0
	tst	r0,r0
	bt.s	.L_txt_0346
	mov	#1,r1
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov.l	.L_pool_0384,r1
	mov	r13,r7
	mov	r12,r6
	mov	r11,r5
	jsr	@r1
	mov	r9,r4
	bra	.L_txt_0346
	add	#8,r15
.L_txt_0302:
	mov	r9,r1
	add	#92,r1
	mov.l	.L_pool_0380,r0
	jsr	@r0
	mov.l	@r1,r4
	extu.b	r0,r1
	tst	r1,r1
	bt	.L_txt_0360
	bra	.L_txt_0348
	mov.l	@(8,r9),r8
.L_txt_0316:
	add	#92,r1
	mov.l	.L_pool_0380,r0
	jsr	@r0
	mov.l	@r1,r4
	extu.b	r0,r0
	tst	r0,r0
	bt.s	.L_txt_0360
	cmp/eq	#2,r0
	bf	.L_txt_0346
	mov.l	@(8,r9),r8
	tst	r8,r8
	bt.s	.L_txt_0360
	mov	r13,r7
	mov.l	.L_pool_0388,r9
.L_txt_0332:
	mov	r12,r6
	mov	r11,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0332
	mov	r13,r7
	bra	.L_txt_0360
	nop
.L_txt_0346:
	mov.l	@(8,r9),r8
.L_txt_0348:
	tst	r8,r8
	bt.s	.L_txt_0360
	mov	r13,r7
	mov.l	.L_pool_038C,r9
.L_txt_0350:
	mov	r12,r6
	mov	r11,r5
	jsr	@r9
	mov	r8,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0350
	mov	r13,r7
.L_txt_0360:
	mov.l	.L_pool_039C,r0
	jsr	@r0
	nop
.L_txt_0366:
	mov	r14,r15
.L_txt_0368:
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
.L_pool_037C:
	.long	fw
.L_pool_0380:
	.long	BrOnScreenCheck
.L_pool_0384:
	.long	BrZsModelRender
.L_pool_0388:
	.long	_L_zsrend_txt_0084
.L_pool_038C:
	.long	_L_zsrend_txt_018C
.L_pool_0390:
	.long	slPushMatrix
.L_pool_0394:
	.long	BrTransformToMatrix34
.L_pool_0398:
	.long	slMultiMatrix
.L_pool_039C:
	.long	slPopMatrix
_L_zsrend_txt_03A0:
	mov.w	@r6,r3
	mov.w	@r6+,r13
	add	#97,r2
	and	r6,r0
	add	#32,r3
	exts.w	r6,r14
	add	#32,r4
	exts.b	r6,r9
	div0s	r7,r0
	mov.l	@r7,r15
	mov.b	@r6+,r12
	tst	r6,r0
	mov.w	@r6+,r9
	add	#97,r2
	add	#99,r2
	swap.w	r7,r8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
BrZsSceneRenderBegin:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-96,r15
	mov	r15,r14
	mov	r4,r12
	mov	r5,r11
	mov.w	.L_pool_048C,r13
	add	r14,r13
.L_pool_03E0:
	.long	0xD82CD32D
	mov	#1,r1
	mov	r8,r10
	mov	r8,r9
	mov.l	@r13,r2
	mov	#0,r4
	mov.l	r1,@r3
	shll16	r2
	mov.l	r2,@(48,r8)
	mov.w	.L_pool_048E,r1
	add	r1,r10
	shll16	r6
	mov.l	.L_pool_049C,r2
	add	r2,r6
	mov.l	r6,@r10
	mov.w	.L_pool_0490,r1
	add	r1,r9
	shll16	r7
	add	r2,r7
	mov.l	.L_pool_04A0,r1
	jsr	@r1
	mov.l	r7,@r9
	mov.l	@r9,r5
	mov.l	.L_pool_04A4,r1
	mov.l	@r10,r4
	jsr	@r1
	mov	#0,r6
	mov.l	@(48,r8),r4
	mov.l	.L_pool_04A8,r1
	neg	r4,r5
	jsr	@r1
	mov	r5,r6
	mov	r11,r5
	add	#40,r5
	mov.l	.L_pool_04AC,r1
	jsr	@r1
	mov	r14,r4
	mov.l	@(12,r11),r11
	tst	r11,r11
	bt.s	.L_txt_0454
	mov	r14,r8
	mov.l	.L_pool_04B0,r8
	cmp/eq	r12,r11
.L_txt_0438:
	bt.s	.L_txt_0452
	mov	r11,r5
	add	#40,r5
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt	.L_txt_044A
	jsr	@r8
	mov	r14,r4
.L_txt_044A:
	mov.l	@(12,r11),r11
	tst	r11,r11
	bf.s	.L_txt_0438
	cmp/eq	r12,r11
.L_txt_0452:
	mov	r14,r8
.L_txt_0454:
	add	#48,r8
	mov.l	.L_pool_04B4,r0
	mov	r14,r5
	jsr	@r0
	mov	r8,r4
	mov.l	.L_pool_04B8,r1
	jsr	@r1
	mov	r8,r4
	cmp/eq	r11,r12
	bt	.L_txt_0470
	mov.l	.L_pool_04BC,r4
	mov.l	.L_pool_04C0,r1
	jsr	@r1
	nop
.L_txt_0470:
	mov.l	.L_pool_04C4,r1
	jsr	@r1
	mov	r12,r4
	add	#96,r14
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
.L_pool_048C:
	.short	0x0080
.L_pool_048E:
	.short	0x0634
.L_pool_0490:
	.short	0x0638
	.short	0x0000	! raw: .word 0x0000
.L_pool_0494:
	.long	fw
.L_pool_0498:
	.long	_L_brbegin_bss_063C
.L_pool_049C:
	.long	0x00008000
.L_pool_04A0:
	.long	slUnitMatrix
.L_pool_04A4:
	.long	slTranslate
.L_pool_04A8:
	.long	slScale
.L_pool_04AC:
	.long	BrTransformToMatrix34
.L_pool_04B0:
	.long	BrMatrix34PostTransform
.L_pool_04B4:
	.long	BrMatrix34Inverse
.L_pool_04B8:
	.long	slMultiMatrix
.L_pool_04BC:
	.long	_L_zsrend_txt_03A0
.L_pool_04C0:
	.long	BrFailure
.L_pool_04C4:
	.long	SurfacePerScene
BrZsSceneRenderAdd:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_04E4,r1
	mov.l	@r1,r6
.L_pool_04D0:
	mov	r15,r14
	add	#-4,r1
	mov.l	@r1,r5
	mov.l	.L_pool_04E8,r1
	jsr	@r1
	mov	#0,r7
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_04E4:
	.long	_L_brbegin_bss_0ACC
.L_pool_04E8:
	.long	_L_zsrend_txt_018C
BrZsSceneRenderEnd:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_04FC,r2
	mov	#0,r1
	mov.l	r1,@r2
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_04FC:
	.long	_L_brbegin_bss_063C
BrZsSceneRender:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	exts.w	r6,r6
	mov.l	@(12,r14),r1
	extu.w	r1,r1
.L_pool_0510:
	.long	0x2F16D107
	jsr	@r1
	exts.w	r7,r7
	mov.l	.L_pool_0534,r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_0538,r1
	jsr	@r1
	nop
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0530:
	.long	BrZsSceneRenderBegin
.L_pool_0534:
	.long	BrZsSceneRenderAdd
.L_pool_0538:
	.long	BrZsSceneRenderEnd
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
BrZsSetRenderBoundsCallback:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_0558,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0558:
	.long	_L_zsbegin_bss_01F4

	.section .data
	.align 2
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x6F
	.byte	0x6E
	.byte	0x73
	.byte	0x63
	.byte	0x72
	.byte	0x73
	.byte	0x68
	.byte	0x32
	.byte	0x2E
	.byte	0x73
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x35
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x30
	.byte	0x39
	.byte	0x2F
	.byte	0x32
	.byte	0x37
	.byte	0x20
	.byte	0x31
	.byte	0x36
	.byte	0x3A
	.byte	0x32
	.byte	0x38
	.byte	0x3A
	.byte	0x32
	.byte	0x36
	.byte	0x20
	.byte	0x70
	.byte	0x68
	.byte	0x69
	.byte	0x6C
	.byte	0x69
	.byte	0x70
	.byte	0x20
	.byte	0x45
	.byte	0x78
	.byte	0x70
	.byte	0x20
	.byte	0x24
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00

	.section .bss
	.align 2
Current:
	.space	12

