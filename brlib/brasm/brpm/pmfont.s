! ==========================================================
! Modulo: pmfont.s (Libreria: brpm)
! ==========================================================

	.global	BrFontFixed3x5
	.global	BrFontProp4x6
	.global	BrFontProp7x9
	.global	_FontFixed3x5
	.global	_FontProp4x6
	.global	_FontProp7x9
	.global	_L_pmfont_txt_0000
	.global	_L_pmfont_txt_0270
	.global	_L_pmfont_txt_0470
	.global	_L_pmfont_txt_0588
	.global	_L_pmfont_txt_093C
	.global	_L_pmfont_txt_0B3C
	.global	_L_pmfont_txt_0C54
	.global	_L_pmfont_txt_0F10

	.section .text
	.align 1
_L_pmfont_txt_0000:
	.long	0x00000000
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
	mov.b	r0,@(0,r0)
	bra	.L_txt_0150
	.short	0x0000	! raw: (slot .word 0x0000)
	.short	0x0000	! raw: .word 0x0000
	mov.l	@(32,r15),r0
	mov.l	@(32,r15),r0
	mov.l	@(0,r0),r0
	.short	0x4060	! raw: .word 0x4060
	mov.b	r0,@(32,gbr)
	mov.b	r0,@(64,gbr)
	tst	#-48,r0
	tst	r5,r0
	mov.w	.L_pool_0026,r8
	.short	0x40A0	! raw: .word 0x40a0
.L_pool_0026:
	.short	0xA040
	bra	.L_txt_002C
	.short	0x4080	! raw: .word 0x4080
.L_txt_002C:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x4080	! raw: .word 0x4080
	mov.b	r0,@(0,r8)
	shll	r0
	mov.b	r0,@(0,r4)
	.short	0x4040	! raw: .word 0x4040
	mov.b	r0,@(0,r0)
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x40A0	! raw: .word 0x40a0
	.short	0x0000	! raw: .word 0x0000
	.short	0x0040	! raw: .word 0x0040
	mov	#64,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	.short	0x4080	! raw: .word 0x4080
	.short	0x0000	! raw: .word 0x0000
	mov	#0,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r0)
	.short	0x0810	! raw: .word 0x0810
	mov.b	r4,@r0
	mov.b	r0,@(0,r0)
	mov.b	@r9,r0
	mov.w	.L_pool_0186,r0
	mov.b	@r0,r0
	mov.b	r6,@r0
	mov.b	r2,@r0
	add	#0,r0
	mov	#16,r0
	mov.b	@r8,r0
	.short	0xF000	! raw: fadd	fr0,fr0
	mov	#16,r0
	mov.b	@r1,r0
	mov	#0,r0
	mov.b	r0,@(0,r8)
	bra	.L_txt_025E
	mov.b	r0,@r0
	.short	0xF080	! raw: fadd	fr8,fr0
	mov	#16,r0
	mov	#0,r0
	mov.b	@r8,r0
	mov	#-112,r0
	mov.b	@r0,r0
	.short	0xF010	! raw: fadd	fr1,fr0
	mov.b	r4,@r0
	mov.b	r0,@(0,r0)
	mov.b	@r9,r0
	mov.b	@r9,r0
	mov.b	@r0,r0
	mov.b	@r9,r0
	add	#16,r0
	mov.b	@r0,r0
	.short	0x0080	! raw: .word 0x0080
	.short	0x0080	! raw: .word 0x0080
	.short	0x0000	! raw: .word 0x0000
	.short	0x0040	! raw: .word 0x0040
	.short	0x0040	! raw: .word 0x0040
	mov.b	r0,@(0,r0)
	mov.b	r4,@r0
.L_txt_00AA:
	mov.b	r0,@(0,r4)
	mov.b	r0,@r0
	.short	0x00E0	! raw: .word 0x00e0
	.short	0x00E0	! raw: .word 0x00e0
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r4)
	mov.b	r4,@r0
	mov.b	r0,@(0,r0)
	mov.b	r0,@(32,gbr)
	shll	r0
	shll	r0
	mov.b	@r11,r0
	bsr	.L_txt_01C6
	mov.b	@r0,r0
	mov.b	@r9,r0
	.short	0xF090	! raw: fadd	fr9,fr0
	mov.w	.L_pool_00CE,r0
	mov	#-112,r0
.L_pool_00CE:
	.short	0xE090
	mov	#0,r0
	mov.b	@r9,r0
	mov.b	r0,@(0,r9)
	mov.b	@r0,r0
	mov	#-112,r0
	mov.w	.L_pool_01FE,r0
	mov	#0,r0
	.short	0xF080	! raw: fadd	fr8,fr0
	mov	#-128,r0
	.short	0xF000	! raw: fadd	fr0,fr0
	.short	0xF080	! raw: fadd	fr8,fr0
	mov	#-128,r0
	mov.b	r0,@(0,r0)
	mov.b	@r8,r0
	bsr	.L_txt_0210
	mov.b	@r0,r0
	mov.w	.L_pool_0214,r0
	.short	0xF090	! raw: fadd	fr9,fr0
	mov.w	.L_pool_00F8,r0
	mov.b	r0,@(0,r8)
.L_pool_00F8:
	.short	0x8080
	mov.b	r0,@(0,r0)
	mov.l	r1,@(0,r0)
	mov.l	r9,@(0,r0)
	mov.b	@r0,r0
	mov.w	.L_pool_0246,r0
	mov.b	r0,@(160,gbr)
	mov.w	.L_pool_010A,r0
	mov.b	r0,@(0,r8)
.L_pool_010A:
	.short	0x8080
	.short	0xF000	! raw: fadd	fr0,fr0
	cmp/eq	#-40,r0
	.short	0xA888	! raw: bra	fffff224	(slot cmp/eq	#0,r0)
	cmp/eq	#0,r0
	mov.w	.L_pool_02B8,r0
	bsr	.L_txt_023A
	mov.w	.L_pool_011C,r0
	mov.b	@r9,r0
.L_pool_011C:
	.short	0x9090
	mov.b	@r0,r0
	mov	#-112,r0
	mov	#-128,r0
	mov.b	r0,@(0,r0)
	mov.b	@r9,r0
	mov.w	.L_pool_028C,r0
	add	#0,r0
	mov	#-112,r0
	mov	#-112,r0
	mov.w	.L_pool_0134,r0
	add	#-128,r0
.L_pool_0134:
	.short	0x6010
	mov	#0,r0
	mov	#64,r0
	.short	0x4040	! raw: .word 0x4040
	shll	r0
	mov.w	.L_pool_0262,r0
	mov.w	.L_pool_0264,r0
	mov.b	@r0,r0
	cmp/eq	#-120,r0
	mov.l	@(0,r5),r0
	mov.b	r0,@r0
	cmp/eq	#-120,r0
	.short	0xA8A8	! raw: bra	fffff2a0	(slot mov.l	@(0,r0),r0)
	mov.l	@(0,r0),r0
.L_txt_0150:
	cmp/eq	#80,r0
	mov.b	r5,@r0
	cmp/eq	#0,r0
	cmp/eq	#80,r0
	mov.b	r2,@r0
	mov.b	r0,@r0
	.short	0xF810	! raw: fadd	fr1,fr8
	mov.b	r4,@r0
	.short	0xF800	! raw: fadd	fr0,fr8
	mov.b	r0,@(128,gbr)
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,gbr)
	mov.b	r0,@(0,r4)
	mov.b	r1,@r0
	.short	0x0800	! raw: .word 0x0800
	mov.b	r0,@(64,gbr)
	.short	0x4040	! raw: .word 0x4040
	mov.b	r0,@(0,gbr)
	.short	0x40A0	! raw: .word 0x40a0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x00F0	! raw: .word 0x00f0
	mov.b	r0,@(0,r4)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_pool_0186:
	.short	0x0060
	bra	.L_txt_02CC
	mov.b	@r0,r0
	mov.b	r0,@(0,r12)
	bra	.L_txt_02D2
	mov.b	r0,@(0,gbr)
	.short	0x0060	! raw: .word 0x0060
	mov.b	r0,@(0,r8)
	mov.b	@r0,r0
	mov.b	r6,@r0
	bra	.L_txt_02DE
	mov.b	@r0,r0
	.short	0x0040	! raw: .word 0x0040
	bra	.L_txt_0324
	mov.b	@r0,r0
	.short	0x4080	! raw: .word 0x4080
	mov.b	r0,@(128,gbr)
	mov.b	r0,@(0,r0)
	.short	0x0060	! raw: .word 0x0060
	.short	0xA060	! raw: bra	00000270	(slot mov.b	r4,@r0)
	mov.b	r4,@r0
	mov.b	r0,@(0,r12)
	bra	.L_txt_02F6
	bra	.L_txt_01B8
	mov.b	r0,@(0,r0)
.L_txt_01B8:
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
	shll	r0
	.short	0x4040	! raw: .word 0x4040
	.short	0x4080	! raw: .word 0x4080
	mov.b	r0,@(0,r10)
	mov.b	r0,@(192,gbr)
.L_txt_01C6:
	bra	.L_txt_01CA
	mov.b	r0,@(0,r8)
.L_txt_01CA:
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
	.short	0x00D0	! raw: .word 0x00d0
	.short	0xA8A8	! raw: bra	fffff324	(slot bra	fffff1d6)
	.short	0xA800	! raw: (slot bra	fffff1d6)
	.short	0x00C0	! raw: .word 0x00c0
	bra	.L_txt_031A
	bra	.L_txt_01DC
	.short	0x0040	! raw: .word 0x0040
.L_txt_01DC:
	bra	.L_txt_0320
	shll	r0
	.short	0x00C0	! raw: .word 0x00c0
	bra	.L_txt_0326
	mov.b	r0,@(128,gbr)
	.short	0x0060	! raw: .word 0x0060
	bra	.L_txt_032C
	mov.b	@r2,r0
	.short	0x0060	! raw: .word 0x0060
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
	.short	0x0060	! raw: .word 0x0060
	mov.b	r0,@(32,gbr)
	mov.b	r0,@(0,gbr)
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x4040	! raw: .word 0x4040
	shll	r0
.L_pool_01FE:
	.short	0x00A0
	bra	.L_txt_0344
	mov.b	@r0,r0
	.short	0x00A0	! raw: .word 0x00a0
	bra	.L_txt_028A
	shll	r0
	.short	0x00A8	! raw: .word 0x00a8
	.short	0xA8A8	! raw: bra	fffff360	(slot mov.l	@(0,r0),r0)
	mov.l	@(0,r0),r0
.L_txt_0210:
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x4040	! raw: .word 0x4040
.L_pool_0214:
	.short	0xA000
	.short	0x00A0	! raw: (slot .word 0x00a0)
.L_txt_0218:
	bra	.L_txt_02DC
	mov.b	r4,@r0
	.short	0x00E0	! raw: .word 0x00e0
	mov.b	r12,@r0
	mov	#0,r0
	mov.b	r4,@r0
	mov.b	r0,@(64,gbr)
	mov.b	r0,@r0
	mov.b	r0,@(0,r8)
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r0)
	mov.b	r0,@(0,r4)
	mov.b	@r4,r0
	mov.b	r0,@(0,r0)
	mov.l	@(0,r10),r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_023A:
	.short	0x00E0	! raw: .word 0x00e0
	mov	#-32,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0240:
	.short	0x00A0
	.short	0x40A0	! raw: .word 0x40a0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0246:
	.short	0x0008
	mov.l	r10,@(0,r0)
	shll	r0
	.short	0x0040	! raw: .word 0x0040
	mov	#64,r0
	shll	r0
	.short	0x0040	! raw: .word 0x0040
	.short	0x40E0	! raw: .word 0x40e0
	shll	r0
	.short	0x0020	! raw: .word 0x0020
	.short	0xF020	! raw: fadd	fr2,fr0
	.short	0x0000	! raw: .word 0x0000
.L_txt_025E:
	.short	0x0040	! raw: .word 0x0040
	.short	0xF040	! raw: fadd	fr4,fr0
.L_pool_0262:
	.short	0x0000
.L_pool_0264:
	.short	0xF0F0
	.short	0xF0F0	! raw: fadd	fr15,fr0
	.short	0xF0F0	! raw: fadd	fr15,fr0
	bra	.L_txt_02EE
	.short	0x4040	! raw: (slot .word 0x4040)
	.short	0x40A0	! raw: .word 0x40a0
_L_pmfont_txt_0270:
	.long	0x00000000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_028A:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_pool_028C:
	.short	0x0000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mov.l	r0,@(r0,r0)
	mov.b	@(r0,r0),r0
	stc	gbr,r0
.L_pool_02B8:
	.short	0x0018
	mov.l	@(r0,r1),r0
	mov.b	r2,@(r0,r0)
	sts	pr,r0
	.short	0x0030	! raw: .word 0x0030
	mov.l	r3,@(r0,r0)
	mov.b	@(r0,r3),r0
	stc	spc,r0
	.short	0x0048	! raw: clrs
	mov.l	@(r0,r4),r0
.L_txt_02CC:
	mov.b	r5,@(r0,r0)
	sts	fpul,r0
	.short	0x0060	! raw: .word 0x0060
.L_txt_02D2:
	mov.l	r6,@(r0,r0)
	mov.b	@(r0,r6),r0
	stc	r7_bank,r0
	.short	0x0078	! raw: .word 0x0078
	mov.l	@(r0,r7),r0
.L_txt_02DC:
	mov.b	r8,@(r0,r0)
.L_txt_02DE:
	.short	0x008A	! raw: .word 0x008a
	.short	0x0090	! raw: .word 0x0090
	mov.l	r9,@(r0,r0)
	mov.b	@(r0,r9),r0
	stc	r2_bank,r0
	.short	0x00A8	! raw: .word 0x00a8
	mov.l	@(r0,r10),r0
	mov.b	r11,@(r0,r0)
.L_txt_02EE:
	.short	0x00BA	! raw: .word 0x00ba
	.short	0x00C0	! raw: .word 0x00c0
	mov.l	r12,@(r0,r0)
	mov.b	@(r0,r12),r0
.L_txt_02F6:
	stc	r5_bank,r0
	.short	0x00D8	! raw: .word 0x00d8
	mov.l	@(r0,r13),r0
	mov.b	r14,@(r0,r0)
	.short	0x00EA	! raw: .word 0x00ea
	.short	0x00F0	! raw: .word 0x00f0
	mov.l	r15,@(r0,r0)
	mov.b	@(r0,r15),r0
	stc	sr,r1
	.short	0x0108	! raw: .word 0x0108
	mov.l	@(r0,r0),r1
	mov.b	r1,@(r0,r1)
	sts	macl,r1
	.short	0x0120	! raw: .word 0x0120
	mov.l	r2,@(r0,r1)
	mov.b	@(r0,r2),r1
	stc	ssr,r1
	.short	0x0138	! raw: .word 0x0138
.L_txt_031A:
	mov.l	@(r0,r3),r1
	mov.b	r4,@(r0,r1)
	.short	0x014A	! raw: .word 0x014a
.L_txt_0320:
	.short	0x0150	! raw: .word 0x0150
	mov.l	r5,@(r0,r1)
.L_txt_0324:
	mov.b	@(r0,r5),r1
.L_txt_0326:
	stc	r6_bank,r1
	.short	0x0168	! raw: .word 0x0168
	mov.l	@(r0,r6),r1
.L_txt_032C:
	mov.b	r7,@(r0,r1)
	.short	0x017A	! raw: .word 0x017a
	.short	0x0180	! raw: .word 0x0180
	mov.l	r8,@(r0,r1)
	mov.b	@(r0,r8),r1
	stc	r1_bank,r1
	.short	0x0198	! raw: .word 0x0198
	mov.l	@(r0,r9),r1
	mov.b	r10,@(r0,r1)
	.short	0x01AA	! raw: .word 0x01aa
	.short	0x01B0	! raw: .word 0x01b0
	mov.l	r11,@(r0,r1)
.L_txt_0344:
	mov.b	@(r0,r11),r1
	stc	r4_bank,r1
	.short	0x01C8	! raw: .word 0x01c8
	mov.l	@(r0,r12),r1
	mov.b	r13,@(r0,r1)
	.short	0x01DA	! raw: .word 0x01da
	.short	0x01E0	! raw: .word 0x01e0
	mov.l	r14,@(r0,r1)
	mov.b	@(r0,r14),r1
	stc	r7_bank,r1
	.short	0x01F8	! raw: .word 0x01f8
	mov.l	@(r0,r15),r1
	mov.b	r0,@(r0,r2)
	sts	mach,r2
	.short	0x0210	! raw: .word 0x0210
	mov.l	r1,@(r0,r2)
	mov.b	@(r0,r1),r2
	stc	vbr,r2
	.short	0x0228	! raw: .word 0x0228
	mov.l	@(r0,r2),r2
	mov.b	r3,@(r0,r2)
	mov.b	r6,@(r0,r2)
	.short	0x0240	! raw: .word 0x0240
	mov.l	r4,@(r0,r2)
	mov.b	@(r0,r4),r2
	stc	r5_bank,r2
	mov.l	@(r0,r5),r2
	.short	0x0258	! raw: .word 0x0258
	.short	0x023A	! raw: .word 0x023a
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	sts	fpscr,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_pmfont_txt_0470:
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	.short	0x0201	! raw: .word 0x0201
	mov.w	r0,@(r0,r3)
	mov.w	r0,@(r0,r3)
	stc	sr,r3
	stc	sr,r2
	bsrf	r3
	bsrf	r2
	mov.w	r0,@(r0,r2)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	stc	sr,r1
	bsrf	r3
	bsrf	r3
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	.short	0x0401	! raw: .word 0x0401
	mov.b	r0,@(r0,r4)
	mov.w	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r4)
	mov.b	r0,@(r0,r3)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	stc	sr,r5
	stc	sr,r5
	mov.b	r0,@(r0,r3)
	bsrf	r2
	bsrf	r3
	bsrf	r3
	bsrf	r2
	.short	0x0301	! raw: .word 0x0301
	bsrf	r2
	mov.w	r0,@(r0,r1)
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	mov.w	r0,@(r0,r3)
	bsrf	r3
	bsrf	r3
	bsrf	r1
	mov.b	r0,@(r0,r4)
	mov.w	r0,@(r0,r3)
	bsrf	r3
	mov.b	r0,@(r0,r4)
	stc	sr,r3
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	bsrf	r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
	stc	sr,r2
_FontProp4x6:
	.short	0x0000	! raw: .word 0x0000
	.short	0x0001	! raw: .word 0x0001
	mov.b	r0,@(r0,r0)
	mov.l	r0,@(r0,r0)
	mov.w	r0,@(r0,r0)
	mul.l	r0,r0
	stc	sr,r6
	add	#-60,r6
	stc	sr,r6
	add	#-60,r4
	stc	sr,r6
	add	#84,r2
_L_pmfont_txt_0588:
	.long	0x00000000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	.short	0x0080	! raw: .word 0x0080
	.short	0x0000	! raw: .word 0x0000
	bra	.L_txt_06DE
	bra	.L_txt_05A0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_05A0:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0050	! raw: .word 0x0050
	mov.l	@(32,r15),r0
	mov.l	@(32,r15),r0
	mov.l	@(0,r5),r0
	.short	0x0000	! raw: .word 0x0000
	mov.b	r7,@r0
	mov.b	r0,@(0,r7)
	.short	0x0870	! raw: .word 0x0870
	mov.b	r0,@r0
	stc	spc,r0
	bra	.L_txt_0E4A
	mov.l	r2,@(16,r0)
	.short	0x4A84	! raw: .word 0x4a84
	.short	0x0000	! raw: .word 0x0000
	mov.b	r5,@r0
	mov.b	r6,@r0
	mov.w	.L_pool_06E6,r8
	mov.b	@r0,r8
	.short	0x0040	! raw: .word 0x0040
	mov.b	r0,@(0,r0)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mov.b	r4,@r0
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r4)
	mov.b	r0,@r0
	.short	0x0080	! raw: .word 0x0080
	shal	r0
	mov.b	r2,@r0
	.short	0x4080	! raw: .word 0x4080
	.short	0x0000	! raw: .word 0x0000
	mov.l	@(0,r2),r0
	.short	0xF820	! raw: fadd	fr2,fr8
	mov.l	@(0,r0),r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	mov.b	r2,@r0
	.short	0xF820	! raw: fadd	fr2,fr8
	mov.b	r0,@r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x4080	! raw: .word 0x4080
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0xF800	! raw: fadd	fr0,fr8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	shll	r0
	stc	sr,r0
	.short	0x0408	! raw: .word 0x0408
	mov.l	r2,@(0,r0)
	.short	0x4080	! raw: .word 0x4080
	.short	0x0000	! raw: .word 0x0000
	add	#-120,r0
	cmp/eq	#-120,r0
	cmp/eq	#-120,r0
	add	#0,r0
	.short	0x0020	! raw: .word 0x0020
	mov.b	@r2,r0
	mov.b	r2,@r0
	mov.b	r7,@r0
	.short	0x0000	! raw: .word 0x0000
	add	#-120,r0
	.short	0x0810	! raw: .word 0x0810
	mov.b	r4,@r0
	.short	0xF800	! raw: fadd	fr0,fr8
	.short	0x0070	! raw: .word 0x0070
	cmp/eq	#8,r0
	sub	r0,r0
	cmp/eq	#112,r0
	.short	0x0000	! raw: .word 0x0000
	mov.l	r3,@(0,r0)
	mov.l	@(0,r9),r0
	.short	0xF810	! raw: fadd	fr1,fr8
	mov.l	r0,@(0,r0)
	.short	0x00F8	! raw: .word 0x00f8
	mov.b	r0,@(0,r15)
	.short	0x0808	! raw: .word 0x0808
	cmp/eq	#112,r0
	.short	0x0000	! raw: .word 0x0000
	cmp/eq	r4,r0
	mov.b	r0,@(0,r15)
	cmp/eq	#-120,r0
	add	#0,r0
	.short	0x00F8	! raw: .word 0x00f8
	.short	0x0808	! raw: .word 0x0808
	mov.l	r1,@(0,r0)
	mov.b	r2,@r0
	.short	0x0000	! raw: .word 0x0000
	add	#-120,r0
	cmp/eq	#112,r0
	cmp/eq	#-120,r0
	add	#0,r0
	.short	0x0070	! raw: .word 0x0070
	cmp/eq	#-120,r0
	add	#8,r8
	mov.l	r6,@(0,r0)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0040	! raw: .word 0x0040
	.short	0x0000	! raw: .word 0x0000
	shll	r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	shll	r0
	.short	0x0040	! raw: .word 0x0040
	mov.b	r0,@(0,r0)
	mov.l	r2,@(0,r0)
	.short	0x4080	! raw: .word 0x4080
	shal	r0
	mov.l	r0,@(0,r0)
	.short	0x0000	! raw: .word 0x0000
	.short	0x00F8	! raw: .word 0x00f8
	.short	0x0000	! raw: .word 0x0000
	.short	0xF800	! raw: fadd	fr0,fr8
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r4)
	mov.b	r1,@r0
	mov.b	r4,@r0
	mov.b	r0,@(0,r0)
	.short	0x0070	! raw: .word 0x0070
	cmp/eq	#8,r0
	mov.l	r2,@(0,r0)
	.short	0x0020	! raw: .word 0x0020
	.short	0x0000	! raw: .word 0x0000
	add	#-124,r8
	bra	.L_txt_0FF6
	.short	0xB880	! raw: (slot bsr	fffff7b0)
	add	#0,r8
	.short	0x0020	! raw: .word 0x0020
	mov.l	@(32,r8),r0
	cmp/eq	#-8,r0
	cmp/eq	#-120,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0xF088	! raw: fmov.s	@r8,fr0
	cmp/eq	#-16,r0
	cmp/eq	#-120,r0
	.short	0xF000	! raw: fadd	fr0,fr0
	.short	0x0038	! raw: ldtlb
	.short	0x4480	! raw: .word 0x4480
	mov.b	r0,@(0,r8)
	.short	0x4438	! raw: .word 0x4438
	.short	0x0000	! raw: .word 0x0000
	.short	0xF088	! raw: fmov.s	@r8,fr0
	mov.b	@(4,r8),r0
	mov.b	@(8,r8),r0
	.short	0xF000	! raw: fadd	fr0,fr0
	.short	0x00F8	! raw: .word 0x00f8
	mov.b	r0,@(0,r8)
	mov	#-128,r0
	mov.b	r0,@(8,r15)
	.short	0x0000	! raw: .word 0x0000
.L_txt_06DE:
	.short	0xF880	! raw: fadd	fr8,fr8
	mov.b	r0,@(0,r14)
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
.L_pool_06E6:
	.short	0x0038
	.short	0x4480	! raw: .word 0x4480
	mov.b	r0,@(12,r8)
	.short	0x443C	! raw: shad	r3,r4
	.short	0x0000	! raw: .word 0x0000
	mov.b	@(4,r8),r0
	mov.b	@(12,r15),r0
	mov.b	@(4,r8),r0
	mov.b	@(0,r0),r0
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	.short	0x0000	! raw: .word 0x0000
	.short	0x0808	! raw: .word 0x0808
	.short	0x0808	! raw: .word 0x0808
	.short	0x0888	! raw: .word 0x0888
	add	#0,r0
	.short	0x0088	! raw: .word 0x0088
	mov.w	.L_pool_0850,r0
	mov.b	r0,@(160,gbr)
	mov.w	.L_pool_0824,r0
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	.short	0xF800	! raw: fadd	fr0,fr8
	stc	r0_bank,r0
	mov.l	@(680,gbr),r0
	mov.w	.L_pool_0828,r2
	.short	0x8282	! raw: .word 0x8282
	.short	0x0000	! raw: .word 0x0000
	.short	0x82C2	! raw: .word 0x82c2
	bra	.L_txt_0C50
	.short	0x8A86	! raw: (slot .word 0x8a86)
	.short	0x0200	! raw: .word 0x0200
	.short	0x0038	! raw: ldtlb
	.short	0x4482	! raw: .word 0x4482
	.short	0x8282	! raw: .word 0x8282
	.short	0x4438	! raw: .word 0x4438
	.short	0x0000	! raw: .word 0x0000
	.short	0xF088	! raw: fmov.s	@r8,fr0
	cmp/eq	#-16,r0
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r0)
	.short	0x0038	! raw: ldtlb
	.short	0x4482	! raw: .word 0x4482
	.short	0x8282	! raw: .word 0x8282
	.short	0x4438	! raw: .word 0x4438
	.short	0x0E00	! raw: .word 0x0e00
	.short	0xF088	! raw: fmov.s	@r8,fr0
	cmp/eq	#-16,r0
	bra	.L_txt_0872
	cmp/eq	#0,r0
	.short	0x0070	! raw: .word 0x0070
	cmp/eq	#-128,r0
	add	#8,r0
	cmp/eq	#112,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0xFE10	! raw: fadd	fr1,fr14
	mov.l	r1,@(0,r0)
	mov.l	r1,@(0,r0)
	mov.l	r0,@(0,r0)
	.short	0x0088	! raw: .word 0x0088
	cmp/eq	#-120,r0
	cmp/eq	#-120,r0
	cmp/eq	#112,r0
	.short	0x0000	! raw: .word 0x0000
	cmp/eq	#-120,r0
	cmp/eq	#-120,r0
	cmp/eq	#80,r0
	mov.b	r0,@r0
	.short	0x0088	! raw: .word 0x0088
	mov.b	r0,@(8,r8)
	mov.b	r0,@(8,r8)
	mov.b	r0,@(8,r8)
	mov.b	r0,@(8,r8)
	mov.b	r0,@(5,r5)
	stc	vbr,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	stc	r0_bank,r0
	shll16	r4
	mov.l	r2,@(32,r0)
	.short	0x4482	! raw: .word 0x4482
	.short	0x0000	! raw: .word 0x0000
	.short	0x8244	! raw: .word 0x8244
	mov.b	r1,@r8
	mov.l	r1,@(0,r0)
	mov.l	r0,@(0,r0)
	mov.b	@(r0,r15),r0
	.short	0x0408	! raw: .word 0x0408
	mov.l	r2,@(0,r0)
	.short	0x40FC	! raw: shad	r15,r0
	.short	0x0000	! raw: .word 0x0000
	mov	#-128,r0
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	mov	#0,r0
	.short	0x0080	! raw: .word 0x0080
	shal	r0
	mov.l	r0,@(32,r0)
	stc	sr,r4
	.short	0x0000	! raw: .word 0x0000
	mov	#32,r0
	mov.b	r2,@r0
	mov.b	r2,@r0
	mov	#0,r0
	.short	0x0020	! raw: .word 0x0020
	mov.l	@(32,r8),r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	.short	0xFC80	! raw: fadd	fr8,fr12
	shll	r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#8,r0
	add	#-120,r8
	add	#0,r8
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r15)
	cmp/eq	#-120,r0
	cmp/eq	#112,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#-128,r0
	mov.b	r0,@(0,r8)
	add	#0,r0
	clrt
	.short	0x0878	! raw: .word 0x0878
	cmp/eq	#-120,r0
	cmp/eq	#120,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#-120,r0
	.short	0xF880	! raw: fadd	fr8,fr8
	add	#0,r0
	.short	0x0030	! raw: .word 0x0030
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x4040	! raw: .word 0x4040
	.short	0x4040	! raw: .word 0x4040
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#-120,r0
	cmp/eq	#-120,r0
	add	#8,r8
	add	#-128,r0
	mov.b	r0,@(0,r15)
	cmp/eq	#-120,r0
	cmp/eq	#-120,r0
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(0,r0)
.L_pool_0824:
	.short	0x8080
	mov.b	r0,@(0,r8)
.L_pool_0828:
	.short	0x8000
	.short	0x0040	! raw: .word 0x0040
	.short	0x0040	! raw: .word 0x0040
	.short	0x4040	! raw: .word 0x4040
	.short	0x4040	! raw: .word 0x4040
	.short	0x4080	! raw: .word 0x4080
	mov.b	r0,@(0,r8)
	mov.w	.L_pool_097A,r0
	mov.b	r0,@(160,gbr)
	mov.w	.L_pool_083E,r0
	.short	0x0080	! raw: .word 0x0080
.L_pool_083E:
	.short	0x8080
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	mov	#-110,r12
	mov.w	.L_pool_0972,r2
	mov.w	.L_pool_0850,r2
	.short	0x0000	! raw: .word 0x0000
.L_pool_0850:
	.short	0x00B0
	tst	#-120,r0
	cmp/eq	#-120,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#-120,r0
	cmp/eq	#-120,r0
	add	#0,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x00F0	! raw: .word 0x00f0
	cmp/eq	#-120,r0
	cmp/eq	#-16,r0
	mov.b	r0,@(0,r8)
	.short	0x0000	! raw: .word 0x0000
	add	#-120,r8
	cmp/eq	#-120,r0
	add	#8,r8
.L_txt_0872:
	.short	0x0800	! raw: .word 0x0800
	.short	0x00B0	! raw: .word 0x00b0
	mov.b	r0,@(128,gbr)
	mov.b	r0,@(0,r8)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#-128,r0
	add	#8,r0
	add	#0,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x4040	! raw: .word 0x4040
	.short	0x4030	! raw: .word 0x4030
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	cmp/eq	#-120,r0
	cmp/eq	#-104,r0
	mov.b	@r0,r8
	.short	0x0000	! raw: .word 0x0000
	.short	0x0088	! raw: .word 0x0088
	cmp/eq	#-120,r0
	mov.l	@(0,r2),r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	mov.w	.L_pool_09CA,r2
	mov.w	.L_pool_09CC,r2
	mov.b	@r0,r12
	.short	0x0000	! raw: .word 0x0000
	.short	0x0088	! raw: .word 0x0088
	mov.l	@(0,r2),r0
	mov.l	@(32,r8),r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	cmp/eq	#-120,r0
	cmp/eq	#-120,r0
	add	#8,r8
	add	#0,r0
	.short	0x00F8	! raw: .word 0x00f8
	mov.l	r2,@(0,r0)
	.short	0x40F8	! raw: .word 0x40f8
	.short	0x0000	! raw: .word 0x0000
	cmp/eq	r4,r0
	.short	0x4080	! raw: .word 0x4080
	.short	0x4040	! raw: .word 0x4040
	cmp/eq	r0,r0
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r8)
	.short	0x0080	! raw: .word 0x0080
	mov.b	r0,@(0,r8)
	.short	0x0000	! raw: .word 0x0000
	mov.b	r0,@(32,gbr)
	mov.b	r1,@r0
	mov.b	r2,@r0
	mov.b	r0,@(0,gbr)
	mov.l	r7,@(r0,r0)
	mov.l	.L_pool_08E4,r12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_pool_08E4:
	.long	0x00000000
	.short	0x0078	! raw: .word 0x0078
	.short	0xFCFC	! raw: fmov	fr15,fr12
	.short	0xFC78	! raw: fmov.s	@r7,fr12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	shll16	r4
	mov.l	r2,@(32,r0)
	shll	r4
	.short	0x0000	! raw: .word 0x0000
	stc	sr,r0
	.short	0x0488	! raw: .word 0x0488
	mov.l	@(0,r2),r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x0010	! raw: .word 0x0010
	add	r7,r8
	.short	0xFE38	! raw: fmov.s	@r3,fr14
	sub	r3,r8
	.short	0x0000	! raw: .word 0x0000
	sub	r3,r8
	addc	r15,r8
	add	#56,r12
	mov.l	r0,@(0,r0)
	.short	0x0010	! raw: .word 0x0010
	mov.l	r15,@(48,r8)
	.short	0xFEFC	! raw: fmov	fr15,fr14
	mov.l	r1,@(0,r8)
	.short	0x0000	! raw: .word 0x0000
	mov.l	r3,@(0,r0)
	add	#-2,r14
	add	#48,r14
	mov.l	r0,@(0,r0)
	mov.l	@(r0,r15),r0
	.short	0xFEFE	! raw: fmac	fr0,fr15,fr14
	.short	0xFEFE	! raw: fmac	fr0,fr15,fr14
	.short	0xFEFE	! raw: fmac	fr0,fr15,fr14
	.short	0x0000	! raw: .word 0x0000
	bra	.L_txt_09B4
	.short	0x4040	! raw: (slot .word 0x4040)
	.short	0x4040	! raw: .word 0x4040
	.short	0x4040	! raw: .word 0x4040
	.short	0xA000	! raw: bra	0000093c	(slot .word 0x0000)
	.short	0x0000	! raw: (slot .word 0x0000)
_L_pmfont_txt_093C:
	.long	0x00000000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_pool_0972:
	.short	0x0000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_pool_097A:
	.short	0x0000
	.short	0x0000	! raw: .word 0x0000
	nop
	stc	gbr,r0
	sleep
	mov.b	r2,@(r0,r0)
	mov.w	@(r0,r2),r0
	mov.l	r3,@(r0,r0)
	mac.l	@r3+,@r0+
	.short	0x0048	! raw: clrs
	.short	0x0051	! raw: .word 0x0051
	sts	fpul,r0
	.short	0x0063	! raw: .word 0x0063
	mov.b	@(r0,r6),r0
	mov.w	r7,@(r0,r0)
	mov.l	@(r0,r7),r0
	mul.l	r8,r0
	.short	0x0090	! raw: .word 0x0090
	.short	0x0099	! raw: .word 0x0099
	stc	r2_bank,r0
	.short	0x00AB	! raw: .word 0x00ab
	mov.b	r11,@(r0,r0)
	mov.w	@(r0,r11),r0
	mov.l	r12,@(r0,r0)
	mac.l	@r12+,@r0+
	.short	0x00D8	! raw: .word 0x00d8
	.short	0x00E1	! raw: .word 0x00e1
	.short	0x00EA	! raw: .word 0x00ea
	.short	0x00F3	! raw: .word 0x00f3
.L_txt_09B4:
	mov.b	@(r0,r15),r0
	mov.w	r0,@(r0,r1)
	mov.l	@(r0,r0),r1
	mul.l	r1,r1
	.short	0x0120	! raw: .word 0x0120
	movt	r1
	stc	ssr,r1
	.short	0x013B	! raw: .word 0x013b
	mov.b	r4,@(r0,r1)
	mov.w	@(r0,r4),r1
	mov.l	r5,@(r0,r1)
.L_pool_09CA:
	.short	0x015F
.L_pool_09CC:
	.short	0x0168
	.short	0x0171	! raw: .word 0x0171
	.short	0x017A	! raw: .word 0x017a
	.short	0x0183	! raw: pref	@r1
	mov.b	@(r0,r8),r1
	mov.w	r9,@(r0,r1)
	mov.l	@(r0,r9),r1
	mul.l	r10,r1
	.short	0x01B0	! raw: .word 0x01b0
	.short	0x01B9	! raw: .word 0x01b9
	stc	r4_bank,r1
	.short	0x01CB	! raw: .word 0x01cb
	mov.b	r13,@(r0,r1)
	mov.w	@(r0,r13),r1
	mov.l	r14,@(r0,r1)
	mac.l	@r14+,@r1+
	.short	0x0201	! raw: .word 0x0201
	sts	mach,r2
	.short	0x0213	! raw: .word 0x0213
	mov.b	@(r0,r1),r2
	mov.w	r2,@(r0,r2)
	mov.l	@(r0,r2),r2
	mul.l	r3,r2
	.short	0x0240	! raw: .word 0x0240
	.short	0x0249	! raw: .word 0x0249
	stc	r5_bank,r2
	.short	0x025B	! raw: .word 0x025b
	mov.b	r6,@(r0,r2)
	mov.w	@(r0,r6),r2
	mov.l	r7,@(r0,r2)
	mac.l	@r7+,@r2+
	.short	0x0288	! raw: .word 0x0288
	.short	0x0291	! raw: .word 0x0291
	.short	0x029A	! raw: .word 0x029a
	.short	0x02A3	! raw: .word 0x02a3
	mov.b	@(r0,r10),r2
	mov.w	r11,@(r0,r2)
	mov.l	@(r0,r11),r2
	mul.l	r12,r2
	.short	0x02D0	! raw: .word 0x02d0
	.short	0x02D9	! raw: .word 0x02d9
	stc	r6_bank,r2
	.short	0x02EB	! raw: .word 0x02eb
	mov.b	r15,@(r0,r2)
	mov.w	@(r0,r15),r2
	mov.l	r0,@(r0,r3)
	mac.l	@r0+,@r3+
	.short	0x0318	! raw: .word 0x0318
	.short	0x0321	! raw: .word 0x0321
	sts	pr,r3
	.short	0x0333	! raw: .word 0x0333
	mov.b	@(r0,r3),r3
	mov.w	r4,@(r0,r3)
	mov.l	@(r0,r4),r3
	mul.l	r5,r3
	mac.l	@r9+,@r3+
	.short	0x0369	! raw: .word 0x0369
	stc	r7_bank,r3
	.short	0x037B	! raw: .word 0x037b
	mov.b	r8,@(r0,r3)
	mov.l	r9,@(r0,r3)
	mov.w	@(r0,r8),r3
	.short	0x0360	! raw: .word 0x0360
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x03A8	! raw: .word 0x03a8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_pmfont_txt_0B3C:
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	.short	0x0301	! raw: .word 0x0301
	mov.w	r0,@(r0,r3)
	mul.l	r0,r5
	stc	sr,r5
	bsrf	r3
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r2)
	mul.l	r0,r2
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	stc	sr,r2
	mov.w	r0,@(r0,r4)
	mov.w	r0,@(r0,r4)
	mov.w	r0,@(r0,r6)
	mov.l	r0,@(r0,r5)
	mov.w	r0,@(r0,r6)
	mov.l	r0,@(r0,r5)
	.short	0x0601	! raw: .word 0x0601
	mov.w	r0,@(r0,r5)
	mul.l	r0,r5
	mul.l	r0,r7
	mul.l	r0,r5
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r7)
	.short	0x0509	! raw: .word 0x0509
	mul.l	r0,r7
	bsrf	r6
	bsrf	r7
	mov.l	r0,@(r0,r5)
	mov.w	r0,@(r0,r2)
	mov.b	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r4)
	.short	0x0501	! raw: .word 0x0501
	mov.b	r0,@(r0,r2)
	mul.l	r0,r1
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r5)
	mov.w	r0,@(r0,r4)
	mov.w	r0,@(r0,r4)
	mul.l	r0,r5
	mov.w	r0,@(r0,r5)
	mov.b	r0,@(r0,r5)
	mov.b	r0,@(r0,r1)
	mul.l	r0,r7
	mul.l	r0,r7
	mul.l	r0,r7
	mul.l	r0,r7
	bsrf	r6
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
	bsrf	r3
_FontProp7x9:
	.short	0x0000	! raw: (slot .word 0x0000)
	.short	0x0001	! raw: .word 0x0001
	mul.l	r0,r0
	nop
	clrt
	sts	mach,r0
	stc	sr,r6
	add	#-112,r13
	stc	sr,r6
	add	#-112,r11
.L_txt_0C50:
	stc	sr,r6
	add	#-36,r7
_L_pmfont_txt_0C54:
	.long	0x00000000
	.short	0x0040	! raw: .word 0x0040
	.short	0x4040	! raw: .word 0x4040
	.short	0x0040	! raw: .word 0x0040
	bra	.L_txt_0DA2
	.short	0x0000	! raw: (slot .word 0x0000)
	.short	0x0060	! raw: .word 0x0060
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x40A0	! raw: .word 0x40a0
	mov.b	r4,@r0
	mov.b	r0,@(0,r10)
	.short	0x40A0	! raw: .word 0x40a0
	.short	0xA040	! raw: bra	00000cf8	(slot bra	00000cfa)
	bra	.L_txt_0CFA
	mov.b	r0,@(0,r0)
	.short	0x0000	! raw: .word 0x0000
	mov.b	r4,@r0
	.short	0x4040	! raw: .word 0x4040
	mov.b	r8,@r0
	.short	0x4040	! raw: .word 0x4040
	.short	0x4080	! raw: .word 0x4080
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x40A0	! raw: .word 0x40a0
	.short	0x0000	! raw: .word 0x0000
	.short	0x40E0	! raw: .word 0x40e0
	shll	r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x0040	! raw: .word 0x0040
	mov.b	r0,@(0,r0)
	.short	0x00E0	! raw: .word 0x00e0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	shal	r0
	mov.b	r4,@r0
	mov.b	r0,@(0,r8)
	mov	#-96,r0
	bra	.L_txt_0DEA
	mov	#-64,r0
	.short	0x4040	! raw: .word 0x4040
	.short	0x40E0	! raw: .word 0x40e0
	mov	#32,r0
	mov	#-128,r0
	mov	#-32,r0
	mov.b	r6,@r0
	mov.b	r14,@r0
	mov.b	r0,@(0,r8)
	bra	.L_txt_0E7E
	mov.b	r14,@r0
	mov.b	r0,@(0,r14)
	mov.b	r14,@r0
	mov	#-128,r0
	mov	#-96,r0
	mov	#-32,r0
	mov.b	r2,@r0
	mov.b	r2,@r0
	mov	#-96,r0
	mov	#-96,r0
	mov	#-32,r0
	bra	.L_txt_0E96
	mov.b	r14,@r0
	.short	0x0040	! raw: .word 0x0040
	.short	0x0040	! raw: .word 0x0040
	.short	0x0000	! raw: .word 0x0000
	shll	r0
	.short	0x4080	! raw: .word 0x4080
	mov.b	r4,@r0
	mov.b	r0,@(0,r4)
	mov.b	r0,@r0
	mov	#0,r0
	mov	#0,r0
	mov.b	r0,@(0,r4)
	mov.b	r4,@r0
	mov.b	r0,@(0,r14)
	mov.b	r6,@r0
	.short	0x0040	! raw: .word 0x0040
	mov	#-96,r0
	bra	.L_txt_0DFA
	mov	#64,r0
.L_txt_0CFA:
	bra	.L_txt_0E3E
	mov	#-96,r0
	mov.b	r0,@(160,gbr)
	mov.b	r0,@(160,gbr)
	mov.b	r0,@(96,gbr)
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r6)
	mov.b	r0,@(160,gbr)
	bra	.L_txt_0E4E
	mov.b	r0,@(224,gbr)
	mov.b	r0,@(0,r12)
	mov.b	r0,@(0,r14)
	mov	#-128,r0
	mov.b	r0,@(128,gbr)
	mov.b	r0,@(0,r6)
	mov.b	r0,@(0,r10)
	bra	.L_txt_0DDE
	bra	.L_txt_0E60
	mov	#-96,r0
	bra	.L_txt_0EE4
	.short	0x4040	! raw: (slot .word 0x4040)
	.short	0x40E0	! raw: .word 0x40e0
	mov	#64,r0
	.short	0x4040	! raw: .word 0x4040
	mov.b	r0,@(160,gbr)
	mov	#-64,r0
	mov	#-96,r0
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
	mov	#-96,r0
	mov	#-32,r0
	bra	.L_txt_0E7C
	bra	.L_txt_0EFE
	mov	#-32,r0
	bra	.L_txt_0DC2
	bra	.L_txt_0E84
	bra	.L_txt_0DC6
	mov.b	r0,@(160,gbr)
	mov.b	r0,@(128,gbr)
	mov.b	r0,@(0,r4)
	bra	.L_txt_0E8E
	.short	0xA060	! raw: (slot bra	00000e10)
	mov.b	r0,@(160,gbr)
	mov.b	r0,@(160,gbr)
	.short	0xA060	! raw: bra	00000e16	(slot mov.b	r0,@(0,r4))
	mov.b	r0,@(0,r4)
	mov.b	r12,@r0
	mov	#64,r0
	.short	0x4040	! raw: .word 0x4040
	.short	0x40A0	! raw: .word 0x40a0
	bra	.L_txt_0EA2
	bra	.L_txt_0F24
	bra	.L_txt_0EA6
	bra	.L_txt_0EA8
	.short	0x40A0	! raw: .word 0x40a0
	bra	.L_txt_0F2C
	mov	#-96,r0
	bra	.L_txt_0EB0
	.short	0x40A0	! raw: (slot .word 0x40a0)
	bra	.L_txt_0EB4
	bra	.L_txt_0F36
	.short	0x4040	! raw: .word 0x4040
	mov	#32,r0
	.short	0x4080	! raw: .word 0x4080
	mov	#-32,r0
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r14)
	mov.b	r0,@(0,r8)
	shal	r0
	mov.b	r14,@r0
	mov.b	r2,@r0
	mov.b	r14,@r0
	.short	0x40A0	! raw: .word 0x40a0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	.short	0x00E0	! raw: .word 0x00e0
	shal	r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x0060	! raw: .word 0x0060
	.short	0x40C0	! raw: .word 0x40c0
	.short	0x4060	! raw: .word 0x4060
	mov.b	r0,@(0,r8)
	mov.b	r0,@(0,r8)
.L_txt_0DA2:
	mov.b	r0,@(0,r12)
	.short	0x4060	! raw: .word 0x4060
	.short	0x40C0	! raw: .word 0x40c0
	mov.l	@(0,r10),r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x00F0	! raw: .word 0x00f0
	mov.w	.L_pool_0ED2,r0
	mov.w	.L_pool_0F94,r0
	.short	0x0050	! raw: .word 0x0050
	bra	.L_txt_0EF8
	mov.l	@(0,r12),r0
	mov.b	r4,@r0
	mov	#0,r0
	mov	#-96,r0
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_txt_0DC2:
	.short	0x40A0	! raw: .word 0x40a0
	mov	#-96,r0
.L_txt_0DC6:
	.short	0x00C0	! raw: .word 0x00c0
	mov.b	r0,@(160,gbr)
	mov.b	r0,@(0,gbr)
	mov.b	@r8,r0
	mov.b	r0,@(0,r6)
	.short	0x00C0	! raw: .word 0x00c0
	bra	.L_txt_0F16
	mov.b	r0,@(0,gbr)
	mov	#-64,r0
	mov.b	r0,@(0,r14)
	.short	0x00E0	! raw: .word 0x00e0
	mov.b	r0,@(0,r12)
.L_txt_0DDE:
	mov.b	r0,@(0,r0)
	mov.b	@r8,r0
	bra	.L_txt_0EA6
	.short	0x00A0	! raw: (slot .word 0x00a0)
	bra	.L_txt_0FAA
	bra	.L_txt_0DEC
.L_txt_0DEA:
	mov	#64,r0
.L_txt_0DEC:
	.short	0x40E0	! raw: .word 0x40e0
	.short	0x00E0	! raw: .word 0x00e0
	.short	0x4040	! raw: .word 0x4040
	mov.b	r0,@(0,gbr)
	bra	.L_txt_0F78
	mov.b	r0,@(160,gbr)
	.short	0x0080	! raw: .word 0x0080
.L_txt_0DFA:
	mov.b	r0,@(0,r8)
	mov	#0,r0
	bra	.L_txt_0FC2
	bra	.L_txt_0F44
	.short	0x00A0	! raw: .word 0x00a0
	mov	#-32,r0
	bra	.L_txt_0E0A
	.short	0x40A0	! raw: (slot .word 0x40a0)
.L_txt_0E0A:
	bra	.L_txt_0E8E
	.short	0x00C0	! raw: (slot .word 0x00c0)
	bra	.L_txt_0F92
	mov.b	r0,@(0,r0)
	.short	0x40A0	! raw: .word 0x40a0
	bra	.L_txt_0ED8
	.short	0x00C0	! raw: (slot .word 0x00c0)
	bra	.L_txt_0F9C
	bra	.L_txt_0E1E
	mov.b	@r8,r0
.L_txt_0E1E:
	mov.b	r12,@r0
	.short	0x00E0	! raw: .word 0x00e0
	.short	0x4040	! raw: .word 0x4040
	shll	r0
	bra	.L_txt_0F6A
	bra	.L_txt_0FEC
	.short	0x00A0	! raw: .word 0x00a0
	bra	.L_txt_0F70
	shll	r0
	bra	.L_txt_0F74
	mov	#-96,r0
	.short	0x00A0	! raw: .word 0x00a0
	.short	0x4040	! raw: .word 0x4040
	bra	.L_txt_0E3C
	bra	.L_txt_0F7E
.L_txt_0E3C:
	.short	0x4040	! raw: .word 0x4040
.L_txt_0E3E:
	.short	0x00E0	! raw: .word 0x00e0
	mov.b	r12,@r0
	mov	#64,r0
	.short	0x4040	! raw: .word 0x4040
	.short	0x4040	! raw: .word 0x4040
	.short	0x4040	! raw: .word 0x4040
.L_txt_0E4A:
	mov.b	r0,@(64,gbr)
	.short	0x4040	! raw: .word 0x4040
.L_txt_0E4E:
	mov.b	r0,@(64,gbr)
	mov.b	r0,@(64,gbr)
	mov.b	@r6,r0
	mov	#96,r0
	mov.b	@r0,r0
	.short	0x00E0	! raw: .word 0x00e0
	mov.b	@r6,r0
	.short	0x00E0	! raw: .word 0x00e0
	mov.b	r14,@r0
.L_txt_0E60:
	mov.b	r6,@r0
	mov	#96,r0
	mov	#96,r0
	mov.b	@r6,r0
	mov.b	@r6,r0
	mov.b	@r0,r0
	add	#96,r0
	add	#96,r0
	mov.b	@r7,r0
	mov.b	@r7,r0
	.short	0x0060	! raw: .word 0x0060
	mov.b	@r14,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x40C0	! raw: .word 0x40c0
.L_txt_0E7C:
	.short	0x40C0	! raw: .word 0x40c0
.L_txt_0E7E:
	.short	0x0000	! raw: .word 0x0000
	.short	0x00C0	! raw: .word 0x00c0
	.short	0x4040	! raw: .word 0x4040
.L_txt_0E84:
	.short	0x4040	! raw: .word 0x4040
	add	#0,r0
	.short	0x0040	! raw: .word 0x0040
	.short	0x40F0	! raw: .word 0x40f0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0E8E:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0xF040	! raw: fadd	fr4,fr0
	shll	r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0E96:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	.short	0xF000	! raw: fadd	fr0,fr0
	.short	0x0040	! raw: .word 0x0040
	.short	0x40F0	! raw: .word 0x40f0
	.short	0x4040	! raw: .word 0x4040
.L_txt_0EA2:
	.short	0x4070	! raw: .word 0x4070
	.short	0x4070	! raw: .word 0x4070
.L_txt_0EA6:
	.short	0x4060	! raw: .word 0x4060
.L_txt_0EA8:
	mov.b	@r7,r0
	mov.b	@r6,r0
	mov.b	@r7,r0
	mov.b	@r7,r0
.L_txt_0EB0:
	.short	0x0000	! raw: .word 0x0000
	add	#96,r0
.L_txt_0EB4:
	add	#96,r0
	mov.b	@r15,r0
	mov.b	@r15,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0xF060	! raw: fadd	fr6,fr0
	.short	0xF060	! raw: fadd	fr6,fr0
	mov.b	@r7,r0
	mov.b	@r7,r0
	mov.b	@r0,r0
	.short	0xF000	! raw: fadd	fr0,fr0
	.short	0xF000	! raw: fadd	fr0,fr0
	mov.b	@r15,r0
	mov.b	@r15,r0
	mov.b	@r4,r0
	.short	0xF040	! raw: fadd	fr4,fr0
.L_pool_0ED2:
	.short	0xF000
	mov.b	@r6,r0
	.short	0xF000	! raw: fadd	fr0,fr0
.L_txt_0ED8:
	.short	0x0000	! raw: .word 0x0000
	.short	0xF040	! raw: fadd	fr4,fr0
	.short	0xF040	! raw: fadd	fr4,fr0
	.short	0x0000	! raw: .word 0x0000
	.short	0xF060	! raw: fadd	fr6,fr0
	mov.b	@r6,r0
.L_txt_0EE4:
	mov.b	@r7,r0
	.short	0x0000	! raw: .word 0x0000
	.short	0x4070	! raw: .word 0x4070
	.short	0x4070	! raw: .word 0x4070
	.short	0x0000	! raw: .word 0x0000
	add	#64,r0
	add	#64,r0
	.short	0x0000	! raw: .word 0x0000
	add	#96,r0
	mov.b	@r6,r0
.L_txt_0EF8:
	mov.b	@r15,r0
	mov.b	@r6,r0
	.short	0x40F0	! raw: .word 0x40f0
.L_txt_0EFE:
	.short	0x40F0	! raw: .word 0x40f0
	.short	0x4040	! raw: .word 0x4040
	.short	0x40C0	! raw: .word 0x40c0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	add	#64,r0
	.short	0x40F8	! raw: .word 0x40f8
	.short	0xF0F0	! raw: fadd	fr15,fr0
	tst	#-124,r0
_L_pmfont_txt_0F10:
	.long	0x00000000
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0F16:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0F24:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0F2C:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0F36:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
.L_txt_0F44:
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mov.w	r0,@(r0,r0)
	sts	mach,r0
	mov.b	r1,@(r0,r0)
	mac.l	@r0+,@r0+
	div0u
	mov.l	@(r0,r1),r0
	braf	r0
	clrmac
	mov.w	@(r0,r2),r0
	stc	ssr,r0
	mul.l	r3,r0
	mov.b	@(r0,r3),r0
.L_txt_0F6A:
	.short	0x0041	! raw: .word 0x0041
	mov.l	r4,@(r0,r0)
	.short	0x004B	! raw: .word 0x004b
.L_txt_0F70:
	.short	0x0050	! raw: .word 0x0050
	mov.w	r5,@(r0,r0)
.L_txt_0F74:
	sts	fpul,r0
	mac.l	@r5+,@r0+
.L_txt_0F78:
	mov.b	r6,@(r0,r0)
	.short	0x0069	! raw: .word 0x0069
	mov.l	@(r0,r6),r0
.L_txt_0F7E:
	.short	0x0073	! raw: .word 0x0073
	.short	0x0078	! raw: .word 0x0078
	mov.w	@(r0,r7),r0
	stc	r0_bank,r0
	mul.l	r8,r0
	mov.b	@(r0,r8),r0
	.short	0x0091	! raw: .word 0x0091
	mov.l	r9,@(r0,r0)
	.short	0x009B	! raw: .word 0x009b
	.short	0x00A0	! raw: .word 0x00a0
.L_txt_0F92:
	mov.w	r10,@(r0,r0)
.L_pool_0F94:
	.short	0x00AA
	mac.l	@r10+,@r0+
	mov.b	r11,@(r0,r0)
	.short	0x00B9	! raw: .word 0x00b9
.L_txt_0F9C:
	mov.l	@(r0,r11),r0
	.short	0x00C3	! raw: .word 0x00c3
	.short	0x00C8	! raw: .word 0x00c8
	mov.w	@(r0,r12),r0
	stc	r5_bank,r0
	mul.l	r13,r0
	mov.b	@(r0,r13),r0
.L_txt_0FAA:
	.short	0x00E1	! raw: .word 0x00e1
	mov.l	r14,@(r0,r0)
	.short	0x00EB	! raw: .word 0x00eb
	.short	0x00F0	! raw: .word 0x00f0
	mov.w	r15,@(r0,r0)
	.short	0x00FA	! raw: .word 0x00fa
	mac.l	@r15+,@r0+
	mov.b	r0,@(r0,r1)
	.short	0x0109	! raw: .word 0x0109
	mov.l	@(r0,r0),r1
	.short	0x0113	! raw: .word 0x0113
	.short	0x0118	! raw: .word 0x0118
.L_txt_0FC2:
	mov.w	@(r0,r1),r1
	stc	vbr,r1
	mul.l	r2,r1
	mov.b	@(r0,r2),r1
	.short	0x0131	! raw: .word 0x0131
	mov.l	r3,@(r0,r1)
	.short	0x013B	! raw: .word 0x013b
	.short	0x0140	! raw: .word 0x0140
	mov.w	@(r0,r6),r1
	stc	r7_bank,r1
	mul.l	r7,r1
	mov.b	@(r0,r7),r1
	.short	0x0181	! raw: .word 0x0181
	mov.l	r8,@(r0,r1)
	.short	0x018B	! raw: .word 0x018b
	.short	0x0190	! raw: .word 0x0190
	mov.w	r9,@(r0,r1)
	.short	0x019A	! raw: .word 0x019a
	mac.l	@r9+,@r1+
	mov.b	r10,@(r0,r1)
	.short	0x01A9	! raw: .word 0x01a9
.L_txt_0FEC:
	mov.l	@(r0,r10),r1
	.short	0x01B3	! raw: .word 0x01b3
	.short	0x01B8	! raw: .word 0x01b8
	mov.w	@(r0,r11),r1
	stc	r4_bank,r1
.L_txt_0FF6:
	mul.l	r12,r1
	mov.b	@(r0,r12),r1
	.short	0x01D1	! raw: .word 0x01d1
	mov.l	r13,@(r0,r1)
	.short	0x01DB	! raw: .word 0x01db
	.short	0x01E0	! raw: .word 0x01e0
	mov.w	r14,@(r0,r1)
	.short	0x01EA	! raw: .word 0x01ea
	mov.w	r4,@(r0,r1)
	.short	0x014A	! raw: .word 0x014a
	mac.l	@r4+,@r1+
	mov.b	r5,@(r0,r1)
	mul.l	r11,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mac.l	@r14+,@r1+
	mov.b	r15,@(r0,r1)
	.short	0x01F9	! raw: .word 0x01f9
	mov.l	@(r0,r15),r1
	bsrf	r2
	.short	0x0208	! raw: (slot .word 0x0208)
	mov.w	@(r0,r0),r2
	stc	gbr,r2
	mul.l	r1,r2
	mov.b	@(r0,r1),r2
	.short	0x0221	! raw: .word 0x0221
	mov.l	r2,@(r0,r2)
	.short	0x022B	! raw: .word 0x022b
	.short	0x0230	! raw: .word 0x0230
	mov.w	r3,@(r0,r2)
	.short	0x023A	! raw: .word 0x023a
	mac.l	@r3+,@r2+
	mov.b	r4,@(r0,r2)
	.short	0x0249	! raw: .word 0x0249
	mov.l	@(r0,r4),r2
	.short	0x0253	! raw: .word 0x0253
	.short	0x0258	! raw: .word 0x0258
	mov.w	@(r0,r5),r2
	stc	r6_bank,r2
	mul.l	r6,r2
	mov.b	@(r0,r6),r2
	.short	0x0271	! raw: .word 0x0271
	mov.l	r7,@(r0,r2)
	.short	0x027B	! raw: .word 0x027b
	.short	0x0280	! raw: .word 0x0280
	mov.w	r8,@(r0,r2)
	.short	0x028A	! raw: .word 0x028a
	mac.l	@r8+,@r2+
	mov.b	r9,@(r0,r2)
	.short	0x0299	! raw: .word 0x0299
	mov.l	@(r0,r9),r2
	.short	0x02A3	! raw: .word 0x02a3
	.short	0x02A8	! raw: .word 0x02a8
	mov.w	@(r0,r10),r2
	stc	r3_bank,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	mov.l	@(r0,r5),r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
	.short	0x0168	! raw: .word 0x0168
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0163	! raw: .word 0x0163
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_FontFixed3x5:
	.long	0x00000000
	bsrf	r0
	mov.w	r0,@(r0,r0)
	mov.b	r0,@(r0,r0)
	mov.l	r0,@(r0,r0)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	stc	sr,r6
	mov.w	r0,@(8,r6)
	stc	sr,r6
	add	#-88,r14

	.section .rodata
	.align 2
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x66
	.byte	0x6E
	.byte	0x74
	.byte	0x70
	.byte	0x34
	.byte	0x78
	.byte	0x36
	.byte	0x2E
	.byte	0x73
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
	.byte	0x31
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x30
	.byte	0x3A
	.byte	0x32
	.byte	0x37
	.byte	0x3A
	.byte	0x35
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x66
	.byte	0x6E
	.byte	0x74
	.byte	0x70
	.byte	0x37
	.byte	0x78
	.byte	0x39
	.byte	0x2E
	.byte	0x73
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
	.byte	0x30
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x31
	.byte	0x30
	.byte	0x2F
	.byte	0x31
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x30
	.byte	0x3A
	.byte	0x32
	.byte	0x37
	.byte	0x3A
	.byte	0x35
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
	.byte	0x00
	.byte	0x00
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x66
	.byte	0x6E
	.byte	0x74
	.byte	0x33
	.byte	0x78
	.byte	0x35
	.byte	0x2E
	.byte	0x73
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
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
	.byte	0x31
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x30
	.byte	0x3A
	.byte	0x32
	.byte	0x37
	.byte	0x3A
	.byte	0x34
	.byte	0x31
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x6D
	.byte	0x61
	.byte	0x74
	.byte	0x72
	.byte	0x69
	.byte	0x78
	.byte	0x34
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
	.byte	0x33
	.byte	0x3A
	.byte	0x33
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x73
	.byte	0x75
	.byte	0x72
	.byte	0x66
	.byte	0x61
	.byte	0x63
	.byte	0x65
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
	.byte	0x30
	.byte	0x2F
	.byte	0x33
	.byte	0x31
	.byte	0x20
	.byte	0x31
	.byte	0x32
	.byte	0x3A
	.byte	0x31
	.byte	0x36
	.byte	0x3A
	.byte	0x32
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
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x70
	.byte	0x72
	.byte	0x65
	.byte	0x70
	.byte	0x6D
	.byte	0x65
	.byte	0x73
	.byte	0x68
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
	.byte	0x39
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x31
	.byte	0x32
	.byte	0x2F
	.byte	0x31
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x32
	.byte	0x3A
	.byte	0x32
	.byte	0x39
	.byte	0x3A
	.byte	0x33
	.byte	0x38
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
	.byte	0x66
	.byte	0x69
	.byte	0x78
	.byte	0x65
	.byte	0x64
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
	.byte	0x33
	.byte	0x3A
	.byte	0x31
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

	.section .data
	.align 2
BrFontFixed3x5:
	.long	_FontFixed3x5
BrFontProp4x6:
	.long	_FontProp4x6
BrFontProp7x9:
	.long	_FontProp7x9

