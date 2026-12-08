! ==========================================================
! Modulo: scrptmat.s (Libreria: brfm)
! ==========================================================

	.global	BrFailure
	.global	BrFileClose
	.global	BrFileGetChar
	.global	BrFileOpenRead
	.global	BrFmtScriptMaterialLoad
	.global	BrFmtScriptMaterialLoadMany
	.global	BrMapFind
	.global	BrMaterialAllocate
	.global	BrResStrDup
	.global	BrTableFind
	.global	Current
	.global	CurrentFile
	.global	ParseColourMode
	.global	ParseMatFlags
	.global	ParseMaterial
	.global	ParseMatrix
	.global	ParseVector
	.global	_FontProp7x9
	.global	_L_scrptmat_bss_extra_0008
	.global	_L_scrptmat_bss_extra_000C
	.global	_L_scrptmat_dat_00A0
	.global	_L_scrptmat_dat_00D8
	.global	_L_scrptmat_dat_01D8
	.global	_L_scrptmat_dat_0218
	.global	_L_scrptmat_txt_0000
	.global	_L_scrptmat_txt_0008
	.global	_L_scrptmat_txt_0010
	.global	_L_scrptmat_txt_0018
	.global	_L_scrptmat_txt_0020
	.global	_L_scrptmat_txt_0028
	.global	_L_scrptmat_txt_0030
	.global	_L_scrptmat_txt_0044
	.global	_L_scrptmat_txt_004C
	.global	_L_scrptmat_txt_005C
	.global	_L_scrptmat_txt_006C
	.global	_L_scrptmat_txt_0080
	.global	_L_scrptmat_txt_0090
	.global	_L_scrptmat_txt_009C
	.global	_L_scrptmat_txt_00A4
	.global	_L_scrptmat_txt_00AC
	.global	_L_scrptmat_txt_00B8
	.global	_L_scrptmat_txt_00C4
	.global	_L_scrptmat_txt_00D4
	.global	_L_scrptmat_txt_00DC
	.global	_L_scrptmat_txt_00E8
	.global	_L_scrptmat_txt_00F8
	.global	_L_scrptmat_txt_010C
	.global	_L_scrptmat_txt_011C
	.global	_L_scrptmat_txt_0128
	.global	_L_scrptmat_txt_0130
	.global	_L_scrptmat_txt_0138
	.global	_L_scrptmat_txt_0140
	.global	_L_scrptmat_txt_0148
	.global	_L_scrptmat_txt_0154
	.global	_L_scrptmat_txt_0160
	.global	_L_scrptmat_txt_016C
	.global	_L_scrptmat_txt_0178
	.global	_L_scrptmat_txt_0184
	.global	_L_scrptmat_txt_0190
	.global	_L_scrptmat_txt_01A0
	.global	_L_scrptmat_txt_01AC
	.global	_L_scrptmat_txt_01B8
	.global	_L_scrptmat_txt_01C4
	.global	_L_scrptmat_txt_01D4
	.global	_L_scrptmat_txt_01DC
	.global	_L_scrptmat_txt_01E0
	.global	_L_scrptmat_txt_01EC
	.global	_L_scrptmat_txt_01F0
	.global	_L_scrptmat_txt_01F8
	.global	_L_scrptmat_txt_01FC
	.global	_L_scrptmat_txt_0204
	.global	_L_scrptmat_txt_020C
	.global	_L_scrptmat_txt_0214
	.global	_L_scrptmat_txt_021C
	.global	_L_scrptmat_txt_0224
	.global	_L_scrptmat_txt_0230
	.global	_L_scrptmat_txt_023C
	.global	_L_scrptmat_txt_028C
	.global	_L_scrptmat_txt_02AC
	.global	_L_scrptmat_txt_02C0
	.global	_L_scrptmat_txt_02F8
	.global	_L_scrptmat_txt_0318
	.global	_L_scrptmat_txt_0334
	.global	_L_scrptmat_txt_0354
	.global	_L_scrptmat_txt_03D0
	.global	_L_scrptmat_txt_03E4
	.global	_L_scrptmat_txt_03FC
	.global	_L_scrptmat_txt_0404
	.global	_L_scrptmat_txt_063C
	.global	_L_scrptmat_txt_07E0
	.global	_L_scrptmat_txt_0A14
	.global	_L_scrptmat_txt_0A30
	.global	_L_zsbegin_dat_0100
	.global	_L_zsbegin_dat_0158
	.global	_L_zsbegin_dat_0168
	.global	__fixdfsi
	.global	__movstr
	.global	__muldf3
	.global	_ctype_
	.global	atof
	.global	strcmp

	.section .text
	.align 1
_L_scrptmat_txt_0000:
	not	r6,r2
	add	#95,r2
	dmulu.l	r3,r5
	cmp/eq	r0,r5
_L_scrptmat_txt_0008:
	mov.w	@r6,r2
	neg	r6,r14
	mov.l	@(32,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0010:
	mov.w	@r6,r2
	neg	r6,r14
	mov.l	@(28,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0018:
	mov.w	@r6,r2
	neg	r6,r14
	mov.l	@(24,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0020:
	extu.b	r6,r3
	add	#116,r5
	mov.l	@(16,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0028:
	mov.w	@r6,r2
	neg	r6,r14
	mov.l	@(16,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0030:
	exts.b	r6,r5
	exts.w	r5,r4
	exts.w	r6,r3
	mov.w	@r6+,r4
	mov.l	@(16,r6),r15
	mov	r7,r9
	mov.l	@r6,r1
	mov.w	@r6+,r12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_0044:
	add	#101,r4
	add	#116,r8
	add	#114,r5
	mov.b	@r0,r5
_L_scrptmat_txt_004C:
	add	#115,r5
	mov.l	@r7,r5
	mov.l	@(12,r6),r15
	swap.w	r6,r12
	add	#95,r0
	mov.w	@r7+,r15
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_005C:
	add	#115,r5
	mov.l	@r7,r5
	mov.l	@(12,r6),r15
	swap.w	r6,r12
	add	#95,r0
	exts.b	r6,r9
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_006C:
	mov.w	@r6,r8
	mov.l	@r6+,r12
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	add	#97,r0
	add	#101,r2
	mov	r6,r14
	add	#0,r9
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0080:
	mov.w	@r6,r8
	mov.l	@r6+,r12
	mov.l	@(48,r6),r15
	add	#109,r5
	exts.b	r6,r9
	exts.b	r6,r1
	mov.w	@r6+,r3
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0090:
	add	#116,r3
	add	#95,r0
	swap.w	r6,r4
	add	#97,r3
	extu.b	r6,r2
	mov.b	@r0,r5
_L_scrptmat_txt_009C:
	mov.w	@r6+,r13
	add	#104,r3
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_00A4:
	add	#104,r3
	mov.b	@r6+,r1
	not	r7,r15
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00AC:
	exts.w	r6,r6
	add	#99,r2
	exts.w	r5,r5
	add	#95,r10
	cmp/eq	r0,r0
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00B8:
	add	#119,r4
	exts.w	r5,r15
	add	#105,r3
.L_txt_00BE:
	mov.w	@r6+,r4
	mov.b	@r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00C4:
	extu.b	r6,r1
	add	#97,r7
	add	#115,r9
	mov.l	@(24,r7),r15
	mov	r7,r9
	mov.l	@r6,r9
	mov.w	@r6+,r12
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00D4:
	mov.w	@r6+,r4
	mov.w	@r6,r3
	mov.b	@r0,r12
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00DC:
	add	#101,r0
	add	#115,r2
	add	#101,r0
	mov.b	@r7+,r3
	mov.l	@r7+,r9
	mov.b	@r0,r5
_L_scrptmat_txt_00E8:
	exts.b	r6,r5
	add	#105,r6
	add	#111,r2
	extu.w	r6,r14
	exts.b	r6,r5
	add	#95,r4
	mov.b	@r0,r12
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_00F8:
	exts.b	r6,r5
	add	#105,r6
	add	#111,r2
	extu.w	r6,r14
	exts.b	r6,r5
	add	#95,r4
	exts.w	r6,r12
	mov.w	@r6,r3
	mov.b	@r0,r12
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_010C:
	exts.b	r6,r5
	add	#105,r6
	add	#111,r2
	extu.w	r6,r14
	exts.b	r6,r5
.L_txt_0116:
	add	#95,r4
	mov.b	@r0,r9
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_011C:
	exts.b	r6,r5
	add	#105,r6
	add	#111,r2
	extu.w	r6,r14
	exts.b	r6,r5
	add	#0,r4
_L_scrptmat_txt_0128:
	exts.w	r6,r7
	add	#114,r5
	mov.w	@r7+,r1
	mov.b	@r0,r4
_L_scrptmat_txt_0130:
	add	#109,r3
	exts.w	r6,r15
	add	#104,r4
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0138:
	add	#114,r0
	extu.b	r6,r5
	mov.b	@r7+,r9
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0140:
	swap.w	r6,r12
	swap.b	r6,r7
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0148:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	extu.b	r6,r2
	exts.b	r6,r5
	mov.b	@r0,r4
_L_scrptmat_txt_0154:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	add	#104,r3
	mov.b	@r6+,r1
	mov.b	@r0,r5
_L_scrptmat_txt_0160:
	add	#99,r3
	add	#101,r2
	exts.b	r6,r5
	mov.l	@(16,r6),r15
	exts.w	r6,r15
	add	#0,r2
_L_scrptmat_txt_016C:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	mov.l	@(8,r6),r15
	exts.b	r6,r1
	mov.b	@r0,r11
_L_scrptmat_txt_0178:
	extu.b	r6,r3
	add	#116,r5
	mov.l	@(60,r6),r15
	mov.l	@r6+,r6
	add	#101,r3
	add	#0,r4
_L_scrptmat_txt_0184:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	mov.l	@(52,r6),r15
	mov.b	@r6+,r15
	mov.b	@r0,r5
_L_scrptmat_txt_0190:
	add	#101,r4
	add	#116,r8
	add	#114,r5
	exts.w	r5,r5
	mov.l	@r6+,r15
	mov	r7,r6
	mov.b	@r7+,r5
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01A0:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	mov.l	@(52,r6),r15
	mov.b	@r7,r1
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01AC:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	add	#97,r2
	not	r6,r14
	mov.b	@r0,r5
_L_scrptmat_txt_01B8:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	mov.w	@r6,r2
	add	#101,r3
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01C4:
	mov.w	@r6,r13
	add	#95,r0
	add	#114,r4
	exts.b	r6,r1
	add	#102,r3
	mov.l	@r7,r15
	mov.b	@r0,r13
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01D4:
	add	#111,r0
	add	#101,r7
	add	#0,r2
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01DC:
	mov	r7,r11
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01E0:
	add	#112,r3
	mov	r6,r5
	add	#108,r5
	mov.l	@r7,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_01EC:
	mov.b	@r6+,r11
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01F0:
	swap.w	r6,r4
	mov.l	@r6+,r6
	add	#115,r5
	mov.b	@r0,r5
_L_scrptmat_txt_01F8:
	mov.w	@r6,r11
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_01FC:
	extu.w	r6,r1
	swap.w	r6,r2
	exts.b	r6,r5
	add	#0,r4
_L_scrptmat_txt_0204:
	mov.b	@r7,r15
	mov	r6,r1
	mov.b	@r7+,r9
	add	#0,r9
_L_scrptmat_txt_020C:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0214:
	extu.b	r6,r6
	not	r6,r1
	add	#0,r3
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_021C:
	mov.w	@r6,r14
	mov.w	@r6+,r13
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_0224:
	mov.b	@r6+,r9
	exts.b	r6,r5
	add	#105,r4
	swap.w	r6,r6
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0230:
	mov.w	@r6,r13
	add	#101,r4
	add	#105,r2
	extu.b	r6,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_023C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	#1,r9
	mov.l	r9,@r14
	mov.l	.L_pool_0280,r8
	mov.l	r9,@r8
	mov.l	r4,@(4,r8)
	mov.l	.L_pool_0284,r0
	mov	r14,r7
	mov	#0,r6
	jsr	@r0
	mov	#0,r5
	mov.l	r0,@(8,r8)
	mov.l	@(8,r8),r4
	tst	r4,r4
	bt	.L_txt_0270
	mov.l	.L_pool_0288,r0
	jsr	@r0
	nop
	mov.l	r0,@(12,r8)
	bra	.L_txt_0272
	mov	r9,r0
.L_txt_0270:
	mov	#0,r0
.L_txt_0272:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0280:
	.long	CurrentFile
.L_pool_0284:
	.long	BrFileOpenRead
.L_pool_0288:
	.long	BrFileGetChar
_L_scrptmat_txt_028C:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_02A4,r1
	mov.l	@r1,r4
	mov.l	.L_pool_02A8,r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_02A4:
	.long	_L_scrptmat_bss_extra_0008
.L_pool_02A8:
	.long	BrFileClose
_L_scrptmat_txt_02AC:
	.short	0x2573	! raw: .word 0x2573
	and	r6,r0
	mov.b	@r2,r14
	.short	0x2573	! raw: .word 0x2573
	mov.b	r2,@r12
	swap.w	r6,r12
	mov.w	@r6+,r14
	mov.w	r2,@-r0
	mov.b	@r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_02C0:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_02E8,r1
	jsr	@r1
	mov	r4,r8
	mov.l	.L_pool_02EC,r1
	mov.l	@r1+,r7
	mov.l	.L_pool_02F0,r4
	mov.l	@r1,r6
	mov.l	.L_pool_02F4,r1
	jsr	@r1
	mov	r8,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_02E8:
	.long	_L_scrptmat_txt_028C
.L_pool_02EC:
	.long	CurrentFile
.L_pool_02F0:
	.long	_L_scrptmat_txt_02AC
.L_pool_02F4:
	.long	BrFailure
_L_scrptmat_txt_02F8:
	.short	0x4578	! raw: .word 0x4578
	add	#101,r0
	mov.b	@r7+,r3
	mov.b	@r6+,r5
	div0s	r2,r0
	.short	0x2573	! raw: .word 0x2573
	mov.b	r2,@r7
	exts.b	r6,r9
	mov.w	r2,@-r0
	add	#44,r3
	cmp/str	r6,r0
	exts.b	r6,r9
	mov.b	@r2,r5
	mov.b	r6,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_0318:
	.short	0x4578	! raw: .word 0x4578
	add	#101,r0
	mov.b	@r7+,r3
	mov.b	@r6+,r5
	mov.w	r2,@-r0
	add	#32,r3
	exts.b	r6,r9
	mov.w	r2,@-r0
	add	#44,r3
	cmp/str	r6,r0
	exts.b	r6,r9
	mov.b	@r2,r5
	mov.b	r6,@-r5
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0334:
	.short	0x4578	! raw: .word 0x4578
	add	#101,r0
	mov.b	@r7+,r3
	mov.b	@r6+,r5
	div0s	r2,r0
	.short	0x2563	! raw: .word 0x2563
	mov.b	r2,@r7
	exts.b	r6,r9
	mov.w	r2,@-r0
	add	#44,r3
	cmp/str	r6,r0
	exts.b	r6,r9
	mov.b	@r2,r5
	mov.b	r6,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_0354:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_03B0,r1
	jsr	@r1
	mov	r4,r8
	mov	#127,r1
	cmp/hi	r1,r8
	bf.s	.L_txt_037C
	mov	#32,r1
	mov.l	.L_pool_03B4,r1
	mov.l	@r1+,r7
	mov	r8,r0
	mov.l	@r1,r6
	shll2	r0
	mov.l	.L_pool_03B8,r1
	mov.l	.L_pool_03BC,r4
	bra	.L_txt_039C
	mov.l	@(r0,r1),r5
.L_txt_037C:
	cmp/hi	r1,r8
	bt.s	.L_txt_0392
	mov	r8,r0
	mov.l	.L_pool_03B4,r1
	mov.l	@r1+,r7
	mov.l	@r1,r6
	shll2	r0
	mov.l	.L_pool_03C0,r1
	mov.l	.L_pool_03C4,r4
	bra	.L_txt_039C
	mov.l	@(r0,r1),r5
.L_txt_0392:
	mov.l	.L_pool_03B4,r1
	mov.l	@r1+,r7
	mov.l	.L_pool_03C8,r4
	mov.l	@r1,r6
	mov	r8,r5
.L_txt_039C:
	mov.l	.L_pool_03CC,r1
	jsr	@r1
	nop
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_03B0:
	.long	_L_scrptmat_txt_028C
.L_pool_03B4:
	.long	CurrentFile
.L_pool_03B8:
	.long	_L_scrptmat_dat_0218
.L_pool_03BC:
	.long	_L_scrptmat_txt_02F8
.L_pool_03C0:
	.long	_L_zsbegin_dat_0158
.L_pool_03C4:
	.long	_L_scrptmat_txt_0318
.L_pool_03C8:
	.long	_L_scrptmat_txt_0334
.L_pool_03CC:
	.long	BrFailure
_L_scrptmat_txt_03D0:
	mov.l	@(56,r6),r5
	add	#101,r4
	add	#109,r2
	exts.b	r6,r9
	mov.b	@r7+,r1
	mov.b	@r6+,r5
	.short	0x2073	! raw: .word 0x2073
	add	#114,r4
	exts.b	r6,r9
	mov.b	@r0,r7
_L_scrptmat_txt_03E4:
	mov.l	@(56,r6),r5
	swap.b	r7,r5
	add	#101,r0
	mov.b	@r7+,r3
	mov.b	@r6+,r5
	.short	0x2063	! raw: .word 0x2063
	mov.w	@r6,r8
	add	#97,r2
	mov.b	@r7+,r3
	mov.l	@r7,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_scrptmat_txt_03FC:
	.short	0x40F0	! raw: .word 0x40f0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0404:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_0544,r11
	mov.l	.L_pool_0548,r13
	mov	r11,r10
	add	#-4,r10
	mov.l	.L_pool_054C,r12
	mov.l	.L_pool_0550,r9
.L_txt_0422:
	mov.l	@r11,r2
.L_txt_0424:
	mov	r2,r0
	cmp/eq	#-1,r0
	bf.s	.L_txt_0432
	cmp/eq	#35,r0
	mov	#0,r1
	bra	.L_txt_05FE
	mov.l	r1,@r13
.L_txt_0432:
	bf.s	.L_txt_044C
	mov	r2,r0
.L_txt_0436:
	jsr	@r12
	mov.l	@r10,r4
	mov	r0,r1
	cmp/eq	#10,r0
	bt.s	.L_txt_0422
	mov.l	r1,@(4,r10)
	cmp/eq	#-1,r0
	bf	.L_txt_0436
	mov.l	@r11,r2
	bra	.L_txt_0424
	nop
.L_txt_044C:
	cmp/eq	#10,r0
	bf.s	.L_txt_045E
	mov	r2,r0
	mov	r11,r1
	add	#-12,r1
	mov.l	@r1,r2
	add	#1,r2
	bra	.L_txt_04BE
	mov.l	r2,@r1
.L_txt_045E:
	cmp/eq	#34,r0
	bf.s	.L_txt_04AC
	mov	r2,r0
	mov	#0,r8
.L_txt_0466:
	jsr	@r12
	mov.l	@r10,r4
	mov	r0,r1
	cmp/eq	#34,r0
.L_txt_046E:
	bt.s	.L_txt_0486
	mov.l	r1,@(4,r10)
	cmp/eq	#10,r0
	bt.s	.L_txt_0486
	cmp/eq	#-1,r0
	bt.s	.L_txt_0486
	mov	r8,r0
	mov.b	r1,@(r0,r9)
	add	#1,r8
	mov.w	.L_pool_0540,r1
.L_txt_0482:
	cmp/hi	r1,r8
	bf	.L_txt_0466
.L_txt_0486:
	mov.l	@r11,r0
	cmp/eq	#34,r0
	bt.s	.L_txt_0498
	mov	#0,r1
	mov.l	.L_pool_0554,r0
	mov.l	.L_pool_0558,r4
	jsr	@r0
	nop
	mov	#0,r1
.L_txt_0498:
	mov	r8,r0
	mov.b	r1,@(r0,r9)
	mov.l	r9,@(8,r13)
	mov	#2,r1
	mov.l	r1,@r13
	jsr	@r12
	mov.l	@r10,r4
	mov	r0,r1
	bra	.L_txt_05FE
	mov.l	r1,@r11
.L_txt_04AC:
	mov.l	.L_pool_055C,r3
	mov.b	@(r0,r3),r7
	mov	#8,r1
	and	r7,r1
	tst	r1,r1
	bf.s	.L_txt_04BE
	cmp/eq	#26,r0
	bf.s	.L_txt_04C6
	mov	#3,r1
.L_txt_04BE:
	jsr	@r12
	mov.l	@r10,r4
	bra	.L_txt_0422
	mov.l	r0,@r11
.L_txt_04C6:
	and	r7,r1
	tst	r1,r1
	bf.s	.L_txt_04D4
	mov	r2,r0
	cmp/eq	#95,r0
	bf.s	.L_txt_0568
	mov	r7,r0
.L_txt_04D4:
	mov.b	r2,@r9
	mov	#1,r8
.L_txt_04D8:
	jsr	@r12
	mov.l	@r10,r4
	mov	r0,r3
	mov	r3,r2
	mov.l	.L_pool_055C,r1
	mov	r2,r0
	mov.b	@(r0,r1),r1
	mov	#7,r0
	and	r0,r1
	tst	r1,r1
	bf.s	.L_txt_04F8
	mov.l	r3,@(4,r10)
	mov	r2,r0
	cmp/eq	#95,r0
	bf.s	.L_txt_0506
	mov	#0,r1
.L_txt_04F8:
	mov	r8,r0
	add	#1,r8
	mov.w	.L_pool_0540,r1
	cmp/hi	r1,r8
	bf.s	.L_txt_04D8
	mov.b	r3,@(r0,r9)
	mov	#0,r1
.L_txt_0506:
	mov	r8,r0
	mov.b	r1,@(r0,r9)
	mov.l	r9,@(8,r13)
	mov	#0,r8
	mov.l	.L_pool_0560,r10
	mov	r8,r0
.L_txt_0512:
	shll2	r0
	mov.l	.L_pool_0564,r1
	mov.l	@(r0,r1),r4
	mov.b	@r4,r2
	mov.b	@r9,r1
	cmp/eq	r1,r2
	bf	.L_txt_0530
	jsr	@r10
	mov	r9,r5
	tst	r0,r0
	bf	.L_txt_0530
	mov.w	.L_pool_0542,r1
	add	r8,r1
	bra	.L_txt_05FE
	mov.l	r1,@r13
.L_txt_0530:
	add	#1,r8
	mov	#51,r1
	cmp/hi	r1,r8
	bf.s	.L_txt_0512
	mov	r8,r0
	mov	#3,r1
	bra	.L_txt_05FE
	mov.l	r1,@r13
.L_pool_0540:
	.short	0x00FE
.L_pool_0542:
	.short	0x0080
.L_pool_0544:
	.long	_L_scrptmat_bss_extra_000C
.L_pool_0548:
	.long	Current
.L_pool_054C:
	.long	BrFileGetChar
.L_pool_0550:
	.long	lex_buffer.10
.L_pool_0554:
	.long	_L_scrptmat_txt_02C0
.L_pool_0558:
	.long	_L_scrptmat_txt_03D0
.L_pool_055C:
	.long	_ctype_+1
.L_pool_0560:
	.long	strcmp
.L_pool_0564:
	.long	_L_zsbegin_dat_0168
.L_txt_0568:
	and	#4,r0
	tst	r0,r0
	bf.s	.L_txt_0574
	mov	r2,r0
	cmp/eq	#45,r0
	bf	.L_txt_05D4
.L_txt_0574:
	mov.b	r2,@r9
	mov	#1,r8
.L_txt_0578:
	jsr	@r12
	mov.l	@r10,r4
	mov	r0,r3
	mov	r3,r2
	mov.l	.L_pool_0614,r1
	mov	r2,r0
	mov.b	@(r0,r1),r1
	mov	#4,r0
	and	r0,r1
	tst	r1,r1
	bf.s	.L_txt_0598
	mov.l	r3,@(4,r10)
	mov	r2,r0
	cmp/eq	#46,r0
	bf.s	.L_txt_05A6
	mov	#0,r1
.L_txt_0598:
	mov	r8,r0
	add	#1,r8
	mov.w	.L_pool_0612,r1
	cmp/hi	r1,r8
	bf.s	.L_txt_0578
	mov.b	r3,@(r0,r9)
	mov	#0,r1
.L_txt_05A6:
	mov	r8,r0
	mov.b	r1,@(r0,r9)
	mov.l	.L_pool_0618,r1
	jsr	@r1
	mov	r9,r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_061C,r1
	mov.l	@r1,r6
	mov.l	.L_pool_0620,r2
	jsr	@r2
	mov.l	@(4,r1),r7
.L_txt_05BE:
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_0624,r0
	jsr	@r0
	nop
	mov	r0,r1
	mov.l	r1,@(4,r13)
	mov.l	r9,@(8,r13)
	mov	#1,r1
	bra	.L_txt_05FE
	mov.l	r1,@r13
.L_txt_05D4:
	mov.l	@r11,r0
	mov.b	@(r0,r3),r0
	and	#-105,r0
	tst	r0,r0
	bf	.L_txt_05EA
	mov.l	.L_pool_0628,r0
	mov.l	.L_pool_062C,r4
	jsr	@r0
	nop
	bra	.L_txt_0424
	mov.l	@r11,r2
.L_txt_05EA:
	mov.l	.L_pool_0630,r8
	mov.l	@r8,r1
	mov.l	.L_pool_0634,r2
	mov.l	r1,@r2
	mov	r8,r1
	add	#-4,r1
	mov.l	.L_pool_0638,r0
	jsr	@r0
	mov.l	@r1,r4
	mov.l	r0,@r8
.L_txt_05FE:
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
.L_pool_0612:
	.short	0x00FE
.L_pool_0614:
	.long	_ctype_+1
.L_pool_0618:
	.long	atof
.L_pool_061C:
	.long	_L_scrptmat_txt_03FC
.L_pool_0620:
	.long	__muldf3
.L_pool_0624:
	.long	__fixdfsi
.L_pool_0628:
	.long	_L_scrptmat_txt_02C0
.L_pool_062C:
	.long	_L_scrptmat_txt_03E4
.L_pool_0630:
	.long	_L_scrptmat_bss_extra_000C
.L_pool_0634:
	.long	Current
.L_pool_0638:
	.long	BrFileGetChar
_L_scrptmat_txt_063C:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	mov.w	@r6,r13
	add	#101,r4
	add	#105,r2
	extu.b	r6,r1
	mov.l	r6,@-r0
	mov.w	@r6,r12
	mov.b	@r0,r7
	.short	0x0000	! raw: .word 0x0000
ParseMatFlags:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_0750,r1
	mov.l	@r1,r0
	cmp/eq	#91,r0
	bt.s	.L_txt_0672
	mov	#0,r8
	mov.l	.L_pool_0754,r0
	jsr	@r0
	mov	#91,r4
	bra	.L_txt_0678
	nop
.L_txt_0672:
	mov.l	.L_pool_0758,r1
	jsr	@r1
	nop
.L_txt_0678:
	mov.l	.L_pool_0750,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bf	.L_txt_068A
	mov.l	.L_pool_0758,r1
	jsr	@r1
	nop
	bra	.L_txt_07C0
	mov	#0,r0
.L_txt_068A:
	mov.l	.L_pool_0758,r9
.L_txt_068C:
	mov.l	.L_pool_0750,r1
	mov.l	@r1,r3
	mov	#21,r2
	mov.w	.L_pool_0746,r1
	sub	r1,r3
	mov	r3,r1
	cmp/hi	r2,r1
	bt.s	.L_txt_0780
	add	r1,r1
	mova	.L_pool_06A8,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
.L_pool_06A8:
	mov.b	@(r0,r2),r0
	stc	ssr,r0
	.short	0x0038	! raw: ldtlb
	.short	0x0038	! raw: ldtlb
	mov.l	@(r0,r3),r0
	mov.l	@(r0,r3),r0
	mov.b	r4,@(r0,r0)
	mov.b	r4,@(r0,r0)
	.short	0x004A	! raw: .word 0x004a
	.short	0x0050	! raw: .word 0x0050
	mov.l	r5,@(r0,r0)
	mov.b	@(r0,r5),r0
	stc	r6_bank,r0
	.short	0x0068	! raw: .word 0x0068
	mov.l	@(r0,r6),r0
	mov.b	r7,@(r0,r0)
	.short	0x007A	! raw: .word 0x007a
	.short	0x0080	! raw: .word 0x0080
	mov.l	r8,@(r0,r0)
	mov.b	@(r0,r8),r0
	stc	r1_bank,r0
	.short	0x0098	! raw: .word 0x0098
	mov	#1,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#2,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#4,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#8,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#16,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#32,r7
	bra	.L_txt_0788
	or	r7,r8
	mov	#64,r7
	bra	.L_txt_0788
	or	r7,r8
	mov.w	.L_pool_0748,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.w	.L_pool_074A,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.w	.L_pool_074C,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_075C,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0760,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0764,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0768,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_076C,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0770,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0774,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_0778,r1
	bra	.L_txt_0788
	or	r1,r8
	mov.l	.L_pool_077C,r1
	bra	.L_txt_0788
	or	r1,r8
.L_pool_0746:
	.short	0x0098
.L_pool_0748:
	.short	0x0800
.L_pool_074A:
	.short	0x1000
.L_pool_074C:
	.short	0x2000
	.short	0x0000	! raw: .word 0x0000
.L_pool_0750:
	.long	Current
.L_pool_0754:
	.long	_L_scrptmat_txt_0354
.L_pool_0758:
	.long	_L_scrptmat_txt_0404
.L_pool_075C:
	.long	0x00008000
.L_pool_0760:
	.long	0x00010000
.L_pool_0764:
	.long	0x00020000
.L_pool_0768:
	.long	0x00040000
.L_pool_076C:
	.long	0x00080000
.L_pool_0770:
	.long	0x00100000
.L_pool_0774:
	.long	0x00200000
.L_pool_0778:
	.long	0x02000000
.L_pool_077C:
	.long	0x04000000
.L_txt_0780:
	mov.l	.L_pool_07CC,r0
	mov.l	.L_pool_07D0,r4
	jsr	@r0
	nop
.L_txt_0788:
	jsr	@r9
	nop
	mov.l	.L_pool_07D4,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bt.s	.L_txt_07AA
	cmp/eq	#44,r0
	bt	.L_txt_07A2
	mov.l	.L_pool_07D8,r0
	jsr	@r0
	mov	#44,r4
	bra	.L_txt_068C
	nop
.L_txt_07A2:
	jsr	@r9
	nop
	bra	.L_txt_068C
	nop
.L_txt_07AA:
	cmp/eq	#93,r0
	bt	.L_txt_07B8
	mov.l	.L_pool_07D8,r0
	jsr	@r0
	mov	#93,r4
	bra	.L_txt_07C0
	mov	r8,r0
.L_txt_07B8:
	mov.l	.L_pool_07DC,r1
	jsr	@r1
	nop
	mov	r8,r0
.L_txt_07C0:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_07CC:
	.long	_L_scrptmat_txt_02C0
.L_pool_07D0:
	.long	_L_scrptmat_txt_063C
.L_pool_07D4:
	.long	Current
.L_pool_07D8:
	.long	_L_scrptmat_txt_0354
.L_pool_07DC:
	.long	_L_scrptmat_txt_0404
_L_scrptmat_txt_07E0:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	xtrct	r6,r0
	mov.b	@r6+,r15
	mov.b	@r0,r5
ParseColourMode:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_08C0,r1
	mov.l	@r1,r0
	cmp/eq	#91,r0
	bt.s	.L_txt_0812
	mov	r15,r14
	mov.l	.L_pool_08C4,r0
	jsr	@r0
	mov	#91,r4
	bra	.L_txt_0818
	nop
.L_txt_0812:
	mov.l	.L_pool_08C8,r1
	jsr	@r1
	nop
.L_txt_0818:
	mov.l	.L_pool_08C0,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bf.s	.L_txt_082C
	mov	r1,r10
	mov.l	.L_pool_08C8,r1
	jsr	@r1
	nop
	bra	.L_txt_08AE
	mov	#0,r0
.L_txt_082C:
	mov.l	.L_pool_08C8,r9
	mov.l	@r10,r1
.L_txt_0830:
	mov.w	.L_pool_08BC,r2
	mov	#5,r3
	sub	r2,r1
	cmp/hi	r3,r1
	bt.s	.L_txt_086C
	add	r1,r1
	mova	.L_pool_0848,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_0848:
	mov.b	@(r0,r0),r0
	.short	0x0010	! raw: .word 0x0010
	mov.b	r1,@(r0,r0)
	sett
	mov.b	@(r0,r1),r0
	.short	0x0020	! raw: .word 0x0020
	bra	.L_txt_0874
	mov	#0,r8
	bra	.L_txt_0874
	mov	#8,r8
	bra	.L_txt_0874
	mov	#16,r8
	bra	.L_txt_0874
	mov	#24,r8
	bra	.L_txt_0874
	mov	#32,r8
	bra	.L_txt_0874
	mov	#40,r8
.L_txt_086C:
	mov.l	.L_pool_08CC,r0
	mov.l	.L_pool_08D0,r4
	jsr	@r0
	nop
.L_txt_0874:
	jsr	@r9
	nop
	mov.l	@r10,r0
	cmp/eq	#93,r0
	bt.s	.L_txt_0894
	cmp/eq	#44,r0
	bt	.L_txt_088C
	mov.l	.L_pool_08C4,r0
	jsr	@r0
	mov	#44,r4
	bra	.L_txt_0830
	mov.l	@r10,r1
.L_txt_088C:
	jsr	@r9
	nop
	bra	.L_txt_0830
	mov.l	@r10,r1
.L_txt_0894:
	mov.l	.L_pool_08C0,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bt	.L_txt_08A6
	mov.l	.L_pool_08C4,r0
	jsr	@r0
	mov	#93,r4
	bra	.L_txt_08AE
	mov	r8,r0
.L_txt_08A6:
	mov.l	.L_pool_08C8,r1
	jsr	@r1
	nop
	mov	r8,r0
.L_txt_08AE:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_08BC:
	.short	0x00AE
	.short	0x0000	! raw: .word 0x0000
.L_pool_08C0:
	.long	Current
.L_pool_08C4:
	.long	_L_scrptmat_txt_0354
.L_pool_08C8:
	.long	_L_scrptmat_txt_0404
.L_pool_08CC:
	.long	_L_scrptmat_txt_02C0
.L_pool_08D0:
	.long	_L_scrptmat_txt_07E0
ParseVector:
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
	mov.l	.L_pool_0968,r1
	mov.l	@r1,r0
	cmp/eq	#91,r0
	bt.s	.L_txt_08FC
	mov	r5,r13
	mov.l	.L_pool_096C,r0
	jsr	@r0
	mov	#91,r4
	bra	.L_txt_0902
	mov	#0,r8
.L_txt_08FC:
	mov.l	.L_pool_0970,r1
	jsr	@r1
	mov	#0,r8
.L_txt_0902:
	cmp/ge	r13,r8
	bt	.L_txt_0938
	mov.l	.L_pool_0968,r10
	mov.l	.L_pool_096C,r12
.L_txt_090A:
	mov.l	.L_pool_0970,r11
.L_txt_090C:
	mov.l	@r10,r0
	cmp/eq	#1,r0
	bt	.L_txt_0916
	jsr	@r12
	mov	#1,r4
.L_txt_0916:
	mov.l	@(4,r10),r1
	jsr	@r11
	mov.l	r1,@r9
	mov.l	@r10,r0
	cmp/eq	#93,r0
	bt.s	.L_txt_0938
	add	#4,r9
	cmp/eq	#44,r0
	bt	.L_txt_0930
	jsr	@r12
	mov	#44,r4
	bra	.L_txt_0934
	add	#1,r8
.L_txt_0930:
	jsr	@r11
	add	#1,r8
.L_txt_0934:
	cmp/ge	r13,r8
	bf	.L_txt_090C
.L_txt_0938:
	mov.l	.L_pool_0968,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bt	.L_txt_094A
	mov.l	.L_pool_096C,r0
	jsr	@r0
	mov	#93,r4
	bra	.L_txt_0952
	mov	r14,r15
.L_txt_094A:
	mov.l	.L_pool_0970,r1
	jsr	@r1
	nop
	mov	r14,r15
.L_txt_0952:
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov	r8,r0
	mov.l	@r15+,r9
	add	#1,r0
	rts
	mov.l	@r15+,r8
.L_pool_0968:
	.long	Current
.L_pool_096C:
	.long	_L_scrptmat_txt_0354
.L_pool_0970:
	.long	_L_scrptmat_txt_0404
ParseMatrix:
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
	mov	r5,r10
	mov.l	.L_pool_0A04,r1
	mov.l	@r1,r0
	cmp/eq	#91,r0
	bt.s	.L_txt_099E
	mov	r6,r11
	mov.l	.L_pool_0A08,r0
	jsr	@r0
	mov	#91,r4
	bra	.L_txt_09A4
	mov	#0,r8
.L_txt_099E:
	mov.l	.L_pool_0A0C,r1
	jsr	@r1
	mov	#0,r8
.L_txt_09A4:
	cmp/ge	r11,r8
	bt	.L_txt_09D6
	mov.l	.L_pool_0A10,r13
	mov.l	.L_pool_0A08,r12
.L_txt_09AC:
	mov	r10,r5
	jsr	@r13
	mov	r9,r4
	mov.l	.L_pool_0A04,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bt.s	.L_txt_09DA
	cmp/eq	#44,r0
	bt	.L_txt_09C6
	jsr	@r12
	mov	#44,r4
.L_txt_09C2:
	bra	.L_txt_09CC
	add	#1,r8
.L_txt_09C6:
	mov.l	.L_pool_0A0C,r1
	jsr	@r1
	add	#1,r8
.L_txt_09CC:
	mov	r10,r1
	shll2	r1
	cmp/ge	r11,r8
	bf.s	.L_txt_09AC
	add	r1,r9
.L_txt_09D6:
	mov.l	.L_pool_0A04,r1
	mov.l	@r1,r0
.L_txt_09DA:
	cmp/eq	#93,r0
	bt	.L_txt_09E8
	mov.l	.L_pool_0A08,r0
	jsr	@r0
	mov	#93,r4
	bra	.L_txt_09F0
	mov	r14,r15
.L_txt_09E8:
	mov.l	.L_pool_0A0C,r1
	jsr	@r1
	nop
	mov	r14,r15
.L_txt_09F0:
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_0A04:
	.long	Current
.L_pool_0A08:
	.long	_L_scrptmat_txt_0354
.L_pool_0A0C:
	.long	_L_scrptmat_txt_0404
.L_pool_0A10:
	.long	ParseVector
_L_scrptmat_txt_0A14:
	mac.w	@r6+,@r3+
	exts.w	r6,r12
	add	#114,r5
	tst	r6,r0
	mov	r7,r1
	mov.b	r7,@-r0
	exts.w	r6,r15
	mov.l	r6,@-r0
	not	r7,r5
	mov.w	r6,@-r0
	mov.b	@r7+,r14
	add	#105,r2
	mov	r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_scrptmat_txt_0A30:
	ldc	r9,r6_bank
	exts.w	r6,r3
	add	#114,r2
	mov	r6,r5
	add	#32,r4
	mov.w	@r6,r13
	add	#101,r4
	add	#105,r2
	extu.b	r6,r1
	xtrct	r6,r0
	extu.w	r6,r5
	mov.w	@r6+,r2
	add	#32,r2
	mov.w	@r6,r14
	mov.w	@r6+,r13
	.short	0x0000	! raw: .word 0x0000
ParseMaterial:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-12,r15
	mov	r15,r14
	mov.l	.L_pool_0B80,r0
	jsr	@r0
	mov	#0,r4
	mov	r0,r11
	mov.l	.L_pool_0B84,r5
	mov.l	.L_pool_0B88,r1
	mov	r11,r4
	jsr	@r1
	mov	#10,r6
	mov.l	.L_pool_0B8C,r1
	mov.l	@r1,r1
	mov.w	.L_pool_0B7C,r4
	cmp/eq	r4,r1
	bt	.L_txt_0A86
	mov.l	.L_pool_0B90,r0
	jsr	@r0
	nop
	bra	.L_txt_0A8C
	nop
.L_txt_0A86:
	mov.l	.L_pool_0B94,r1
	jsr	@r1
	nop
.L_txt_0A8C:
	mov.l	.L_pool_0B8C,r1
	mov.l	@r1,r0
	cmp/eq	#61,r0
	bt	.L_txt_0A9E
	mov.l	.L_pool_0B90,r0
	jsr	@r0
	mov	#61,r4
	bra	.L_txt_0AA4
	nop
.L_txt_0A9E:
	mov.l	.L_pool_0B94,r1
	jsr	@r1
	nop
.L_txt_0AA4:
	mov.l	.L_pool_0B8C,r1
	mov.l	@r1,r0
	cmp/eq	#91,r0
	bt	.L_txt_0AB6
	mov.l	.L_pool_0B90,r0
	jsr	@r0
	mov	#91,r4
	bra	.L_txt_0ABC
	nop
.L_txt_0AB6:
	mov.l	.L_pool_0B94,r1
	jsr	@r1
	nop
.L_txt_0ABC:
	mov.l	.L_pool_0B8C,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bf	.L_txt_0AC8
	bra	.L_txt_0F06
	nop
.L_txt_0AC8:
	mov	r1,r9
	mov.l	.L_pool_0B94,r8
	mov.l	.L_pool_0B90,r10
.L_txt_0ACE:
	mov.l	@r1,r1
	mov.w	.L_pool_0B7E,r2
	mov	#22,r3
	sub	r2,r1
	cmp/hi	r3,r1
	bf.s	.L_txt_0AE0
	add	r1,r1
	bra	.L_txt_0EE0
	nop
.L_txt_0AE0:
	mova	.L_pool_0AEC,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_0AEC:
	mov.l	@(r0,r2),r0
	mov.l	@(r0,r2),r0
	mov.l	@(r0,r5),r0
	mov.l	@(r0,r7),r0
	mov.l	r0,@(r0,r1)
	mov.l	r3,@(r0,r1)
	mov.l	r3,@(r0,r1)
	mov.l	@(r0,r5),r1
	mov.l	@(r0,r5),r1
	mov.l	r8,@(r0,r1)
	mov.l	r8,@(r0,r1)
	mov.l	r11,@(r0,r1)
	.short	0x01E0	! raw: .word 0x01e0
	mov.l	r0,@(r0,r2)
	mov.l	@(r0,r2),r2
	sts	fpscr,r2
	mov.b	@(r0,r10),r2
	mov.b	r13,@(r0,r2)
	.short	0x02F8	! raw: .word 0x02f8
	mov.l	@(r0,r2),r3
	sts	fpscr,r3
	mov.l	r9,@(r0,r3)
	stc	r4_bank,r3
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0B2C
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0B32
	mov.l	@r9,r0
.L_txt_0B2C:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0B32:
	cmp/eq	#2,r0
	bt	.L_txt_0B3A
	jsr	@r10
	mov	#2,r4
.L_txt_0B3A:
	mov.l	@(8,r9),r5
	mov.l	.L_pool_0B98,r0
	jsr	@r0
	mov	r11,r4
	jsr	@r8
	mov.l	r0,@r11
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0B5C
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0B60
	nop
.L_txt_0B5C:
	jsr	@r8
	nop
.L_txt_0B60:
	mov.l	.L_pool_0B9C,r0
	jsr	@r0
	nop
	bra	.L_txt_0EE8
	mov.l	r0,@(20,r11)
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	.short	0x8915	! raw: bt	00000ba0
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0BA4
	nop
.L_pool_0B7C:
	.short	0x0080
.L_pool_0B7E:
	.short	0x0081
.L_pool_0B80:
	.long	BrMaterialAllocate
.L_pool_0B84:
	.long	_L_zsbegin_dat_0100
.L_pool_0B88:
	.long	__movstr
.L_pool_0B8C:
	.long	Current
.L_pool_0B90:
	.long	_L_scrptmat_txt_0354
.L_pool_0B94:
	.long	_L_scrptmat_txt_0404
.L_pool_0B98:
	.long	BrResStrDup
.L_pool_0B9C:
	.long	ParseMatFlags
	jsr	@r8
	nop
.L_txt_0BA4:
	mov.l	.L_pool_0D68,r0
	mov	#3,r5
	jsr	@r0
	mov	r14,r4
	cmp/eq	#3,r0
	bt.s	.L_txt_0BBC
	mov.l	@r14,r2
	mov.l	.L_pool_0D6C,r0
	mov.l	.L_pool_0D70,r4
	jsr	@r0
	nop
	mov.l	@r14,r2
.L_txt_0BBC:
	cmp/pz	r2
	bt	.L_txt_0BC4
	mov.l	.L_pool_0D74,r1
	add	r1,r2
.L_txt_0BC4:
	swap.w	r2,r1
	exts.w	r1,r1
	mov	r1,r3
	mov.l	@(4,r14),r2
	shll16	r3
	cmp/pz	r2
	bt	.L_txt_0BD6
	mov.l	.L_pool_0D74,r1
	add	r1,r2
.L_txt_0BD6:
	swap.w	r2,r1
	exts.w	r1,r1
	shll8	r1
	mov.l	@(8,r14),r2
	cmp/pz	r2
	bt.s	.L_txt_0BE8
	or	r1,r3
	mov.l	.L_pool_0D74,r1
	add	r1,r2
.L_txt_0BE8:
	swap.w	r2,r1
	exts.w	r1,r1
	or	r3,r1
	bra	.L_txt_0EE8
	mov.l	r1,@(4,r11)
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0C04
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0C0A
	mov.l	@r9,r0
.L_txt_0C04:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0C0A:
	cmp/eq	#1,r0
	bt.s	.L_txt_0C16
	mov	r11,r2
	jsr	@r10
	mov	#1,r4
	mov	r11,r2
.L_txt_0C16:
	mov.l	@(4,r9),r1
	add	#8,r2
	jsr	@r8
	mov.b	r1,@r2
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0C34
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0C3A
	mov.l	@r9,r0
.L_txt_0C34:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0C3A:
	cmp/eq	#1,r0
	bt	.L_txt_0C42
	jsr	@r10
	mov	#1,r4
.L_txt_0C42:
	mov	r11,r2
	mov.l	@(4,r9),r1
	bra	.L_txt_0C9A
	add	#10,r2
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0C5C
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0C62
	mov.l	@r9,r0
.L_txt_0C5C:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0C62:
	cmp/eq	#1,r0
	bt	.L_txt_0C6A
	jsr	@r10
	mov	#1,r4
.L_txt_0C6A:
	mov	r11,r2
	mov.l	@(4,r9),r1
	bra	.L_txt_0C9A
	add	#12,r2
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0C84
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0C8A
	mov.l	@r9,r0
.L_txt_0C84:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0C8A:
	cmp/eq	#1,r0
	bt.s	.L_txt_0C96
	mov	r11,r2
	jsr	@r10
	mov	#1,r4
	mov	r11,r2
.L_txt_0C96:
	mov.l	@(4,r9),r1
	add	#14,r2
.L_txt_0C9A:
	jsr	@r8
	mov.w	r1,@r2
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0CB4
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0CBA
	mov.l	@r9,r0
.L_txt_0CB4:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0CBA:
	cmp/eq	#1,r0
	bt	.L_txt_0CC2
	jsr	@r10
	mov	#1,r4
.L_txt_0CC2:
	mov.l	@(4,r9),r1
	jsr	@r8
	mov.l	r1,@(16,r11)
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0CDE
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0CE2
	nop
.L_txt_0CDE:
	jsr	@r8
	nop
.L_txt_0CE2:
	mov.l	.L_pool_0D78,r0
	mov	#3,r6
	mov	#2,r5
	mov	r11,r4
	jsr	@r0
	add	#24,r4
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0D04
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0D0A
	mov.l	@r9,r0
.L_txt_0D04:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0D0A:
	cmp/eq	#1,r0
	bt	.L_txt_0D12
	jsr	@r10
	mov	#1,r4
.L_txt_0D12:
	mov	r11,r3
	mov.l	@(4,r9),r2
	bra	.L_txt_0D42
	add	#48,r3
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0D2C
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0D32
	mov.l	@r9,r0
.L_txt_0D2C:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0D32:
	cmp/eq	#1,r0
	bt.s	.L_txt_0D3E
	mov	r11,r3
	jsr	@r10
	mov	#1,r4
	mov	r11,r3
.L_txt_0D3E:
	mov.l	@(4,r9),r2
	add	#49,r3
.L_txt_0D42:
	cmp/pz	r2
	bt	.L_txt_0D4A
	mov.l	.L_pool_0D74,r1
	add	r1,r2
.L_txt_0D4A:
	swap.w	r2,r1
	exts.w	r1,r1
	jsr	@r8
	mov.b	r1,@r3
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
.L_txt_0D5E:
	.short	0x890D	! raw: bt	00000d7c
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0D82
	mov.l	@r9,r0
.L_pool_0D68:
	.long	ParseVector
.L_pool_0D6C:
	.long	_L_scrptmat_txt_02C0
.L_pool_0D70:
	.long	_L_scrptmat_txt_0A14
.L_pool_0D74:
	.long	0x0000FFFF
.L_pool_0D78:
	.long	ParseMatrix
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0D82:
	cmp/eq	#2,r0
	bt	.L_txt_0D8A
	jsr	@r10
	mov	#2,r4
.L_txt_0D8A:
	mov.l	.L_pool_0F38,r0
	jsr	@r0
	mov.l	@(8,r9),r4
	jsr	@r8
	mov.l	r0,@(52,r11)
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0DAA
	jsr	@r10
	mov	#61,r4
.L_txt_0DA6:
	bra	.L_txt_0DB0
	mov.l	@r9,r0
.L_txt_0DAA:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0DB0:
	cmp/eq	#1,r0
	bt	.L_txt_0DB8
	jsr	@r10
	mov	#1,r4
.L_txt_0DB8:
	mov	r11,r3
	mov.l	@(4,r9),r2
	bra	.L_txt_0E42
	add	#56,r3
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0DD2
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0DD6
	nop
.L_txt_0DD2:
	jsr	@r8
	nop
.L_txt_0DD6:
	mov.l	.L_pool_0F3C,r0
	jsr	@r0
	nop
	mov	r11,r1
	add	#58,r1
	bra	.L_txt_0EE8
	mov.w	r0,@r1
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0DF6
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0DFC
	mov.l	@r9,r0
.L_txt_0DF6:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0DFC:
	cmp/eq	#1,r0
	bt	.L_txt_0E04
	jsr	@r10
	mov	#1,r4
.L_txt_0E04:
	mov.l	@(4,r9),r2
	cmp/pz	r2
	bt	.L_txt_0E0E
	mov.l	.L_pool_0F40,r1
	add	r1,r2
.L_txt_0E0E:
	swap.w	r2,r1
	exts.w	r1,r1
	jsr	@r8
	mov.l	r1,@(60,r11)
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0E2C
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0E32
	mov.l	@r9,r0
.L_txt_0E2C:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0E32:
	cmp/eq	#1,r0
	bt.s	.L_txt_0E3E
	mov	r11,r3
	jsr	@r10
	mov	#1,r4
	mov	r11,r3
.L_txt_0E3E:
	mov.l	@(4,r9),r2
	add	#64,r3
.L_txt_0E42:
	cmp/pz	r2
	bt	.L_txt_0E4A
	mov.l	.L_pool_0F40,r1
	add	r1,r2
.L_txt_0E4A:
	swap.w	r2,r1
	exts.w	r1,r1
	jsr	@r8
	mov.w	r1,@r3
	bra	.L_txt_0EEA
	mov.l	@r9,r0
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0E68
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0E6E
	mov.l	@r9,r0
.L_txt_0E68:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0E6E:
	cmp/eq	#2,r0
	bt	.L_txt_0E76
	jsr	@r10
	mov	#2,r4
.L_txt_0E76:
	mov.l	.L_pool_0F44,r0
	jsr	@r0
	mov.l	@(8,r9),r4
	mov	r11,r1
	bra	.L_txt_0ED8
	add	#68,r1
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0E94
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0E9A
	mov.l	@r9,r0
.L_txt_0E94:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0E9A:
	cmp/eq	#2,r0
	bt	.L_txt_0EA2
	jsr	@r10
	mov	#2,r4
.L_txt_0EA2:
	mov.l	.L_pool_0F44,r0
	jsr	@r0
	mov.l	@(8,r9),r4
	mov	r11,r1
	bra	.L_txt_0ED8
	add	#72,r1
	jsr	@r8
	nop
	mov.l	@r9,r0
	cmp/eq	#61,r0
	bt	.L_txt_0EC0
	jsr	@r10
	mov	#61,r4
	bra	.L_txt_0EC6
	mov.l	@r9,r0
.L_txt_0EC0:
	jsr	@r8
	nop
	mov.l	@r9,r0
.L_txt_0EC6:
	cmp/eq	#2,r0
	bt	.L_txt_0ECE
	jsr	@r10
	mov	#2,r4
.L_txt_0ECE:
	mov.l	.L_pool_0F44,r0
	jsr	@r0
	mov.l	@(8,r9),r4
	mov	r11,r1
	add	#76,r1
.L_txt_0ED8:
	jsr	@r8
	mov.l	r0,@r1
	bra	.L_txt_0EEA
	mov.l	@r9,r0
.L_txt_0EE0:
	mov.l	.L_pool_0F48,r0
	mov.l	.L_pool_0F4C,r4
	jsr	@r0
	nop
.L_txt_0EE8:
	mov.l	@r9,r0
.L_txt_0EEA:
	cmp/eq	#59,r0
	bt	.L_txt_0EF6
	jsr	@r10
	mov	#59,r4
	bra	.L_txt_0EFA
	nop
.L_txt_0EF6:
	jsr	@r8
	nop
.L_txt_0EFA:
	mov.l	.L_pool_0F50,r1
	mov.l	@r1,r0
	cmp/eq	#93,r0
	bt	.L_txt_0F06
	bra	.L_txt_0ACE
	nop
.L_txt_0F06:
	mov.l	.L_pool_0F54,r8
	jsr	@r8
	nop
	mov.l	.L_pool_0F50,r1
	mov.l	@r1,r0
	cmp/eq	#59,r0
	bt	.L_txt_0F1E
	mov.l	.L_pool_0F58,r0
	jsr	@r0
	mov	#59,r4
	bra	.L_txt_0F24
	add	#12,r14
.L_txt_0F1E:
	jsr	@r8
	nop
	add	#12,r14
.L_txt_0F24:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r11,r0
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0F38:
	.long	BrMapFind
.L_pool_0F3C:
	.long	ParseColourMode
.L_pool_0F40:
	.long	0x0000FFFF
.L_pool_0F44:
	.long	BrTableFind
.L_pool_0F48:
	.long	_L_scrptmat_txt_02C0
.L_pool_0F4C:
	.long	_L_scrptmat_txt_0A30
.L_pool_0F50:
	.long	Current
.L_pool_0F54:
	.long	_L_scrptmat_txt_0404
.L_pool_0F58:
	.long	_L_scrptmat_txt_0354
BrFmtScriptMaterialLoadMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r8
	mov.l	.L_pool_0FB8,r0
	jsr	@r0
	extu.w	r6,r12
	tst	r0,r0
	bt.s	.L_txt_0FA6
	mov	#0,r0
	mov.l	.L_pool_0FBC,r1
	jsr	@r1
	mov	#0,r9
	mov.l	.L_pool_0FC0,r2
	mov.l	@r2,r1
	tst	r1,r1
	bt.s	.L_txt_0F9E
	mov	r2,r10
	mov.l	.L_pool_0FC4,r11
.L_txt_0F8C:
	cmp/ge	r12,r9
.L_txt_0F8E:
	bt	.L_txt_0F9E
	jsr	@r11
	add	#1,r9
	mov.l	r0,@r8
	mov.l	@r10,r1
	tst	r1,r1
	bf.s	.L_txt_0F8C
	add	#4,r8
.L_txt_0F9E:
	mov.l	.L_pool_0FC8,r1
	jsr	@r1
	nop
	mov	r9,r0
.L_txt_0FA6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0FB8:
	.long	_L_scrptmat_txt_023C
.L_pool_0FBC:
	.long	_L_scrptmat_txt_0404
.L_pool_0FC0:
	.long	Current
.L_pool_0FC4:
	.long	ParseMaterial
.L_pool_0FC8:
	.long	_L_scrptmat_txt_028C
BrFmtScriptMaterialLoad:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_0FF0,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	cmp/eq	#1,r0
	bf.s	.L_txt_0FE4
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_0FE4:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0FF0:
	.long	BrFmtScriptMaterialLoadMany

	.section .data
	.align 2
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x70
	.byte	0x6D
	.byte	0x63
	.byte	0x6F
	.byte	0x70
	.byte	0x79
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x32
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
	.byte	0x35
	.byte	0x3A
	.byte	0x30
	.byte	0x33
	.byte	0x3A
	.byte	0x32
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x6D
	.byte	0x65
	.byte	0x6D
	.byte	0x6C
	.byte	0x6F
	.byte	0x6F
	.byte	0x70
	.byte	0x73
	.byte	0x2E
	.byte	0x73
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
	.byte	0x35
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
	.byte	0x35
	.byte	0x3A
	.byte	0x30
	.byte	0x37
	.byte	0x3A
	.byte	0x31
	.byte	0x30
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x70
	.byte	0x6D
	.byte	0x74
	.byte	0x65
	.byte	0x78
	.byte	0x74
	.byte	0x2E
	.byte	0x63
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
	.byte	0x31
	.byte	0x30
	.byte	0x2F
	.byte	0x32
	.byte	0x34
	.byte	0x20
	.byte	0x31
	.byte	0x30
	.byte	0x3A
	.byte	0x35
	.byte	0x34
	.byte	0x3A
	.byte	0x32
	.byte	0x34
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
_L_scrptmat_dat_00A0:
	.long	_FontProp7x9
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
	.byte	0x64
	.byte	0x6C
	.byte	0x2E
	.byte	0x63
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
	.byte	0x31
	.byte	0x30
	.byte	0x2F
	.byte	0x30
	.byte	0x33
	.byte	0x20
	.byte	0x31
	.byte	0x37
	.byte	0x3A
	.byte	0x31
	.byte	0x30
	.byte	0x3A
	.byte	0x31
	.byte	0x37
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
_L_scrptmat_dat_00D8:
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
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
	.byte	0xFD
	.byte	0x70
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
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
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
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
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
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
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
	.byte	0xFD
	.byte	0x70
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
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0xFF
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
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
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
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0xFD
	.byte	0x70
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
	.byte	0xFF
	.byte	0xFF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0xFF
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
_L_scrptmat_dat_01D8:
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x03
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
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x05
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
	.byte	0x00
	.byte	0x00
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_scrptmat_dat_0218:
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
	.byte	0x05
	.byte	0x00
	.byte	0x06
	.byte	0x00
	.byte	0x02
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
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x02
	.byte	0x00
	.byte	0x06
	.byte	0x00
	.byte	0x07
	.byte	0x00
	.byte	0x03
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
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x03
	.byte	0x00
	.byte	0x07
	.byte	0x00
	.byte	0x04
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
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x04
	.byte	0x00
	.byte	0x07
	.byte	0x00
	.byte	0x06
	.byte	0x00
	.byte	0x05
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
	.byte	0x00
	.byte	0x00
	.byte	0x00

	.section .bss
	.align 2
lex_buffer.10:
	.space	256

CurrentFile:
	.space	8
_L_scrptmat_bss_extra_0008:
	.space	4
_L_scrptmat_bss_extra_000C:
	.space	4

