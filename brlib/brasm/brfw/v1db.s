! ==========================================================
! Modulo: v1db.s (Libreria: brfw)
! ==========================================================

	.global	BrActorToRoot
	.global	BrFailure
	.global	BrFixedSqrt
	.global	BrLightDisable
	.global	BrLightEnable
	.global	BrModelUpdate
	.global	BrResAllocate
	.global	BrResFree
	.global	SurfacePerScene
	.global	_BrDefaultMaterial
	.global	_L_brbegin_bss_0030
	.global	_L_brbegin_bss_0068
	.global	_L_brbegin_bss_0608
	.global	_L_fxdmath_txt_010C
	.global	_L_v1db_dat_008E
	.global	_L_v1db_dat_0090
	.global	_L_v1db_dat_0094
	.global	_L_v1db_txt_00D8
	.global	_L_v1db_txt_0164
	.global	_L_v1db_txt_01C4
	.global	_L_v1db_txt_024C
	.global	_L_v1db_txt_0250
	.global	_L_v1db_txt_0254
	.global	_L_v1db_txt_025C
	.global	_L_v1db_txt_0524
	.global	__addsf3
	.global	__divdf3
	.global	__divsf3
	.global	__extendsfdf2
	.global	__fixsfsi
	.global	__floatsisf
	.global	__mulsf3
	.global	__nesf2
	.global	__subsf3
	.global	__truncdfsf2
	.global	slLight
	.global	sqrt

	.section .text
	.align 1
SurfacePerScene:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-88,r15
	mov	r15,r14
	mov	r4,r10
	mov	#0,r8
	mov.l	.L_pool_00C8,r9
	mov	r8,r0
.L_txt_001C:
	shll2	r0
	mov.l	.L_pool_00CC,r1
	mov.l	@(r0,r1),r4
	tst	r4,r4
	bt.s	.L_txt_00AA
	mov	r14,r6
	add	#24,r6
	mov.l	.L_pool_00D0,r2
	jsr	@r2
	mov	r10,r5
	tst	r0,r0
	bt.s	.L_txt_00AA
	mov.l	@(48,r14),r1
	mov.l	r1,@(12,r14)
	mov.l	@(52,r14),r1
	mov.l	r1,@(16,r14)
	mov.l	@(56,r14),r1
	mov.l	r1,@(20,r14)
	mov.l	@(12,r14),r1
	mov	#84,r3
	mov.l	@r9,r7
	add	r14,r3
	mov.l	@r3,r3
	mov	#-1,r12
	shll8	r12
	mov.l	r7,@r12
	swap.w	r1,r3
	exts.w	r3,r3
	mov.l	r3,@(16,r12)
	shll16	r1
	mov.l	r1,@(20,r12)
	mov.l	@(20,r12),r1
	neg	r1,r1
	mov.l	r1,@r14
	mov.l	@(16,r14),r1
	mov	#72,r7
	mov.l	@r9,r11
	add	r14,r7
	mov.l	@r7,r7
	mov	#-1,r7
	shll8	r7
	mov.l	r11,@r7
	swap.w	r1,r13
	exts.w	r13,r13
	mov.l	r13,@(16,r7)
	shll16	r1
	mov.l	r1,@(20,r7)
	mov.l	@(20,r7),r1
	mov.l	r1,@(4,r14)
	mov	#76,r11
	mov.l	@(20,r14),r1
	add	r14,r11
	mov.l	@r11,r3
	mov	r14,r4
	mov.l	@r9,r2
	mov	#80,r11
	add	r14,r11
	mov.l	@r11,r11
	mov	#-1,r11
	shll8	r11
	mov.l	r2,@r11
	swap.w	r1,r3
	exts.w	r3,r3
	mov.l	r3,@(16,r11)
	shll16	r1
	mov.l	r1,@(20,r11)
	mov.l	@(20,r11),r1
	mov.l	r1,@(8,r14)
	mov.l	.L_pool_00D4,r1
	jsr	@r1
	nop
.L_txt_00AA:
	add	#1,r8
	tst	r8,r8
	bt.s	.L_txt_001C
	mov	r8,r0
	add	#88,r14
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
.L_pool_00C8:
	.long	_L_brbegin_bss_0030
.L_pool_00CC:
	.long	_L_brbegin_bss_0608
.L_pool_00D0:
	.long	BrActorToRoot
.L_pool_00D4:
	.long	slLight
_L_v1db_txt_00D8:
	add	#111,r4
	mov.b	@r2,r15
	mov.w	@r6,r13
	swap.w	r7,r14
	mov.w	r6,@-r0
	mov.w	@r6,r14
	extu.b	r6,r2
	mov.b	@r6+,r5
	cmp/str	r6,r0
	not	r6,r9
	mov.b	@r7+,r8
	add	#0,r3
BrLightEnable:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	#0,r3
	mov.l	.L_pool_0130,r2
.L_txt_00FA:
	mov.l	@r2,r1
	cmp/eq	r4,r1
	bt.s	.L_txt_0126
	add	#1,r3
	cmp/pl	r3
	bf.s	.L_txt_00FA
	add	#4,r2
	mov	#0,r3
	mov.l	.L_pool_0130,r2
.L_txt_010C:
	mov.l	@r2,r1
	tst	r1,r1
	bf.s	.L_txt_0118
	add	#1,r3
	bra	.L_txt_0126
	mov.l	r4,@r2
.L_txt_0118:
	cmp/pl	r3
	bf.s	.L_txt_010C
	add	#4,r2
	mov.l	.L_pool_0134,r4
	mov.l	.L_pool_0138,r1
	jsr	@r1
	nop
.L_txt_0126:
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0130:
	.long	_L_brbegin_bss_0608
.L_pool_0134:
	.long	_L_v1db_txt_00D8
.L_pool_0138:
	.long	BrFailure
BrLightDisable:
	mov.l	r14,@-r15
	mov	r15,r14
	mov	#0,r3
	mov	#0,r7
	mov.l	.L_pool_0160,r2
.L_txt_0146:
	mov.l	@r2,r1
	cmp/eq	r4,r1
	bf.s	.L_txt_0152
	add	#1,r3
	bra	.L_txt_0158
	mov.l	r7,@r2
.L_txt_0152:
	cmp/pl	r3
	bf.s	.L_txt_0146
	add	#4,r2
.L_txt_0158:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0160:
	.long	_L_brbegin_bss_0608
_L_v1db_txt_0164:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	#0,r4
	mov	r8,r1
	add	#12,r1
	mov.w	@r1,r1
	mov	#0,r7
	extu.w	r1,r1
	cmp/ge	r1,r4
	bt.s	.L_txt_01A8
	mov.l	@(4,r8),r3
.L_txt_0182:
	mov.l	@r3,r2
	mov.l	@(4,r3),r5
	mov.l	@(8,r3),r9
	dmuls.l	r2,r2
	mov.l	r5,@-r15
	mov.l	r9,@-r15
	mov	r15,r2
	mac.l	@r2+,@r15+
	mac.l	@r2+,@r15+
	sts	macl,r2
	sts	mach,r6
	xtrct	r6,r2
	cmp/gt	r4,r2
	bf	.L_txt_01A0
	mov	r2,r4
.L_txt_01A0:
	add	#1,r7
	cmp/ge	r1,r7
	bf.s	.L_txt_0182
	add	#32,r3
.L_txt_01A8:
	mov.l	.L_pool_01C0,r0
	jsr	@r0
	nop
	mov	r8,r1
	add	#64,r1
	mov.l	r0,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_01C0:
	.long	BrFixedSqrt
_L_v1db_txt_01C4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	mov	r15,r14
	mov	#0,r6
	mov	#2,r5
	mov	r4,r7
.L_txt_01D2:
	mov	r6,r0
	shll2	r0
	mov	r7,r3
	add	#68,r3
	mov	r7,r2
	add	#80,r2
	add	#4,r7
	mov.l	@(4,r4),r1
	add	#1,r6
	mov.l	@(r0,r1),r1
	cmp/gt	r5,r6
	mov.l	r1,@r2
	bf.s	.L_txt_01D2
	mov.l	r1,@r3
	mov.l	@(4,r4),r1
	mov	r1,r8
	mov	r4,r1
	add	#12,r1
	mov.w	@r1,r1
	movt	r0
	extu.w	r1,r1
	cmp/ge	r1,r0
	bt.s	.L_txt_0240
	add	#32,r8
	mov	#2,r9
.L_txt_0204:
	mov	#0,r6
	mov	r8,r5
	mov	r4,r7
.L_txt_020A:
	mov	r7,r3
	mov.l	@r5,r2
	add	#80,r3
	mov.l	@r3,r1
	cmp/gt	r1,r2
	bf	.L_txt_0218
	mov.l	r2,@r3
.L_txt_0218:
	mov	r7,r3
	mov.l	@r5,r2
	add	#68,r3
	mov.l	@r3,r1
	cmp/ge	r1,r2
	bt	.L_txt_0226
	mov.l	r2,@r3
.L_txt_0226:
	add	#4,r5
	add	#1,r6
	cmp/gt	r9,r6
	bf.s	.L_txt_020A
	add	#4,r7
	add	#1,r0
	mov	r4,r1
	add	#12,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	cmp/ge	r1,r0
	bf.s	.L_txt_0204
	add	#32,r8
.L_txt_0240:
	mov	r14,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
_L_v1db_txt_024C:
	.short	0x4780	! raw: .word 0x4780
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_v1db_txt_0250:
	.long	0x00000000
_L_v1db_txt_0254:
	cmp/eq	r15,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
_L_v1db_txt_025C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-80,r15
	mov	r15,r14
	mov.l	r4,@(24,r14)
	mov.l	r5,@(28,r14)
	mov.l	@r6,r4
	mov	#68,r3
	mov.l	@r5,r1
	add	r14,r3
	mov.l	@(28,r14),r2
	sub	r1,r4
	mov.l	r4,@r14
	mov.l	@(4,r6),r8
	mov	#68,r9
	mov.l	@(4,r2),r1
	add	r14,r9
	sub	r1,r8
	mov.l	r8,@(4,r14)
	mov.l	@(8,r6),r6
	mov	#68,r11
	mov.l	r6,@r3
	mov.l	@(8,r2),r1
	mov.l	@r9,r10
	add	r14,r11
	sub	r1,r10
	mov.l	r10,@r9
	mov.l	@r11,r11
	mov.l	r11,@(8,r14)
	mov.l	@r7,r1
	mov	#76,r12
	add	r14,r12
	mov	#72,r9
	add	r14,r9
	mov.l	@r2,r13
	mov	#72,r11
	mov.l	r13,@r12
	mov	#76,r2
	add	r14,r2
	mov.l	@r2,r2
	add	r14,r11
	mov.l	@(28,r14),r3
	sub	r2,r1
	mov.l	r1,@(12,r14)
	mov.l	@(4,r3),r1
	mov	#64,r12
	mov.l	@(4,r7),r10
	add	r14,r12
	sub	r1,r10
	mov.l	r10,@r9
	mov.l	@r11,r11
	mov	#64,r13
	mov.l	r11,@(16,r14)
	mov.l	@(8,r7),r7
	add	r14,r13
	mov.l	r7,@r12
	mov.l	@(8,r3),r1
	mov.l	@r13,r2
	sub	r1,r2
	mov.l	r2,@r13
	mov	#64,r3
	add	r14,r3
	mov.l	@r3,r3
	mov.l	.L_pool_04E8,r9
	jsr	@r9
	mov.l	r3,@(20,r14)
	mov.l	.L_pool_04EC,r1
	mov	r0,r4
	mov.l	.L_pool_04F0,r10
	jsr	@r10
	mov.l	@r1,r5
	mov.l	r0,@(32,r14)
	jsr	@r9
	mov	r8,r4
	mov.l	.L_pool_04EC,r11
	mov.l	@r11,r5
	jsr	@r10
	mov	r0,r4
	mov.l	r0,@(36,r14)
	mov	#68,r12
	add	r14,r12
	jsr	@r9
	mov.l	@r12,r4
	mov.l	@r11,r5
	jsr	@r10
	mov	r0,r4
	mov.l	@(12,r14),r4
	jsr	@r9
	mov.l	r0,@(40,r14)
	mov.l	@r11,r5
.L_pool_031C:
	.long	0x4A0B6403
	mov.l	r0,@(44,r14)
	mov	#72,r13
	add	r14,r13
	jsr	@r9
	mov.l	@r13,r4
	mov.l	@r11,r5
	jsr	@r10
	mov	r0,r4
	mov.l	r0,@(48,r14)
	mov	#64,r2
	add	r14,r2
	jsr	@r9
	mov.l	@r2,r4
	mov.l	@r11,r5
	jsr	@r10
	mov	r0,r4
	mov	#64,r3
	add	r14,r3
	mov.l	r0,@r3
	mov	#64,r9
	add	r14,r9
	mov.l	@r9,r5
	mov.l	.L_pool_04F4,r10
	jsr	@r10
	mov.l	@(36,r14),r4
	mov	#68,r11
	add	r14,r11
	mov.l	r0,@r11
	mov.l	@(48,r14),r5
	jsr	@r10
	mov.l	@(40,r14),r4
	mov.l	.L_pool_04F8,r8
	mov	#68,r12
	add	r14,r12
	mov.l	@r12,r4
	jsr	@r8
	mov	r0,r5
	mov.l	@(44,r14),r5
	mov.l	@(40,r14),r4
	jsr	@r10
	mov.l	r0,@(56,r14)
	mov	#68,r13
	add	r14,r13
	mov.l	r0,@r13
	mov	#64,r2
	add	r14,r2
	mov.l	@r2,r5
	jsr	@r10
	mov.l	@(32,r14),r4
	mov	#68,r3
	add	r14,r3
.L_pool_0386:
	.short	0x6432
	jsr	@r8
	mov	r0,r5
	mov	#64,r9
	add	r14,r9
	mov.l	r0,@r9
	mov.l	@(48,r14),r5
	jsr	@r10
	mov.l	@(32,r14),r4
	mov	#68,r10
	add	r14,r10
	mov.l	r0,@r10
	mov.l	@(44,r14),r5
	mov.l	.L_pool_04F4,r11
	jsr	@r11
	mov.l	@(36,r14),r4
	mov	#68,r12
	add	r14,r12
	mov.l	@r12,r4
	jsr	@r8
	mov	r0,r5
	mov.l	r0,@(60,r14)
	mov.l	@(56,r14),r5
	jsr	@r11
	mov.l	@(56,r14),r4
	mov	#68,r13
	add	r14,r13
	mov.l	r0,@r13
	mov	#64,r2
	add	r14,r2
	mov	#64,r3
	mov.l	@r2,r5
	add	r14,r3
	jsr	@r11
	mov.l	@r3,r4
	mov.l	.L_pool_04FC,r8
	mov	#68,r9
	add	r14,r9
	mov.l	@r9,r4
	jsr	@r8
	mov	r0,r5
	mov	#68,r10
	add	r14,r10
	mov.l	r0,@r10
	mov.l	@(60,r14),r5
	jsr	@r11
	mov.l	@(60,r14),r4
	mov	#68,r11
	add	r14,r11
	mov.l	@r11,r4
	jsr	@r8
	mov	r0,r5
	mov.l	.L_pool_0500,r12
	jsr	@r12
	mov	r0,r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_0504,r1
	jsr	@r1
	nop
	mov	r0,r4
	mov.l	.L_pool_0508,r13
	jsr	@r13
	mov	r1,r5
	mov	r0,r8
	mov.l	.L_pool_050C,r1
	mov.l	.L_pool_0510,r0
	mov.l	@r1,r5
	jsr	@r0
	mov	r8,r4
	tst	r0,r0
	bt.s	.L_txt_0490
	mov.l	@(24,r14),r10
	jsr	@r12
	mov	r8,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_0514,r1
	mov.l	@r1,r4
	mov.l	@(4,r1),r5
	mov.l	.L_pool_0518,r1
	jsr	@r1
	mov	#64,r9
	mov	r0,r4
	jsr	@r13
	mov	r1,r5
	mov	r0,r8
	mov	r8,r5
	mov.l	.L_pool_04F4,r2
	jsr	@r2
	mov.l	@(56,r14),r4
	mov	#68,r3
	add	r14,r3
	mov.l	r0,@r3
	mov	r8,r5
	add	r14,r9
	mov.l	.L_pool_04F4,r10
	jsr	@r10
	mov.l	@r9,r4
	mov	#64,r11
	add	r14,r11
	mov.l	r0,@r11
	mov.l	@(60,r14),r4
	jsr	@r10
	mov	r8,r5
	mov.l	r0,@(60,r14)
	mov.l	.L_pool_04EC,r12
	mov	#68,r13
	mov.l	@r12,r5
	add	r14,r13
.L_txt_0462:
	jsr	@r10
	mov.l	@r13,r4
	mov.l	.L_pool_051C,r8
	jsr	@r8
	mov	r0,r4
	mov.l	@(24,r14),r2
	mov	#64,r3
	mov.l	r0,@r2
.L_txt_0472:
	mov.l	@r12,r5
	add	r14,r3
	jsr	@r10
	mov.l	@r3,r4
	jsr	@r8
	mov	r0,r4
	mov.l	@(24,r14),r9
	mov.l	@(60,r14),r4
	mov.l	r0,@(4,r9)
	jsr	@r10
	mov.l	@r12,r5
	jsr	@r8
	mov	r0,r4
	bra	.L_txt_049A
	mov.l	r0,@(8,r9)
.L_txt_0490:
	mov	#0,r1
	mov.l	r1,@r10
	mov.l	r1,@(4,r10)
	mov.l	.L_pool_0520,r1
	mov.l	r1,@(8,r10)
.L_txt_049A:
	mov.l	@(24,r14),r11
	mov.l	@(52,r14),r9
	mov.l	@r11,r1
	mov.l	@(28,r14),r11
	mov.l	@r11,r12
	mov.l	@(24,r14),r11
	mov.l	@(4,r11),r13
	mov.l	@(28,r14),r11
	mov.l	@(4,r11),r2
	mov.l	@(24,r14),r11
	mov.l	@(8,r11),r3
	mov	#112,r10
	mov.l	@(28,r14),r11
	add	r14,r10
	mov.l	@(8,r11),r11
	dmuls.l	r1,r12
	mov.l	r13,@-r15
	mov.l	r2,@-r15
	mov.l	r3,@-r15
	mov.l	r11,@-r15
	mac.l	@r15+,@r15+
	mac.l	@r15+,@r15+
	sts	macl,r1
	sts	mach,r9
	xtrct	r9,r1
	mov.l	@r10,r11
	mov.l	r1,@r11
	add	#80,r14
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
.L_pool_04E8:
	.long	__floatsisf
.L_pool_04EC:
	.long	_L_v1db_txt_024C
.L_pool_04F0:
	.long	__divsf3
.L_pool_04F4:
	.long	__mulsf3
.L_pool_04F8:
	.long	__subsf3
.L_pool_04FC:
	.long	__addsf3
.L_pool_0500:
	.long	__extendsfdf2
.L_pool_0504:
	.long	sqrt
.L_pool_0508:
	.long	__truncdfsf2
.L_pool_050C:
	.long	_L_v1db_txt_0250
.L_pool_0510:
	.long	__nesf2
.L_pool_0514:
	.long	_L_v1db_txt_0254
.L_pool_0518:
	.long	__divdf3
.L_pool_051C:
	.long	__fixsfsi
.L_pool_0520:
	.long	0x00010000
_L_v1db_txt_0524:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	@(28,r14),r1
	mov	r6,r2
	mov.l	@(16,r2),r4
	tst	r4,r4
	bf.s	.L_txt_0544
	extu.b	r1,r13
	mov	r7,r4
.L_txt_0544:
	mov.l	@(20,r4),r6
	mov.w	.L_pool_0636,r1
	and	r6,r1
	tst	r1,r1
	bt.s	.L_txt_0552
	mov	#0,r12
	mov	#1,r12
.L_txt_0552:
	mov	r2,r1
	add	#25,r1
	mov.b	@r1,r1
	extu.b	r1,r1
	tst	r1,r1
	bf.s	.L_txt_0568
	mov	r1,r0
	mov.l	.L_pool_0638,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	mov	r1,r0
.L_txt_0568:
	cmp/eq	#4,r0
	bf	.L_txt_056E
	mov	#3,r10
.L_txt_056E:
	mov	r1,r0
	cmp/eq	#1,r0
	bf	.L_txt_0578
	movt	r10
	mov	r1,r0
.L_txt_0578:
	cmp/eq	#2,r0
	bf	.L_txt_057E
	mov	#2,r10
.L_txt_057E:
	mov.l	.L_pool_063C,r1
	and	r6,r1
	tst	r1,r1
	bt.s	.L_txt_05A6
	mov	r2,r1
	add	#22,r1
	mov.w	@r1,r2
	mov	r5,r1
	add	#60,r1
	mov.w	@r1,r1
	extu.w	r2,r2
	extu.w	r1,r1
	add	r1,r2
	mov	r4,r1
	add	#56,r1
	mov.w	@r1,r1
	mov	r2,r11
	extu.w	r1,r1
	bra	.L_txt_05A8
	add	r1,r11
.L_txt_05A6:
	mov	#0,r11
.L_txt_05A8:
	mov.l	.L_pool_063C,r1
	and	r6,r1
	tst	r1,r1
	bt.s	.L_txt_0640
	mov	r4,r1
	add	#58,r1
	mov.w	@r1,r1
	extu.w	r1,r2
	mov	#40,r1
	cmp/hi	r1,r2
	bt.s	.L_txt_066C
	mov	r2,r1
	add	r1,r1
	mova	.L_pool_05CC,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
.L_pool_05CC:
	.short	0x0060	! raw: .word 0x0060
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	mov.l	r5,@(r0,r0)
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x0060	! raw: .word 0x0060
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x0060	! raw: .word 0x0060
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x0060	! raw: .word 0x0060
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x00A0	! raw: .word 0x00a0
	stc	r5_bank,r0
	bra	.L_txt_066C
	mov	#0,r9
	mov.l	@(60,r4),r1
	mov	r1,r9
	shlr2	r9
	bra	.L_txt_066C
	shlr	r9
	mov	r4,r1
	add	#64,r1
	mov.w	@r1,r1
	bra	.L_txt_066C
	extu.w	r1,r9
.L_pool_0636:
	.short	0x1000
.L_pool_0638:
	.long	_L_brbegin_bss_0068
.L_pool_063C:
	.long	0x02000000
.L_txt_0640:
	mov.l	@(4,r4),r1
	mov.w	.L_pool_06F0,r3
	mov	r1,r7
	shlr16	r7
	shlr	r7
	shlr2	r7
	mov	r1,r2
	shlr2	r2
	shlr2	r2
	shlr2	r2
	and	r3,r2
	or	r2,r7
	shll2	r1
	shll2	r1
	add	r1,r1
	shll2	r1
	mov.w	.L_pool_06F2,r2
	and	r2,r1
	or	r1,r7
	mov.l	.L_pool_06FC,r1
	mov	r7,r9
	or	r1,r9
.L_txt_066C:
	mov	#4,r2
	and	r6,r2
	tst	r2,r2
	mov	r4,r1
	add	#58,r1
	mov.w	@r1,r1
	extu.w	r1,r3
	mov.l	.L_pool_0700,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_0686
	mov.w	.L_pool_06F4,r1
	or	r1,r3
.L_txt_0686:
	mov.l	.L_pool_0704,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_0692
	mov.w	.L_pool_06F6,r1
	or	r1,r3
.L_txt_0692:
	mov.l	.L_pool_0708,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_069E
	mov.w	.L_pool_06F8,r1
	or	r1,r3
.L_txt_069E:
	mov.l	.L_pool_070C,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_06AA
	mov.w	.L_pool_06FA,r0
	or	r0,r3
.L_txt_06AA:
	mov.l	.L_pool_0710,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_06B6
	mov	#64,r0
	or	r0,r3
.L_txt_06B6:
	mov.l	.L_pool_06FC,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_06C2
	mov	#1,r0
	or	r0,r3
.L_txt_06C2:
	mov.l	.L_pool_0714,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_06CE
	mov	#2,r0
	or	r0,r3
.L_txt_06CE:
	mov.l	.L_pool_0718,r1
	and	r6,r1
	tst	r1,r1
	bt	.L_txt_06DA
	mov	#3,r0
	or	r0,r3
.L_txt_06DA:
	tst	r2,r2
	bt.s	.L_txt_06E2
	mov	#4,r0
	or	r0,r3
.L_txt_06E2:
	mov	r13,r0
	cmp/eq	#3,r0
	bf.s	.L_txt_0720
	mov	#1,r1
	mov.l	.L_pool_071C,r5
	bra	.L_txt_072E
	nop
.L_pool_06F0:
	.short	0x03E0
.L_pool_06F2:
	.short	0x7C00
.L_pool_06F4:
	.short	0x0400
.L_pool_06F6:
	.short	0x0600
.L_pool_06F8:
	.short	0x0100
.L_pool_06FA:
	.short	0x0080
.L_pool_06FC:
	.long	0x00008000
.L_pool_0700:
	.long	0x00100000
.L_pool_0704:
	.long	0x00200000
.L_pool_0708:
	.long	0x00010000
.L_pool_070C:
	.long	0x04000000
.L_pool_0710:
	.long	0x00020000
.L_pool_0714:
	.long	0x00040000
.L_pool_0718:
	.long	0x00080000
.L_pool_071C:
	.long	0xC0000005
.L_txt_0720:
	mov.l	.L_pool_07A8,r1
	and	r6,r1
	tst	r1,r1
	mov.l	.L_pool_07AC,r5
	bt.s	.L_txt_072E
	mov	#1,r1
	mov.l	.L_pool_07B0,r5
.L_txt_072E:
	and	r6,r1
	tst	r1,r1
	bt.s	.L_txt_0738
	mov	#0,r7
	mov	#8,r7
.L_txt_0738:
	mov.l	.L_pool_07A8,r1
	and	r6,r1
	tst	r1,r1
	bt.s	.L_txt_0744
	mov	#4,r0
	or	r0,r7
.L_txt_0744:
	mov	r4,r1
	add	#58,r1
	mov.w	@r1,r1
	extu.w	r1,r0
	cmp/eq	#40,r0
	bt.s	.L_txt_0754
	mov	#32,r0
	or	r0,r7
.L_txt_0754:
	mov.b	r12,@r8
	mov	r8,r2
	add	#1,r2
	mov	r5,r1
	shlr16	r1
	mov	#28,r0
	and	r0,r1
	or	r10,r1
	or	r7,r1
	mov.b	r1,@r2
	mov	r8,r1
	add	#2,r1
	mov.w	r11,@r1
	mov	r8,r2
	add	#4,r2
	mov	r5,r1
	shlr16	r1
	shlr8	r1
	or	r3,r1
	mov.w	r1,@r2
	mov	r8,r1
	add	#6,r1
	mov.w	r9,@r1
	mov	r8,r1
	add	#8,r1
	mov	#0,r0
	mov.w	r0,@r1
	mov	r8,r1
	add	#10,r1
	mov	#63,r2
	and	r5,r2
	mov.w	r2,@r1
	mov	r14,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_07A8:
	.long	0x02000000
.L_pool_07AC:
	.long	0xC0000004
.L_pool_07B0:
	.long	0x00040002
BrModelUpdate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-48,r15
	mov	r15,r14
	mov	r4,r12
	mov.l	r5,@(8,r14)
	extu.b	r6,r6
	mov.l	r6,@(12,r14)
	extu.w	r7,r7
	mov	r12,r1
	add	#28,r1
	mov.w	@r1,r0
	and	#64,r0
	tst	r0,r0
	bt.s	.L_txt_07E4
	mov.l	r7,@(16,r14)
	bra	.L_txt_0A4C
	nop
.L_txt_07E4:
	mov	r12,r8
	add	#16,r8
	mov.l	@r8,r1
	tst	r1,r1
	bf	.L_txt_07FC
	mov.l	@(20,r12),r1
	tst	r1,r1
	bf	.L_txt_07FC
	mov.l	@(24,r12),r1
	tst	r1,r1
	bt.s	.L_txt_080A
	mov	r12,r3
.L_txt_07FC:
	mov.w	.L_pool_0808,r1
	add	r12,r1
	mov.l	@r1,r0
	or	#8,r0
	bra	.L_txt_0816
	mov.l	r0,@r1
.L_pool_0808:
	.short	0x0080
.L_txt_080A:
	mov.w	.L_pool_0986,r1
	add	r1,r3
	mov.l	@r3,r1
	mov	#-9,r2
	and	r2,r1
	mov.l	r1,@r3
.L_txt_0816:
	mov	r12,r3
	mov	r12,r1
	add	#12,r1
	mov.w	@r1,r1
	add	#40,r3
	extu.w	r1,r9
	mov	r12,r1
	add	#14,r1
	mov.w	@r1,r1
	mov.l	r3,@(24,r14)
	extu.w	r1,r1
	mov.l	r1,@(20,r14)
	mov.l	@(16,r14),r1
	mov	#64,r13
	and	r13,r1
	tst	r1,r1
	bt	.L_txt_08AC
	mov.l	r9,@(44,r12)
	mov.l	@r3,r4
	tst	r4,r4
	bt.s	.L_txt_0848
	mov.l	@(4,r12),r11
	mov.l	.L_pool_0988,r1
	jsr	@r1
	nop
.L_txt_0848:
	mov	#12,r1
	mov.l	.L_pool_098C,r0
	mov	#11,r6
	mulu	r1,r9
	mov	r12,r4
	jsr	@r0
	sts	macl,r5
	mov.l	@(24,r14),r3
	mov	r0,r4
	mov	#0,r5
	mov	#0,r6
	cmp/hs	r9,r5
	bt.s	.L_txt_08AC
	mov.l	r0,@r3
.L_txt_0864:
	mov	r6,r2
	mov	r2,r1
	add	#1,r1
	extu.w	r1,r6
	mov	r2,r0
	mov.l	@r11,r1
	shll2	r0
	mov.l	@r8,r2
	mov	r6,r7
	sub	r2,r1
	mov.l	r1,@(r0,r4)
	mov	r7,r1
	add	#1,r1
	extu.w	r1,r6
	mov	r6,r3
	mov.l	@(4,r11),r1
	mov	r7,r0
	mov.l	@(4,r8),r2
	shll2	r0
	sub	r2,r1
	mov.l	r1,@(r0,r4)
	mov	r3,r1
	add	#1,r1
	extu.w	r1,r6
	mov.l	@(8,r11),r1
	mov	r3,r0
	mov.l	@(8,r8),r2
	shll2	r0
	sub	r2,r1
	mov.l	r1,@(r0,r4)
	mov	r5,r1
	add	#1,r1
	extu.w	r1,r5
	cmp/hs	r9,r5
	bf.s	.L_txt_0864
	add	#32,r11
.L_txt_08AC:
	mov.l	@(16,r14),r1
	mov.w	.L_pool_0986,r13
	and	r13,r1
	tst	r1,r1
	bf	.L_txt_08BA
	bra	.L_txt_09CA
	nop
.L_txt_08BA:
	mov.l	@(8,r12),r9
	mov.l	@(4,r12),r11
	mov.l	@(24,r14),r3
	mov.l	@(20,r14),r13
	mov.l	@(8,r3),r4
	tst	r4,r4
	bt.s	.L_txt_08D0
	mov.l	r13,@(12,r3)
	mov.l	.L_pool_0988,r1
	jsr	@r1
	nop
.L_txt_08D0:
	mov	#20,r1
	mov	#22,r3
	add	r14,r3
	mov.l	.L_pool_098C,r0
	mov.w	@r3,r3
	mov	#12,r6
	mulu	r1,r3
	mov	r12,r4
	jsr	@r0
	sts	macl,r5
	mov	r0,r8
	mov.l	@(24,r14),r13
	mov	#0,r10
	mov.l	@(20,r14),r3
	cmp/hs	r3,r10
	bt.s	.L_txt_09CA
	mov.l	r0,@(8,r13)
	mov	r9,r13
	add	#30,r13
	mov.l	r13,@(28,r14)
	mov	r9,r3
	add	#28,r3
	mov.l	r3,@(44,r14)
.L_txt_08FE:
	mov	r9,r13
	add	#26,r13
	mov.l	r13,@(40,r14)
.L_txt_0904:
	mov	#0,r5
.L_txt_0906:
	mov	r5,r0
	add	r0,r0
	mov	r0,r1
	add	r8,r1
	add	#12,r1
	mov.w	@(r0,r9),r2
	mov	#3,r3
	mov.w	r2,@r1
	mov	r5,r1
	add	#1,r1
	extu.w	r1,r5
	cmp/hi	r3,r5
	bf.s	.L_txt_0906
	mov.w	r2,@(r0,r14)
	mov.l	@(16,r14),r1
	mov	#1,r13
	and	r13,r1
	tst	r1,r1
	bt.s	.L_txt_09A8
	mov	r14,r1
	add	#4,r1
	mov.w	@r1,r1
	mov	#32,r3
	extu.w	r1,r1
	mul.l	r3,r1
	mov	r11,r7
	sts	macl,r1
	add	r1,r7
	mov	r14,r1
	add	#2,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	mul.l	r3,r1
	mov	r11,r6
	sts	macl,r1
	add	r1,r6
	mov.w	@r14,r1
	extu.w	r1,r1
	mul.l	r3,r1
	mov	r11,r5
	sts	macl,r1
	add	r1,r5
	mov	r9,r1
	add	#32,r1
	mov.l	r1,@-r15
	mov.l	.L_pool_0990,r1
	jsr	@r1
	mov	r8,r4
	mov.l	@r8,r1
	mov.l	@(40,r14),r13
	mov	r1,r2
.L_pool_096C:
	.long	0x42040229
	add	r2,r1
	shar	r1
	mov.w	r1,@r13
	mov.l	@(4,r8),r1
	mov.l	@(44,r14),r3
	mov	r1,r2
	rotl	r2
	movt	r2
	add	r2,r1
	.short	0xA007	! raw: bra	00000994	(slot shar	r1)
	shar	r1
.L_pool_0986:
	.short	0x0080
.L_pool_0988:
	.long	BrResFree
.L_pool_098C:
	.long	BrResAllocate
.L_pool_0990:
	.long	_L_v1db_txt_025C
	mov.w	r1,@r3
	mov.l	@(8,r8),r1
	add	#4,r15
	mov.l	@(28,r14),r13
	mov	r1,r2
	rotl	r2
	movt	r2
	add	r2,r1
	shar	r1
	mov.w	r1,@r13
.L_txt_09A8:
	mov	r10,r1
	add	#1,r1
	extu.w	r1,r10
	add	#36,r9
	mov.l	@(28,r14),r3
	add	#20,r8
	mov.l	@(44,r14),r13
	add	#36,r3
	mov.l	r3,@(28,r14)
	add	#36,r13
	mov.l	@(40,r14),r3
	mov.l	r13,@(44,r14)
	mov.l	@(20,r14),r13
	add	#36,r3
	cmp/hs	r13,r10
	bf.s	.L_txt_0904
	mov.l	r3,@(40,r14)
.L_txt_09CA:
	mov.l	@(16,r14),r0
	shlr8	r0
	and	#1,r0
	tst	r0,r0
	bt.s	.L_txt_0A2C
	mov.l	@(24,r14),r3
	mov.l	@(16,r3),r4
	tst	r4,r4
	bt.s	.L_txt_09E6
	mov	#12,r1
	mov.l	.L_pool_0A64,r1
	jsr	@r1
	nop
	mov	#12,r1
.L_txt_09E6:
	mov	#22,r13
	add	r14,r13
	mov.l	.L_pool_0A68,r0
	mov.w	@r13,r13
	mov	#12,r6
	mulu	r1,r13
	mov	r12,r4
	jsr	@r0
	sts	macl,r5
	mov.l	@(24,r14),r3
	mov	#0,r10
	mov.l	@(20,r14),r13
	mov.l	r0,@(16,r3)
	cmp/hs	r13,r10
	bt.s	.L_txt_0A2C
	mov.l	@(8,r12),r9
	mov.l	.L_pool_0A6C,r8
.L_txt_0A08:
	mov	r9,r6
	mov	r12,r5
	mov.l	@(12,r14),r3
	mov	r0,r4
	mov.l	r3,@-r15
	mov.l	@(8,r14),r7
	jsr	@r8
	mov.l	r0,@(32,r14)
	add	#4,r15
	mov	r10,r1
	add	#1,r1
	extu.w	r1,r10
	mov.l	@(32,r14),r0
	add	#36,r9
	mov.l	@(20,r14),r13
	cmp/hs	r13,r10
	bf.s	.L_txt_0A08
	add	#12,r0
.L_txt_0A2C:
	mov.l	@(16,r14),r1
	mov	#4,r3
	and	r3,r1
	tst	r1,r1
	bt.s	.L_txt_0A40
	mov.l	@(16,r14),r0
	mov.l	.L_pool_0A70,r1
	jsr	@r1
	mov	r12,r4
	mov.l	@(16,r14),r0
.L_txt_0A40:
	and	#16,r0
	tst	r0,r0
	bt	.L_txt_0A4C
	mov.l	.L_pool_0A74,r1
	jsr	@r1
	mov	r12,r4
.L_txt_0A4C:
	add	#48,r14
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
.L_pool_0A64:
	.long	BrResFree
.L_pool_0A68:
	.long	BrResAllocate
.L_pool_0A6C:
	.long	_L_v1db_txt_0524
.L_pool_0A70:
	.long	_L_v1db_txt_0164
.L_pool_0A74:
	.long	_L_v1db_txt_01C4

	.section .rodata
	.align 2
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x64
	.byte	0x65
	.byte	0x66
	.byte	0x5F
	.byte	0x6D
	.byte	0x61
	.byte	0x74
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x34
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x31
	.byte	0x31
	.byte	0x2F
	.byte	0x30
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x32
	.byte	0x3A
	.byte	0x35
	.byte	0x37
	.byte	0x3A
	.byte	0x34
	.byte	0x33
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

	.section .data
	.align 2
_BrDefaultMaterial:
	.long	_L_fxdmath_txt_010C
	.byte	0x00
	.byte	0x80
	.byte	0x80
	.byte	0x80
	.byte	0xFF
	.byte	0x00
	.byte	0x19
	.byte	0x99
	.byte	0xB3
	.byte	0x33
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x14
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x28
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x70
	.byte	0x69
	.byte	0x78
	.byte	0x65
	.byte	0x6C
	.byte	0x6D
	.byte	0x61
	.byte	0x70
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x39
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x31
	.byte	0x30
	.byte	0x2F
	.byte	0x32
	.byte	0x33
	.byte	0x20
	.byte	0x31
	.byte	0x33
	.byte	0x3A
	.byte	0x32
	.byte	0x37
	.byte	0x3A
	.byte	0x30
	.byte	0x32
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
_L_v1db_dat_008E:
	.byte	0x00
	.byte	0x01
_L_v1db_dat_0090:
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x20
_L_v1db_dat_0094:
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x08
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x08
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x18
	.byte	0x00
	.byte	0x03
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x20
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x20
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x0A
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x20
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x20
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x08
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x08
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x09
	.byte	0x00
	.byte	0x08
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x20
	.byte	0x00
	.byte	0x30
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x40
	.byte	0x00
	.byte	0x10
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x18
	.byte	0x00
	.byte	0x03
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x00
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x62
	.byte	0x72
	.byte	0x6C
	.byte	0x69
	.byte	0x73
	.byte	0x74
	.byte	0x73
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x30
	.byte	0x38
	.byte	0x2F
	.byte	0x31
	.byte	0x31
	.byte	0x20
	.byte	0x31
	.byte	0x36
	.byte	0x3A
	.byte	0x35
	.byte	0x32
	.byte	0x3A
	.byte	0x35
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

