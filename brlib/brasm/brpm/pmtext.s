! ==========================================================
! Modulo: pmtext.s (Libreria: brpm)
! ==========================================================

	.global	BrPixelmapText
	.global	BrPixelmapTextF
	.global	BrPixelmapTextHeight
	.global	BrPixelmapTextWidth
	.global	_BrPmMemCopyBits
	.global	_L_pmtext_txt_030C
	.global	_L_scrptmat_dat_00A0
	.global	_br_scratch_string
	.global	strlen
	.global	vsprintf

	.section .text
	.align 1
BrPixelmapText:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-24,r15
	mov	r15,r14
	mov.l	r4,@r14
	mov.l	r7,@(8,r14)
	exts.w	r5,r9
	exts.w	r6,r6
	mov	r4,r1
	mov.l	@(56,r14),r12
	add	#28,r1
	mov.w	@r1,r1
	mov.l	r6,@(4,r14)
	mov.l	@(60,r14),r13
	add	r9,r1
	exts.w	r1,r9
	mov	r4,r1
	add	#30,r1
	mov.w	@r1,r1
	tst	r12,r12
	add	r6,r1
	exts.w	r1,r1
	bf.s	.L_txt_0040
	mov.l	r1,@(4,r14)
	mov.l	.L_pool_0208,r1
	mov.l	@r1,r12
.L_txt_0040:
	mov	r12,r1
	add	#6,r1
	mov.w	@r1,r1
	mov.l	@(4,r14),r3
	extu.w	r1,r7
	neg	r7,r1
	cmp/gt	r1,r3
	bt.s	.L_txt_0056
	mov.l	@r14,r1
	bra	.L_txt_01F0
	nop
.L_txt_0056:
	add	#26,r1
	mov.w	@r1,r1
	extu.w	r1,r2
	cmp/ge	r2,r3
	bf.s	.L_txt_0066
	mov.l	@r14,r1
	bra	.L_txt_01F0
	nop
.L_txt_0066:
	add	#24,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	cmp/ge	r1,r9
	bf.s	.L_txt_0076
	mov	r3,r1
	bra	.L_txt_01F0
	nop
.L_txt_0076:
	add	r7,r1
	cmp/gt	r2,r1
	bf.s	.L_txt_0082
	mov.l	r7,@(12,r14)
	sub	r3,r2
	mov.l	r2,@(12,r14)
.L_txt_0082:
	mov.l	@(4,r14),r11
	cmp/pz	r11
	bt.s	.L_txt_0098
	neg	r11,r3
	mov.l	@(12,r14),r11
	mov.l	r3,@(16,r14)
	sub	r3,r11
	mov.l	r11,@(12,r14)
	mov	#0,r3
	bra	.L_txt_009C
	mov.l	r3,@(4,r14)
.L_txt_0098:
	mov	#0,r11
	mov.l	r11,@(16,r14)
.L_txt_009C:
	mov.l	@r14,r1
	mov.l	@r12,r0
	add	#24,r1
	and	#1,r0
	mov.w	@r1,r1
	tst	r0,r0
	extu.w	r1,r1
	mov	r1,r10
	bt.s	.L_txt_015A
	sub	r9,r10
	mov.b	@r13,r2
	exts.b	r2,r1
	tst	r1,r1
	bf	.L_txt_00BC
	bra	.L_txt_01F0
	nop
.L_txt_00BC:
	mov.l	@(12,r12),r0
	exts.b	r2,r2
	mov.b	@(r0,r2),r8
	mov	r8,r1
	add	#7,r1
	cmp/pz	r1
	bt	.L_txt_00CE
	mov	r8,r1
	add	#14,r1
.L_txt_00CE:
	shar	r1
	shar	r1
	shar	r1
	mov.l	r1,@(20,r14)
	mov	r9,r1
	add	r8,r1
	cmp/pl	r1
	bf.s	.L_txt_0136
	mov	r2,r0
	mov.l	@(16,r12),r1
	add	r0,r0
	mov.l	@(20,r12),r2
	mov.l	@(16,r14),r3
	mov.l	@(20,r14),r11
	cmp/gt	r10,r8
	mov.w	@(r0,r1),r1
	mul.l	r11,r3
	extu.w	r1,r1
	add	r1,r2
	mov	r2,r7
	sts	macl,r1
	mov	#14,r11
	mov.l	@(8,r14),r3
	add	r14,r11
	mov.l	r3,@-r15
	mov.w	@r11,r11
	add	r1,r7
	extu.w	r11,r1
	mov.l	r1,@-r15
	bf.s	.L_txt_010E
	mov	r8,r1
	mov	r10,r1
.L_txt_010E:
	extu.w	r1,r1
	cmp/pz	r9
	bt.s	.L_txt_011C
	mov.l	r1,@-r15
	neg	r9,r1
	bra	.L_txt_011E
	extu.w	r1,r1
.L_txt_011C:
	mov	#0,r1
.L_txt_011E:
	mov.l	r1,@-r15
	mov	#22,r3
	add	r14,r3
	mov.w	@r3,r3
	extu.w	r3,r1
	mov.l	r1,@-r15
	mov.l	@(4,r14),r6
	mov	r9,r5
	mov.l	.L_pool_020C,r11
	jsr	@r11
	mov.l	@r14,r4
	add	#20,r15
.L_txt_0136:
	mov	r9,r1
	add	#1,r1
	add	r8,r1
	exts.w	r1,r9
	mov	r10,r1
	add	#-1,r1
	mov	r1,r10
	sub	r8,r10
	cmp/pl	r10
	bf.s	.L_txt_01F0
	add	#1,r13
	mov.b	@r13,r2
	exts.b	r2,r1
	tst	r1,r1
	bf	.L_txt_00BC
	add	#24,r14
	bra	.L_txt_01F2
	nop
.L_txt_015A:
	mov	r12,r1
	add	#4,r1
	mov.w	@r1,r1
	extu.w	r1,r8
	mov	r8,r1
	add	#7,r1
	shlr2	r1
	shlr	r1
	mov.l	r1,@(20,r14)
	bra	.L_txt_01E8
	mov.b	@r13,r2
.L_txt_0170:
	add	r8,r1
	cmp/pl	r1
	bf.s	.L_txt_01D0
	exts.b	r2,r1
	mov.l	@(16,r12),r2
	mov	r1,r0
	mov.l	@(16,r14),r3
	add	r0,r0
	mov.l	@(20,r14),r11
	cmp/gt	r10,r8
	mov.w	@(r0,r2),r1
	mul.l	r11,r3
	mov.l	@(20,r12),r2
	extu.w	r1,r1
	add	r1,r2
	sts	macl,r1
	mov	r2,r7
	mov	#14,r11
	mov.l	@(8,r14),r3
	add	r14,r11
	mov.l	r3,@-r15
	mov.w	@r11,r11
	add	r1,r7
	extu.w	r11,r1
	mov.l	r1,@-r15
	bf.s	.L_txt_01A8
	mov	r8,r1
	mov	r10,r1
.L_txt_01A8:
	extu.w	r1,r1
	cmp/pz	r9
	bt.s	.L_txt_01B6
	mov.l	r1,@-r15
	neg	r9,r1
	bra	.L_txt_01B8
	extu.w	r1,r1
.L_txt_01B6:
	mov	#0,r1
.L_txt_01B8:
	mov.l	r1,@-r15
	mov	#22,r3
	add	r14,r3
	mov.w	@r3,r3
	extu.w	r3,r1
	mov.l	r1,@-r15
	mov.l	@(4,r14),r6
	mov	r9,r5
	mov.l	.L_pool_020C,r11
	jsr	@r11
	mov.l	@r14,r4
	add	#20,r15
.L_txt_01D0:
	mov	r9,r1
	add	#1,r1
	add	r8,r1
	exts.w	r1,r9
	mov	r10,r1
	add	#-1,r1
	mov	r1,r10
	sub	r8,r10
	cmp/pl	r10
	bf.s	.L_txt_01F0
	add	#1,r13
	mov.b	@r13,r2
.L_txt_01E8:
	exts.b	r2,r1
	tst	r1,r1
	bf.s	.L_txt_0170
	mov	r9,r1
.L_txt_01F0:
	add	#24,r14
.L_txt_01F2:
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
.L_pool_0208:
	.long	_L_scrptmat_dat_00A0
.L_pool_020C:
	.long	_BrPmMemCopyBits
BrPixelmapTextF:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r13
	mov	r5,r10
	mov	r6,r9
	mov	r7,r12
	exts.w	r10,r10
	exts.w	r9,r9
	mov	r14,r6
	add	#40,r6
	mov.l	.L_pool_0264,r8
	mov.l	@(32,r14),r11
	mov.l	.L_pool_0268,r0
	mov.l	@(36,r14),r5
	jsr	@r0
	mov	r8,r4
	mov.l	r8,@-r15
	mov.l	r11,@-r15
	mov.l	.L_pool_026C,r1
	mov	r12,r7
	mov	r9,r6
	mov	r10,r5
	jsr	@r1
	mov	r13,r4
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
.L_pool_0264:
	.long	_br_scratch_string
.L_pool_0268:
	.long	vsprintf
.L_pool_026C:
	.long	BrPixelmapText
BrPixelmapTextWidth:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r11
	tst	r11,r11
	bf.s	.L_txt_028A
	mov	r6,r9
	mov.l	.L_pool_02E4,r1
	mov.l	@r1,r11
.L_txt_028A:
	mov.l	@r11,r0
	and	#1,r0
	tst	r0,r0
	bt.s	.L_txt_02BC
	mov	#0,r10
	mov	#0,r8
	mov.l	.L_pool_02E8,r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r3
	cmp/ge	r3,r8
	bt	.L_txt_02B6
	mov.l	@(12,r11),r7
.L_txt_02A4:
	mov	r8,r2
	add	#1,r2
	mov	r2,r8
	mov.b	@r9+,r0
	add	#1,r10
	mov.b	@(r0,r7),r1
	cmp/ge	r3,r10
	bf.s	.L_txt_02A4
	add	r1,r8
.L_txt_02B6:
	add	#-1,r8
	bra	.L_txt_02D4
	extu.w	r8,r0
.L_txt_02BC:
	mov	r11,r1
	add	#4,r1
	mov.w	@r1,r8
	mov.l	.L_pool_02E8,r0
	mov	r9,r4
	extu.w	r8,r8
	jsr	@r0
	add	#1,r8
	mul.l	r0,r8
	sts	macl,r1
	add	#-1,r1
	extu.w	r1,r0
.L_txt_02D4:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_02E4:
	.long	_L_scrptmat_dat_00A0
.L_pool_02E8:
	.long	strlen
BrPixelmapTextHeight:
	mov.l	r14,@-r15
	tst	r5,r5
	bf.s	.L_txt_02F8
	mov	r15,r14
	mov.l	.L_pool_0308,r1
	mov.l	@r1,r5
.L_txt_02F8:
	mov	r5,r1
	add	#6,r1
	mov.w	@r1,r1
	mov	r14,r15
	mov.l	@r15+,r14
	rts
	extu.w	r1,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0308:
	.long	_L_scrptmat_dat_00A0
_L_pmtext_txt_030C:
	mov.w	@r6+,r4
	mov.w	@r6,r6
	add	#108,r5
	add	#95,r4
	exts.w	r6,r13
	mov.w	@r6+,r4
	mov.b	@r0,r12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)

