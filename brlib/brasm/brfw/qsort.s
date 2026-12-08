! ==========================================================
! Modulo: qsort.s (Libreria: brfw)
! ==========================================================

	.global	BrQsort
	.global	_L_qsort_txt_0250
	.global	_L_qsort_txt_026C
	.global	_L_qsort_txt_0288
	.global	longway

	.section .text
	.align 1
BrQsort:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_0156,r3
	add	r3,r15
	mov	r15,r14
	mov	r6,r12
	mov.w	.L_pool_0158,r0
	mov.l	r7,@(r0,r14)
	mov.w	.L_pool_015A,r3
	add	r14,r3
	mov.l	r12,@r3
	mov.l	.L_pool_0164,r3
	mov.w	.L_pool_015C,r0
	mov.l	r3,@(r0,r14)
	mov	r12,r0
	cmp/eq	#4,r0
	bf.s	.L_txt_0036
	mov	#3,r1
	mov.l	.L_pool_0168,r0
	bra	.L_txt_004A
	nop
.L_txt_0036:
	and	r12,r1
	tst	r1,r1
	bf.s	.L_txt_0052
	mov	r4,r11
	mov	r12,r0
	shlr2	r0
	mov.w	.L_pool_015A,r3
	add	r14,r3
	mov.l	r0,@r3
	mov.l	.L_pool_016C,r0
.L_txt_004A:
	mov.w	.L_pool_015C,r3
	add	r14,r3
	mov.l	r0,@r3
	mov	r4,r11
.L_txt_0052:
	mov	#7,r1
	mov.w	.L_pool_015E,r3
	mul.l	r1,r12
	add	r14,r3
	mov	r11,r13
	sts	macl,r0
	mov.l	r0,@r3
	mov.w	.L_pool_0160,r3
	add	r14,r3
	mov.l	r14,@r3
	mul.l	r12,r5
	mov	r14,r3
	add	#4,r3
	sts	macl,r1
	add	r1,r13
	mov.w	.L_pool_0162,r0
	mov.l	r3,@(r0,r14)
.L_txt_0074:
	mov	r13,r4
	mov.w	.L_pool_015E,r0
	mov.l	@(r0,r14),r0
	sub	r11,r4
	cmp/hi	r0,r4
	bt.s	.L_txt_0086
	mov	r11,r8
	bra	.L_txt_01C4
	nop
.L_txt_0086:
	mov.l	.L_pool_0170,r1
	jsr	@r1
	mov	r12,r5
	mov	r0,r1
	shlr	r1
	mov	r11,r4
	mov.w	.L_pool_015A,r3
	add	r14,r3
	mov	r11,r5
	mov.w	.L_pool_015C,r0
	mul.l	r12,r1
	mov.l	@r3,r6
	mov.l	@(r0,r14),r0
	sts	macl,r1
	jsr	@r0
	add	r1,r4
	mov	r11,r10
	add	r12,r10
	mov	r13,r8
	sub	r12,r8
	mov	r8,r5
	mov.w	.L_pool_0158,r3
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r10,r4
	mov	r0,r1
	cmp/pl	r1
	bf.s	.L_txt_00D4
	mov	r8,r5
	mov.w	.L_pool_015A,r0
	add	r14,r0
	mov.w	.L_pool_015C,r3
	mov.l	@r0,r6
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r10,r4
	mov	r8,r5
.L_txt_00D4:
	mov.w	.L_pool_0158,r0
	mov.l	@(r0,r14),r0
	jsr	@r0
	mov	r11,r4
	mov	r0,r1
	cmp/pl	r1
	bf.s	.L_txt_00F6
	mov	r11,r5
	mov.w	.L_pool_015A,r3
	add	r14,r3
	mov	r8,r5
	mov.w	.L_pool_015C,r0
	mov.l	@r3,r6
	mov.l	@(r0,r14),r0
	jsr	@r0
	mov	r11,r4
	mov	r11,r5
.L_txt_00F6:
	mov.w	.L_pool_0158,r3
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r10,r4
	mov	r0,r1
	cmp/pl	r1
	bf.s	.L_txt_011E
	add	r12,r10
	sub	r12,r10
	mov.w	.L_pool_015A,r0
	add	r14,r0
	mov	r11,r5
.L_txt_0110:
	mov.w	.L_pool_015C,r3
	mov.l	@r0,r6
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r10,r4
	add	r12,r10
.L_txt_011E:
	mov	r11,r5
	mov.w	.L_pool_0158,r0
	mov.l	@(r0,r14),r0
	jsr	@r0
	mov	r10,r4
	mov	r0,r1
	cmp/pz	r1
	bf.s	.L_txt_011E
	add	r12,r10
	sub	r12,r10
	sub	r12,r8
.L_txt_0134:
	mov	r11,r5
	mov.w	.L_pool_0158,r3
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r8,r4
	mov	r0,r1
	cmp/pl	r1
	bt.s	.L_txt_0134
	sub	r12,r8
	add	r12,r8
	cmp/hi	r8,r10
	bt.s	.L_txt_0174
	mov	r8,r5
	mov.w	.L_pool_015A,r0
	bra	.L_txt_0110
	add	r14,r0
.L_pool_0156:
	.short	0xFF48
.L_pool_0158:
	.short	0x00A0
.L_pool_015A:
	.short	0x00AC
.L_pool_015C:
	.short	0x00B0
.L_pool_015E:
	.short	0x00A8
.L_pool_0160:
	.short	0x00A4
.L_pool_0162:
	.short	0x00B4
.L_pool_0164:
	.long	_L_qsort_txt_0250
.L_pool_0168:
	.long	_L_qsort_txt_0288
.L_pool_016C:
	.long	_L_qsort_txt_026C
.L_pool_0170:
	.long	longway
.L_txt_0174:
	mov.w	.L_pool_0242,r0
	add	r14,r0
	mov.w	.L_pool_0244,r3
	mov.l	@r0,r6
	add	r14,r3
	mov.l	@r3,r3
	jsr	@r3
	mov	r11,r4
	mov	r8,r2
	sub	r11,r2
	mov	r13,r1
	sub	r10,r1
	cmp/gt	r1,r2
	bf	.L_txt_01A0
	mov.w	.L_pool_0246,r0
	mov.l	@(r0,r14),r3
	mov.l	r11,@r3
	mov.w	.L_pool_0248,r0
	mov.l	@(r0,r14),r3
	mov	r10,r11
	bra	.L_txt_01AE
	mov.l	r8,@r3
.L_txt_01A0:
	mov.w	.L_pool_0246,r0
	mov.l	@(r0,r14),r3
	mov.l	r10,@r3
	mov.w	.L_pool_0248,r0
	mov.l	@(r0,r14),r3
	mov.l	r13,@r3
	mov	r8,r13
.L_txt_01AE:
	mov.w	.L_pool_0248,r0
	add	r14,r0
	mov.l	@r0,r3
	add	#8,r3
	mov.l	r3,@r0
	mov.w	.L_pool_0246,r0
	add	r14,r0
	mov.l	@r0,r3
	add	#8,r3
	bra	.L_txt_0074
	mov.l	r3,@r0
.L_txt_01C4:
	bra	.L_txt_01F4
	mov	r11,r10
.L_txt_01C8:
	mov	r8,r9
.L_txt_01CA:
	add	r12,r9
	mov	r9,r5
	mov.w	.L_pool_024A,r0
	mov.l	@(r0,r14),r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r1
	cmp/pl	r1
	bf.s	.L_txt_01F2
	mov	r9,r5
	mov.w	.L_pool_0242,r3
	add	r14,r3
	mov.w	.L_pool_0244,r0
	mov.l	@r3,r6
	mov.l	@(r0,r14),r0
	jsr	@r0
	mov	r8,r4
	cmp/eq	r11,r8
	bf.s	.L_txt_01C8
	sub	r12,r8
.L_txt_01F2:
	mov	r10,r8
.L_txt_01F4:
	add	r12,r10
	cmp/hs	r13,r10
	bf.s	.L_txt_01CA
	mov	r8,r9
	mov.w	.L_pool_0246,r0
	mov.l	@(r0,r14),r0
	cmp/eq	r14,r0
	bt	.L_txt_022A
	mov.w	.L_pool_0248,r3
	add	r14,r3
	mov.l	@r3,r0
	add	#-8,r0
	mov.l	r0,@r3
	mov.w	.L_pool_0246,r3
	add	r14,r3
	mov.l	@r3,r0
	add	#-8,r0
	mov.l	r0,@r3
	mov.w	.L_pool_0246,r3
	add	r14,r3
	mov.l	@r3,r0
	mov.w	.L_pool_0248,r3
	mov.l	@r0,r11
	add	r14,r3
	mov.l	@r3,r0
	bra	.L_txt_0074
	mov.l	@r0,r13
.L_txt_022A:
	mov.w	.L_pool_024C,r3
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
.L_pool_0242:
	.short	0x00AC
.L_pool_0244:
	.short	0x00B0
.L_pool_0246:
	.short	0x00A4
.L_pool_0248:
	.short	0x00B4
.L_pool_024A:
	.short	0x00A0
.L_pool_024C:
	.short	0x00B8
	.short	0x0000	! raw: .word 0x0000
_L_qsort_txt_0250:
	mov.l	r14,@-r15
	mov	r15,r14
.L_txt_0254:
	mov.b	@r4,r2
	add	#-1,r6
	mov.b	@r5,r1
	tst	r6,r6
	mov.b	r1,@r4
	add	#1,r4
	mov.b	r2,@r5
	bf.s	.L_txt_0254
	add	#1,r5
	mov	r14,r15
	rts
	mov.l	@r15+,r14
_L_qsort_txt_026C:
	mov.l	r14,@-r15
	mov	r15,r14
.L_txt_0270:
	mov.l	@r4,r2
	add	#-1,r6
	mov.l	@r5,r1
	tst	r6,r6
	mov.l	r1,@r4
	add	#4,r4
	mov.l	r2,@r5
	bf.s	.L_txt_0270
	add	#4,r5
	mov	r14,r15
	rts
	mov.l	@r15+,r14
_L_qsort_txt_0288:
	mov.l	r14,@-r15
	mov.l	@r4,r2
	mov	r15,r14
	mov.l	@r5,r1
	mov.l	r1,@r4
	mov.l	r2,@r5
	rts
	mov.l	@r15+,r14

