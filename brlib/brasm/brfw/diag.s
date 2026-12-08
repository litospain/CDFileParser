! ==========================================================
! Modulo: diag.s (Libreria: brfw)
! ==========================================================

	.global	BrFailure
	.global	BrFatal
	.global	BrNullDiagHandler
	.global	BrWarning
	.global	_BrDefaultDiagHandler
	.global	_L_angles_txt_0410
	.global	_L_angles_txt_041C
	.global	_L_angles_txt_0428
	.global	_L_brbegin_bss_0ABC
	.global	_L_diag_txt_00B0
	.global	_L_pmmem_dat_1290
	.global	_L_pmmem_dat_129C
	.global	_diag_scratch
	.global	sprintf
	.global	strcpy
	.global	vsprintf

	.section .text
	.align 1
BrFailure:
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mov.l	r5,@-r15
	mov.l	r4,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_0044,r5
	mov.l	.L_pool_0048,r8
	mov.l	.L_pool_004C,r0
	mov.l	@(16,r14),r9
	jsr	@r0
	mov	r8,r4
	mov	r14,r6
	add	#20,r6
	mov	r8,r4
	add	#9,r4
	mov.l	.L_pool_0050,r0
	jsr	@r0
	mov	r9,r5
	mov.l	.L_pool_0054,r1
	mov.l	@r1,r1
	mov.l	@(8,r1),r1
	jsr	@r1
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	add	#16,r15
.L_pool_0044:
	.long	_L_pmmem_dat_1290
.L_pool_0048:
	.long	_diag_scratch
.L_pool_004C:
	.long	strcpy
.L_pool_0050:
	.long	vsprintf
.L_pool_0054:
	.long	_L_brbegin_bss_0ABC
BrWarning:
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mov.l	r5,@-r15
	mov.l	r4,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_009C,r5
	mov.l	.L_pool_00A0,r8
	mov.l	.L_pool_00A4,r0
	mov.l	@(16,r14),r9
	jsr	@r0
	mov	r8,r4
	mov	r14,r6
	add	#20,r6
	mov	r8,r4
	add	#9,r4
	mov.l	.L_pool_00A8,r0
	jsr	@r0
	mov	r9,r5
	mov.l	.L_pool_00AC,r1
	mov.l	@r1,r1
	mov.l	@(4,r1),r1
	jsr	@r1
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	add	#16,r15
.L_pool_009C:
	.long	_L_pmmem_dat_129C
.L_pool_00A0:
	.long	_diag_scratch
.L_pool_00A4:
	.long	strcpy
.L_pool_00A8:
	.long	vsprintf
.L_pool_00AC:
	.long	_L_brbegin_bss_0ABC
_L_diag_txt_00B0:
	.short	0x4641	! raw: .word 0x4641
	mov.l	@(4,r4),r4
	shal	r12
	.short	0x2573	! raw: .word 0x2573
	dmulu.l	r2,r10
	mov.b	@r2,r4
	.short	0x2573	! raw: .word 0x2573
	.short	0x0A00	! raw: .word 0x0a00
BrFatal:
	mov.l	r7,@-r15
	mov.l	r6,@-r15
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r6
	mov	r5,r7
	mov.l	.L_pool_0104,r5
	mov.l	.L_pool_0108,r8
	mov.l	.L_pool_010C,r0
	mov.l	@(16,r14),r9
	jsr	@r0
	mov	r8,r4
	mov	r14,r6
	add	#20,r6
	mov	r0,r4
	add	r8,r4
	mov.l	.L_pool_0110,r0
	jsr	@r0
	mov	r9,r5
	mov.l	.L_pool_0114,r1
	mov.l	@r1,r1
	mov.l	@(8,r1),r1
	jsr	@r1
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	add	#8,r15
.L_pool_0104:
	.long	_L_diag_txt_00B0
.L_pool_0108:
	.long	_diag_scratch
.L_pool_010C:
	.long	sprintf
.L_pool_0110:
	.long	vsprintf
.L_pool_0114:
	.long	_L_brbegin_bss_0ABC

	.section .data
	.align 2
BrNullDiagHandler:
	.long	_L_angles_txt_0428
	.long	_L_angles_txt_0410
	.long	_L_angles_txt_041C
_BrDefaultDiagHandler:
	.long	BrNullDiagHandler

	.section .bss
	.align 2
_diag_scratch:
	.space	128

