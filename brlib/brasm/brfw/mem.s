! ==========================================================
! Modulo: mem.s (Libreria: brfw)
! ==========================================================

	.global	BrMemAllocate
	.global	BrMemCalloc
	.global	BrMemFree
	.global	BrMemInquire
	.global	BrMemStrDup
	.global	_L_brbegin_bss_0AB8
	.global	memset
	.global	strcpy
	.global	strlen

	.section .text
	.align 1
BrMemAllocate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0030,r1
	mov.l	@r1,r1
	mov.l	@(4,r1),r0
	jsr	@r0
	extu.b	r5,r5
	mov	r0,r9
	mov.l	.L_pool_0034,r0
	mov	r8,r6
	mov	#0,r5
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0030:
	.long	_L_brbegin_bss_0AB8
.L_pool_0034:
	.long	memset
BrMemFree:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0050,r1
	mov.l	@r1,r1
	mov.l	@(8,r1),r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0050:
	.long	_L_brbegin_bss_0AB8
BrMemInquire:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_006C,r1
	mov.l	@r1,r1
	mov	r15,r14
	mov.l	@(12,r1),r0
	jsr	@r0
	extu.b	r4,r4
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_006C:
	.long	_L_brbegin_bss_0AB8
BrMemCalloc:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_00A8,r1
	mul.l	r4,r5
	mov.l	@r1,r1
	extu.b	r6,r6
	mov.l	@(4,r1),r0
	sts	macl,r8
	mov	r6,r5
	jsr	@r0
	sts	macl,r4
	mov	r0,r9
	mov.l	.L_pool_00AC,r0
	mov	#0,r5
	lds	r8,macl
	mov	r9,r4
	jsr	@r0
	sts	macl,r6
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_00A8:
	.long	_L_brbegin_bss_0AB8
.L_pool_00AC:
	.long	memset
BrMemStrDup:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_00E4,r0
	jsr	@r0
	mov	r4,r8
	mov	r0,r4
	add	#1,r4
	mov.l	.L_pool_00E8,r0
	jsr	@r0
	mov	#17,r5
	mov	r0,r9
	mov.l	.L_pool_00EC,r0
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_00E4:
	.long	strlen
.L_pool_00E8:
	.long	BrMemAllocate
.L_pool_00EC:
	.long	strcpy

