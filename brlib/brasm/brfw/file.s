! ==========================================================
! Modulo: file.s (Libreria: brfw)
! ==========================================================

	.global	BrFileAdvance
	.global	BrFileAttributes
	.global	BrFileClose
	.global	BrFileEof
	.global	BrFileGetChar
	.global	BrFileGetLine
	.global	BrFileOpenRead
	.global	BrFileOpenWrite
	.global	BrFilePrintf
	.global	BrFilePutChar
	.global	BrFilePutLine
	.global	BrFileRead
	.global	BrFileWrite
	.global	_L_brbegin_bss_0AB4

	.section .text
	.align 1
BrFileAttributes:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0018,r1
	mov.l	@r1,r1
	mov.l	@(4,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0018:
	.long	_L_brbegin_bss_0AB4
BrFileOpenRead:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0034,r1
	mov.l	@r1,r1
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0034:
	.long	_L_brbegin_bss_0AB4
BrFileOpenWrite:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0050,r1
	mov.l	@r1,r1
	mov.l	@(12,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0050:
	.long	_L_brbegin_bss_0AB4
BrFileClose:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_006C,r1
	mov.l	@r1,r1
	mov.l	@(16,r1),r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_006C:
	.long	_L_brbegin_bss_0AB4
BrFileEof:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0088,r1
	mov.l	@r1,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0088:
	.long	_L_brbegin_bss_0AB4
BrFileGetChar:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_00A4,r1
	mov.l	@r1,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_00A4:
	.long	_L_brbegin_bss_0AB4
BrFilePutChar:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_00C0,r1
	mov.l	@r1,r1
	mov.l	@(28,r1),r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_00C0:
	.long	_L_brbegin_bss_0AB4
BrFileRead:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_00DC,r1
	mov.l	@r1,r1
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_00DC:
	.long	_L_brbegin_bss_0AB4
BrFileWrite:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_00F8,r1
	mov.l	@r1,r1
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_00F8:
	.long	_L_brbegin_bss_0AB4
BrFileGetLine:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0114,r1
	mov.l	@r1,r1
	mov.l	@(40,r1),r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0114:
	.long	_L_brbegin_bss_0AB4
BrFilePutLine:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0130,r1
	mov.l	@r1,r1
	mov.l	@(44,r1),r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0130:
	.long	_L_brbegin_bss_0AB4
BrFileAdvance:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_014C,r1
	mov.l	@r1,r1
	mov.l	@(48,r1),r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_014C:
	.long	_L_brbegin_bss_0AB4
BrFilePrintf:
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mov.l	r5,@-r15
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	add	#12,r15

