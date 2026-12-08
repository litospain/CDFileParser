! ==========================================================
! Modulo: memloops.s (Libreria: brpm)
! ==========================================================

	.global	BrPixelmapPixelSize
	.global	_BrPmMemCopyBits
	.global	_L_memloops_txt_0070
	.global	_L_memloops_txt_0092
	.global	_L_memloops_txt_00B4
	.global	_L_memloops_txt_00DC
	.global	_L_memloops_txt_00FE
	.global	_L_memloops_txt_0138
	.global	_L_memloops_txt_0172
	.global	_L_memloops_txt_01B2
	.global	_L_memloops_txt_01EC
	.global	_L_memloops_txt_020C
	.global	_L_memloops_txt_0214
	.global	_L_memloops_txt_0250
	.global	_L_memloops_txt_027E
	.global	_L_memloops_txt_028C
	.global	_L_memloops_txt_02A2
	.global	_L_memloops_txt_02B8
	.global	_L_memloops_txt_032C
	.global	_MemCopyBits_A
	.global	_MemCopy_A
	.global	_MemFill_A
	.global	_MemPixelGet
	.global	_MemPixelSet
	.global	_MemRectCopy_A
	.global	_MemRectFill_A

	.section .text
	.align 1
_MemCopyBits_A:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	@(32,r15),r0
	mov	r0,r2
	shlr	r2
	shlr2	r2
	add	r2,r6
	mov.l	@(36,r15),r1
	shll	r2
	shlr2	r2
	sub	r2,r1
	mov.l	@(44,r15),r8
	mul.l	r8,r2
	sts	macl,r2
	add	r2,r4
	mov	r4,r14
	and	#7,r0
	mov.l	.L_pool_0418,r3
	mov.b	@(r0,r3),r10
	mov	r1,r0
	and	#7,r0
	mov.l	.L_pool_041C,r3
	mov.b	@(r0,r3),r11
	mov.l	@(40,r15),r9
	mov.l	@(48,r15),r3
	mov	r3,r2
	shlr8	r2
	mov	r3,r1
	mov	r7,r0
	add	#-1,r0
	mov	r0,r12
	mov	r0,r13
	shll2	r0
	add	#-1,r8
	add	r8,r0
	shll2	r0
	mov.l	.L_pool_0420,r8
	add	r0,r8
	mov.l	@r8,r8
	jsr	@r8
	shlr16	r1
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
_L_memloops_txt_0070:
	and	r10,r11
.L_txt_0072:
	mov.b	@r6,r8
	and	r11,r8
	add	#8,r4
	mov	#8,r0
.L_txt_007A:
	shlr	r8
	bf.s	.L_txt_0082
	add	#-1,r4
	mov.b	r3,@r4
.L_txt_0082:
	dt	r0
	bf	.L_txt_007A
	add	r5,r4
	dt	r9
	bf.s	.L_txt_0072
	add	r7,r6
	rts
	nop
_L_memloops_txt_0092:
	and	r10,r11
.L_txt_0094:
	mov.b	@r6,r8
	and	r11,r8
	add	#16,r4
	mov	#8,r0
.L_txt_009C:
	shlr	r8
	bf.s	.L_txt_00A4
	add	#-2,r4
	mov.w	r3,@r4
.L_txt_00A4:
	dt	r0
	bf	.L_txt_009C
	add	r5,r4
	dt	r9
	bf.s	.L_txt_0094
	add	r7,r6
	rts
	nop
_L_memloops_txt_00B4:
	and	r10,r11
.L_txt_00B6:
	mov.b	@r6,r8
	and	r11,r8
	add	#24,r4
	mov	#8,r0
.L_txt_00BE:
	shlr	r8
	bf.s	.L_txt_00CC
	add	#-3,r4
	add	#3,r4
	mov.b	r3,@-r4
	mov.b	r2,@-r4
	mov.b	r1,@-r4
.L_txt_00CC:
	dt	r0
	bf	.L_txt_00BE
	add	r5,r4
	dt	r9
	bf.s	.L_txt_00B6
	add	r7,r6
	rts
	nop
_L_memloops_txt_00DC:
	and	r10,r11
.L_txt_00DE:
	mov.b	@r6,r8
	and	r11,r8
	add	#32,r4
	mov	#8,r0
.L_txt_00E6:
	shlr	r8
	bf.s	.L_txt_00EE
	add	#-4,r4
	mov.l	r3,@r4
.L_txt_00EE:
	dt	r0
	bf	.L_txt_00E6
	add	r5,r4
	dt	r9
	bf.s	.L_txt_00DE
	add	r7,r6
	rts
	nop
_L_memloops_txt_00FE:
	mov.b	@r6,r8
	and	r10,r8
	add	#8,r4
.L_txt_0104:
	mov	#8,r0
.L_txt_0106:
	shlr	r8
	bf.s	.L_txt_010E
	add	#-1,r4
	mov.b	r3,@r4
.L_txt_010E:
	dt	r0
	bf	.L_txt_0106
	add	#-1,r12
	cmp/pz	r12
	bf.s	.L_txt_0126
	add	#16,r4
	add	#1,r6
	tst	r12,r12
	bf.s	.L_txt_0104
	mov.b	@r6,r8
	bra	.L_txt_0104
	and	r11,r8
.L_txt_0126:
	add	r5,r14
	mov	r14,r4
	sub	r13,r6
	add	r7,r6
	dt	r9
	bf.s	_L_memloops_txt_00FE
	mov	r13,r12
	rts
	nop
_L_memloops_txt_0138:
	mov.b	@r6,r8
	and	r10,r8
	add	#16,r4
.L_txt_013E:
	mov	#8,r0
.L_txt_0140:
	shlr	r8
	bf.s	.L_txt_0148
	add	#-2,r4
	mov.w	r3,@r4
.L_txt_0148:
	dt	r0
	bf	.L_txt_0140
	add	#-1,r12
	cmp/pz	r12
	bf.s	.L_txt_0160
	add	#32,r4
	add	#1,r6
	tst	r12,r12
	bf.s	.L_txt_013E
	mov.b	@r6,r8
	bra	.L_txt_013E
	and	r11,r8
.L_txt_0160:
	add	r5,r14
	mov	r14,r4
	sub	r13,r6
	add	r7,r6
	dt	r9
	bf.s	_L_memloops_txt_0138
	mov	r13,r12
	rts
	nop
_L_memloops_txt_0172:
	mov.b	@r6,r8
	and	r10,r8
	add	#24,r4
.L_txt_0178:
	mov	#8,r0
.L_txt_017A:
	shlr	r8
	bf.s	.L_txt_0188
	add	#-3,r4
	add	#3,r4
	mov.b	r3,@-r4
	mov.b	r2,@-r4
	mov.b	r1,@-r4
.L_txt_0188:
	dt	r0
	bf	.L_txt_017A
	add	#-1,r12
	cmp/pz	r12
	bf.s	.L_txt_01A0
	add	#48,r4
	add	#1,r6
	tst	r12,r12
	bf.s	.L_txt_0178
	mov.b	@r6,r8
	bra	.L_txt_0178
	and	r11,r8
.L_txt_01A0:
	add	r5,r14
	mov	r14,r4
	sub	r13,r6
	add	r7,r6
	dt	r9
	bf.s	_L_memloops_txt_0172
	mov	r13,r12
	rts
	nop
_L_memloops_txt_01B2:
	mov.b	@r6,r8
	and	r10,r8
	add	#32,r4
.L_txt_01B8:
	mov	#8,r0
.L_txt_01BA:
	shlr	r8
	bf.s	.L_txt_01C2
	add	#-4,r4
	mov.l	r3,@r4
.L_txt_01C2:
	dt	r0
	bf	.L_txt_01BA
	add	#-1,r12
	cmp/pz	r12
	bf.s	.L_txt_01DA
	add	#64,r4
	add	#1,r6
	tst	r12,r12
	bf.s	.L_txt_01B8
	mov.b	@r6,r8
	bra	.L_txt_01B8
	and	r11,r8
.L_txt_01DA:
	add	r5,r14
	mov	r14,r4
	sub	r13,r6
	add	r7,r6
	dt	r9
	bf.s	_L_memloops_txt_01B2
	mov	r13,r12
	rts
	nop
_L_memloops_txt_01EC:
	stc	sr,r6
	.short	0xA380	! raw: bra	000008f2	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA3A2	! raw: bra	0000093a	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA3C4	! raw: bra	00000982	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA3EC	! raw: bra	000009d6	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA40E	! raw: bra	00000a1e	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA448	! raw: bra	00000a96	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA482	! raw: bra	00000b0e	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA4C2	! raw: bra	00000b92	(slot .word 0xff7f)
_L_memloops_txt_020C:
	.short	0xFF7F	! raw: (slot .word 0xff7f)
	addv	r1,r15
	mul.l	r0,r15
	.short	0x0301	! raw: .word 0x0301
_L_memloops_txt_0214:
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(224,gbr)
	.short	0xF0F8	! raw: fmov.s	@r15,fr0
	.short	0xFCFE	! raw: fmac	fr0,fr15,fr12
	.short	0xFF00	! raw: fadd	fr0,fr15
	.short	0x0000	! raw: .word 0x0000
_MemRectFill_A:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0424,r1
	mov	r4,r8
	mov.l	@(12,r15),r0
	shll2	r0
	add	r0,r1
	mov.l	@(16,r15),r3
	mov	r3,r2
	shlr8	r2
	mov.l	@r1,r9
	mov	r3,r1
	shlr16	r1
.L_txt_023C:
	jsr	@r9
	mov	r5,r0
	dt	r6
	add	r7,r8
	bf.s	.L_txt_023C
	mov	r8,r4
	lds.l	@r15+,pr
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
_L_memloops_txt_0250:
	.long	0x00000000
	stc	sr,r6
	.short	0xA58E	! raw: bra	00000d76	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA59C	! raw: bra	00000d96	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA5B2	! raw: bra	00000dc6	(slot stc	sr,r6)
	stc	sr,r6
	.short	0xA5C8	! raw: bra	00000df6	(slot mov	r7,r3)
_MemFill_A:
	mov	r7,r3
	mov	r6,r0
	cmp/eq	#1,r0
	bt	.L_txt_027C
	cmp/eq	#2,r0
	bt	.L_txt_028A
	cmp/eq	#3,r0
	bt	.L_txt_0298
	cmp/eq	#4,r0
	bt	.L_txt_02B6
	rts
	nop
.L_txt_027C:
	mov	r5,r0
_L_memloops_txt_027E:
	mov.b	r3,@r4
	dt	r0
	bf.s	_L_memloops_txt_027E
	add	#1,r4
	rts
	nop
.L_txt_028A:
	mov	r5,r0
_L_memloops_txt_028C:
	mov.w	r3,@r4
	dt	r0
	bf.s	_L_memloops_txt_028C
	add	#2,r4
	rts
	nop
.L_txt_0298:
	mov	r3,r2
	shlr8	r2
	mov	r3,r1
	shlr16	r1
	mov	r5,r0
_L_memloops_txt_02A2:
	mov.b	r1,@r4
	add	#1,r4
	mov.b	r2,@r4
	add	#1,r4
	mov.b	r3,@r4
	dt	r0
	bf.s	_L_memloops_txt_02A2
	add	#1,r4
	rts
	nop
.L_txt_02B6:
	mov	r5,r0
_L_memloops_txt_02B8:
	mov.l	r3,@r4
	dt	r0
	bf.s	_L_memloops_txt_02B8
	add	#4,r4
	rts
	nop
_MemRectCopy_A:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	sts.l	pr,@-r15
	mov.l	@(20,r15),r10
	mov.l	@(24,r15),r11
	mov	r4,r8
	mov	r5,r9
	mov.l	.L_pool_0428,r1
	mov	#3,r3
	mov.l	@(28,r15),r0
	and	r4,r3
	mul.l	r6,r0
	shll2	r3
	mov	#3,r2
	and	r5,r2
	or	r3,r2
	add	r2,r2
	add	r1,r2
	mov.w	@r2,r2
	add	r1,r2
	sts	macl,r6
.L_txt_02F2:
	jsr	@r2
	mov	r6,r0
	dt	r7
	add	r10,r8
	add	r11,r9
	mov	r8,r4
	bf.s	.L_txt_02F2
	mov	r9,r5
	lds.l	@r15+,pr
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
_MemCopy_A:
	mov.l	.L_pool_0428,r1
	mov	#3,r3
	mul.l	r6,r7
	and	r4,r3
	shll2	r3
	mov	#3,r2
	and	r5,r2
	or	r3,r2
	add	r2,r2
	add	r1,r2
	mov.w	@r2,r2
	add	r1,r2
	jmp	@r2
	sts	macl,r0
_L_memloops_txt_032C:
	.short	0x0038	! raw: ldtlb
	mov.b	@(r0,r6),r0
	mov.l	r5,@(r0,r0)
	mov.b	@(r0,r6),r0
	mov.b	@(r0,r6),r0
	.short	0x0020	! raw: .word 0x0020
	mov.b	@(r0,r6),r0
	mov.l	@(r0,r4),r0
	mov.l	r5,@(r0,r0)
	mov.b	@(r0,r6),r0
	clrmac
	mov.b	@(r0,r6),r0
	mov.b	@(r0,r6),r0
	mov.l	@(r0,r4),r0
	mov.b	@(r0,r6),r0
	.short	0x0030	! raw: .word 0x0030
	mov.b	@r5+,r3
	add	#-1,r0
	mov.b	r3,@r4
	add	#1,r4
	mov.b	@r5+,r3
	add	#-1,r0
	mov.b	r3,@r4
	add	#1,r4
	mov.b	@r5+,r3
	add	#-1,r0
	mov.b	r3,@r4
	add	#1,r4
	mov	r0,r1
	shlr2	r1
	tst	r1,r1
	bt	.L_txt_0398
.L_txt_036C:
	mov.l	@r5+,r3
	dt	r1
	mov.l	r3,@r4
	bf.s	.L_txt_036C
	add	#4,r4
	bra	.L_txt_0398
	and	#3,r0
	mov.b	@r5+,r3
	add	#-1,r0
	mov.b	r3,@r4
	add	#1,r4
	mov	r0,r1
	shlr	r1
	tst	r1,r1
	bt	.L_txt_0398
.L_txt_038A:
	mov.w	@r5+,r3
	dt	r1
	mov.w	r3,@r4
	bf.s	.L_txt_038A
	add	#2,r4
	bra	.L_txt_0398
	and	#1,r0
.L_txt_0398:
	tst	r0,r0
	bt	.L_txt_03A6
.L_txt_039C:
	mov.b	@r5+,r3
	dt	r0
	mov.b	r3,@r4
	bf.s	.L_txt_039C
	add	#1,r4
.L_txt_03A6:
	rts
	nop
	.short	0x0000	! raw: .word 0x0000
_MemPixelSet:
	mov	r5,r0
	cmp/eq	#1,r0
	bt	.L_txt_03C2
	cmp/eq	#2,r0
	bt	.L_txt_03C6
	cmp/eq	#3,r0
	bt	.L_txt_03CA
	cmp/eq	#4,r0
	bt	.L_txt_03D8
	rts
	nop
.L_txt_03C2:
	rts
	mov.b	r6,@r4
.L_txt_03C6:
	rts
	mov.w	r6,@r4
.L_txt_03CA:
	mov	r6,r0
	mov.b	r0,@r4
	shlr8	r0
	mov.b	r0,@(1,r4)
	shlr8	r0
	rts
	mov.b	r0,@(2,r4)
.L_txt_03D8:
	rts
	mov.l	r6,@r4
_MemPixelGet:
	mov	r5,r0
	cmp/eq	#1,r0
	bt	.L_txt_03F2
	cmp/eq	#2,r0
	bt	.L_txt_03F8
	cmp/eq	#3,r0
	bt	.L_txt_03FE
	cmp/eq	#4,r0
	bt	.L_txt_0414
	rts
	nop
.L_txt_03F2:
	mov.b	@r4,r0
	rts
	extu.b	r0,r0
.L_txt_03F8:
	mov.w	@r4,r0
	rts
	extu.w	r0,r0
.L_txt_03FE:
	mov.b	@r4+,r0
	extu.b	r0,r0
	mov.b	@r4+,r1
	extu.b	r1,r1
	mov.b	@r4+,r2
	extu.b	r2,r2
	shll8	r1
	shll16	r2
	or	r1,r0
	rts
	or	r2,r0
.L_txt_0414:
	rts
	mov.l	@r4,r0
.L_pool_0418:
	.long	_L_memloops_txt_020C
.L_pool_041C:
	.long	_L_memloops_txt_0214
.L_pool_0420:
	.long	_L_memloops_txt_01EC
.L_pool_0424:
	.long	_L_memloops_txt_0250
.L_pool_0428:
	.long	_L_memloops_txt_032C
_BrPmMemCopyBits:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r10
	mov	r6,r9
	mov.l	r7,@r14
	exts.w	r10,r10
	mov.l	@(40,r14),r7
	exts.w	r9,r9
	mov.l	@(44,r14),r13
	mov.l	.L_pool_04B8,r0
	mov.l	@(48,r14),r12
	mov.l	@(52,r14),r11
	extu.w	r7,r7
	mov.l	r7,@(4,r14)
	jsr	@r0
	extu.w	r13,r13
	mov	r8,r1
	add	#16,r1
	mov.w	@r1,r5
	extu.w	r12,r12
	mov	r8,r1
	add	#22,r1
	mov.w	@r1,r1
	extu.w	r11,r11
	mov.l	@(4,r8),r4
	extu.w	r1,r1
	add	r9,r1
	mul.l	r5,r1
	extu.w	r0,r2
	add	#20,r8
	sts	macl,r1
	add	r1,r4
	mov.w	@r8,r1
	shlr2	r2
	shlr	r2
	mov.l	@(56,r14),r3
	extu.w	r1,r1
	add	r10,r1
	mov.l	r3,@-r15
	mov.l	r2,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mul.l	r2,r1
	mov.l	@(4,r14),r7
	sts	macl,r1
	add	r1,r4
	mov.l	.L_pool_04BC,r1
	jsr	@r1
	mov.l	@r14,r6
	add	#8,r14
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
.L_pool_04B8:
	.long	BrPixelmapPixelSize
.L_pool_04BC:
	.long	_MemCopyBits_A

