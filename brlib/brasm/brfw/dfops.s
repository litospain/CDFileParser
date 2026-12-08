! ==========================================================
! Modulo: dfops.s (Libreria: brfw)
! ==========================================================

	.global	BrFailure
	.global	BrFatal
	.global	BrFilePrintf
	.global	BrResAllocate
	.global	BrResFree
	.global	BrResStrDup
	.global	BrScratchAllocate
	.global	BrScratchFree
	.global	BrWriteModeSet
	.global	DatafileStack
	.global	DfChunksInterpret
	.global	DfClose
	.global	DfCountSizeText
	.global	DfOpen
	.global	DfPop
	.global	DfPush
	.global	DfStructReadArray
	.global	DfStructWriteArray
	.global	DfTop
	.global	DfTopType
	.global	_BrFilePrimsNull
	.global	_L_brbegin_bss_0AB4
	.global	_L_brbegin_bss_0AC0
	.global	_L_brbegin_bss_0AC4
	.global	_L_dfops_txt_0000
	.global	_L_dfops_txt_007C
	.global	_L_dfops_txt_0094
	.global	_L_dfops_txt_0218
	.global	_L_dfops_txt_02EC
	.global	_L_dfops_txt_02F4
	.global	_L_dfops_txt_02FC
	.global	_L_dfops_txt_0304
	.global	_L_dfops_txt_030C
	.global	_L_dfops_txt_0314
	.global	_L_dfops_txt_031C
	.global	_L_dfops_txt_0324
	.global	_L_dfops_txt_032C
	.global	_L_dfops_txt_0334
	.global	_L_dfops_txt_0340
	.global	_L_dfops_txt_034C
	.global	_L_dfops_txt_0354
	.global	_L_dfops_txt_035C
	.global	_L_dfops_txt_0364
	.global	_L_dfops_txt_036C
	.global	_L_dfops_txt_0374
	.global	_L_dfops_txt_037C
	.global	_L_dfops_txt_0384
	.global	_L_dfops_txt_038C
	.global	_L_dfops_txt_0394
	.global	_L_dfops_txt_039C
	.global	_L_dfops_txt_03A4
	.global	_L_dfops_txt_03A8
	.global	_L_dfops_txt_067C
	.global	_L_dfops_txt_0680
	.global	_L_dfops_txt_0BB0
	.global	_L_dfops_txt_0C8C
	.global	_L_dfops_txt_0CA4
	.global	_L_dfops_txt_0D14
	.global	_L_dfops_txt_0D24
	.global	_L_dfops_txt_0D6C
	.global	_L_dfops_txt_0D7C
	.global	_L_dfops_txt_0DC0
	.global	_L_dfops_txt_0DC8
	.global	_L_dfops_txt_0DCC
	.global	_L_dfops_txt_0DD0
	.global	_L_dfops_txt_0DDC
	.global	_L_dfops_txt_0DE0
	.global	_L_dfops_txt_0DE4
	.global	_L_dfops_txt_0DEC
	.global	_L_dfops_txt_0DF8
	.global	_L_dfops_txt_0E04
	.global	_L_dfops_txt_0E0C
	.global	_L_dfops_txt_0E14
	.global	_L_dfops_txt_0E1C
	.global	_L_dfops_txt_0E24
	.global	_L_dfops_txt_0E2C
	.global	_L_dfops_txt_0E30
	.global	_L_dfops_txt_1350
	.global	_L_dfops_txt_136C
	.global	_L_dfops_txt_138C
	.global	_L_dfops_txt_140C
	.global	_L_dfops_txt_142C
	.global	_L_dfops_txt_144C
	.global	_L_dfops_txt_1460
	.global	_L_dfops_txt_1474
	.global	_L_dfops_txt_147C
	.global	_L_dfops_txt_1878
	.global	_L_dfops_txt_1980
	.global	_L_dfops_txt_1990
	.global	_L_dfops_txt_19A0
	.global	_L_dfops_txt_19A8
	.global	_L_dfops_txt_19BC
	.global	_L_dfops_txt_19C4
	.global	_L_dfops_txt_19CC
	.global	_L_dfops_txt_19D4
	.global	_L_dfops_txt_19DC
	.global	_L_dfops_txt_19E4
	.global	_L_dfops_txt_19F8
	.global	_L_dfops_txt_1A10
	.global	_L_dfops_txt_1A24
	.global	_L_dfops_txt_1A34
	.global	_L_dfops_txt_1A44
	.global	_L_dfops_txt_1A5C
	.global	_L_dfops_txt_1A70
	.global	_L_dfops_txt_1A80
	.global	_L_dfops_txt_1A90
	.global	_L_dfops_txt_1AA0
	.global	_L_dfops_txt_1AAC
	.global	_L_dfops_txt_1ABC
	.global	_L_dfops_txt_1ACC
	.global	_L_dfops_txt_1AD8
	.global	_L_dfops_txt_1AE0
	.global	_L_dfops_txt_1AE8
	.global	_L_dfops_txt_1AF0
	.global	_L_dfops_txt_1B00
	.global	_L_dfops_txt_1B10
	.global	_L_dfops_txt_1B20
	.global	_L_dfops_txt_1B30
	.global	_L_dfops_txt_1B40
	.global	_L_dfops_txt_1B4C
	.global	_L_dfops_txt_1B5C
	.global	_L_dfops_txt_1B68
	.global	_L_dfops_txt_1B74
	.global	_L_dfops_txt_1B80
	.global	_L_dfops_txt_1B90
	.global	_L_dfops_txt_1B98
	.global	_L_dfops_txt_1BA4
	.global	_L_dfops_txt_1BB0
	.global	_L_dfops_txt_1BBC
	.global	_L_dfops_txt_1BC8
	.global	_L_dfops_txt_1BD8
	.global	_L_dfops_txt_1BE0
	.global	_L_dfops_txt_1BEC
	.global	_L_dfops_txt_1BF8
	.global	_L_dfops_txt_1C04
	.global	_L_dfops_txt_1C14
	.global	_L_dfops_txt_1C24
	.global	_L_dfops_txt_1C38
	.global	_L_dfops_txt_1C48
	.global	_L_dfops_txt_1C58
	.global	_L_dfops_txt_1C64
	.global	_L_dfops_txt_1C74
	.global	_L_dfops_txt_1C80
	.global	_L_dfops_txt_1C8C
	.global	_L_dfops_txt_1C9C
	.global	_L_dfops_txt_1CA8
	.global	_L_dfops_txt_1CAC
	.global	_L_dfops_txt_1CB8
	.global	_L_dfops_txt_1CC4
	.global	_L_dfops_txt_1D0C
	.global	_L_dfops_txt_1D20
	.global	_L_dfops_txt_1D38
	.global	_L_dfops_txt_1DF4
	.global	_L_dfops_txt_1E40
	.global	_L_dfops_txt_1EC0
	.global	_L_dfops_txt_1ECC
	.global	_L_dfops_txt_1EEC
	.global	_L_dfops_txt_1EF4
	.global	_L_dfops_txt_1F10
	.global	_L_dfops_txt_1F64
	.global	_L_dfops_txt_1F8C
	.global	_L_dfops_txt_1FC0
	.global	_L_dfops_txt_1FCC
	.global	_L_dfops_txt_2054
	.global	_L_dfops_txt_2060
	.global	_L_dfops_txt_206C
	.global	_L_dfops_txt_207C
	.global	_L_dfops_txt_2084
	.global	_L_dfops_txt_2188
	.global	_L_dfops_txt_2190
	.global	_L_dfops_txt_219C
	.global	_L_dfops_txt_21A4
	.global	_L_dfops_txt_21AC
	.global	_L_dfops_txt_21C0
	.global	_L_dfops_txt_21E4
	.global	_L_dfops_txt_21FC
	.global	_L_dfops_txt_239C
	.global	_L_dfops_txt_2430
	.global	_L_dfops_txt_2458
	.global	_L_dfops_txt_2518
	.global	_L_dfops_txt_2548
	.global	_L_dfops_txt_2560
	.global	_L_dfops_txt_2568
	.global	_L_dfops_txt_2570
	.global	_L_dfops_txt_2580
	.global	_L_dfops_txt_2604
	.global	_L_dfops_txt_2614
	.global	_L_dfops_txt_2640
	.global	_L_dfops_txt_264C
	.global	_L_dfops_txt_26A0
	.global	_L_dfops_txt_26F8
	.global	_L_dfops_txt_271C
	.global	_L_dfops_txt_2770
	.global	_L_dfops_txt_2840
	.global	_L_dfops_txt_285C
	.global	_L_dfops_txt_2868
	.global	_L_dfops_txt_2890
	.global	_L_dfops_txt_289C
	.global	_L_dfops_txt_28AC
	.global	_L_dfops_txt_28B8
	.global	_L_dfops_txt_28C4
	.global	_L_pmmem_dat_0E68
	.global	_L_pmmem_dat_0E6C
	.global	_L_pmmem_dat_0EC4
	.global	_L_pmmem_dat_0FF0
	.global	_L_pmmem_dat_1030
	.global	_L_pmmem_dat_1070
	.global	_L_pmmem_dat_10B0
	.global	_L_pmmem_dat_10F0
	.global	_L_pmmem_dat_10F8
	.global	__divsf3
	.global	__extendsfdf2
	.global	__fixdfsi
	.global	__fixsfsi
	.global	__floatsidf
	.global	__floatsisf
	.global	__muldf3
	.global	__mulsf3
	.global	__truncdfsf2
	.global	_br_scratch_string
	.global	atof
	.global	memcmp
	.global	memcpy
	.global	strcmp
	.global	strlen
	.global	strncpy
	.global	strtol
	.global	strtoul

	.section .text
	.align 1
_L_dfops_txt_0000:
	.short	0x4461	! raw: .word 0x4461
	add	#97,r4
	swap.w	r6,r6
	mov.w	@r6+,r12
	mov.l	@(16,r7),r3
	mov	r6,r1
	mov.b	@r2,r11
	.short	0x4F76	! raw: .word 0x4f76
	mov.l	@r7,r5
	extu.b	r6,r6
	not	r7,r15
	.short	0x0000	! raw: .word 0x0000
DfPush:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r10
	mov.l	.L_pool_006C,r8
	mov.l	@r8,r2
	mov.w	.L_pool_006A,r1
	cmp/gt	r1,r2
	bf.s	.L_txt_003E
	mov	r6,r11
	mov.l	.L_pool_0070,r4
	mov.l	.L_pool_0074,r1
	jsr	@r1
	nop
.L_txt_003E:
	mov.l	.L_pool_0078,r3
	mov.l	@r8,r2
	mov	r14,r15
	mov	r2,r1
	add	r1,r1
	add	r2,r1
	mov	r1,r0
	shll2	r0
	mov.l	r9,@(r0,r3)
	mov	r0,r1
	add	r3,r1
	mov.l	r10,@(4,r1)
	mov.l	r11,@(8,r1)
	add	#1,r2
	mov.l	r2,@r8
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_006A:
	.short	0x03FF
.L_pool_006C:
	.long	_L_pmmem_dat_0E68
.L_pool_0070:
	.long	_L_dfops_txt_0000
.L_pool_0074:
	.long	BrFailure
.L_pool_0078:
	.long	DatafileStack
_L_dfops_txt_007C:
	.short	0x4461	! raw: .word 0x4461
	add	#97,r4
	swap.w	r6,r6
	mov.w	@r6+,r12
	mov.l	@(16,r7),r3
	mov	r6,r1
	mov.b	@r2,r11
	mov.l	@(56,r6),r5
	mov.w	@r6+,r4
	add	#102,r2
	exts.w	r6,r12
	add	#0,r7
_L_dfops_txt_0094:
	.short	0x4461	! raw: .word 0x4461
	add	#97,r4
	swap.w	r6,r6
	mov.w	@r6+,r12
	mov.l	@(16,r7),r3
	mov	r6,r1
	mov.b	@r2,r11
	add	#121,r4
	add	#101,r0
	xtrct	r6,r0
	mov	r7,r9
	mov.w	@r6,r13
	add	#99,r4
	extu.b	r2,r8
	div0s	r7,r0
	exts.b	r6,r1
	add	#101,r4
	mov.b	@r2,r4
	mov.b	r6,@-r5
	mov.b	r2,@r12
	exts.w	r6,r7
	add	#32,r4
	mov.b	r6,@-r5
	.short	0x0000	! raw: .word 0x0000
DfPop:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_013C,r8
	mov.l	@r8,r1
	cmp/pl	r1
	bt.s	.L_txt_00E6
	mov	r5,r11
	mov.l	.L_pool_0140,r4
	mov.l	.L_pool_0144,r1
	jsr	@r1
	nop
.L_txt_00E6:
	mov.l	@r8,r2
	mov.l	.L_pool_0148,r9
	add	#-1,r2
	mov.l	r2,@r8
	mov	r2,r1
	add	r1,r1
	add	r2,r1
	mov	r1,r0
	shll2	r0
	mov.l	@(r0,r9),r6
	cmp/eq	r6,r10
	bt.s	.L_txt_010A
	tst	r11,r11
	mov.l	.L_pool_014C,r4
	mov.l	.L_pool_0144,r1
	jsr	@r1
	mov	r10,r5
	tst	r11,r11
.L_txt_010A:
	bt	.L_txt_011C
	mov.l	@r8,r1
	mov	r1,r2
	add	r2,r2
	add	r1,r2
	shll2	r2
	add	r9,r2
	mov.l	@(8,r2),r1
	mov.l	r1,@r11
.L_txt_011C:
	mov.l	@r8,r2
	mov	r14,r15
	lds.l	@r15+,pr
	mov	r2,r1
	add	r1,r1
	add	r2,r1
	shll2	r1
	mov.l	@r15+,r14
	add	r9,r1
	mov.l	@(4,r1),r0
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_013C:
	.long	_L_pmmem_dat_0E68
.L_pool_0140:
	.long	_L_dfops_txt_007C
.L_pool_0144:
	.long	BrFailure
.L_pool_0148:
	.long	DatafileStack
.L_pool_014C:
	.long	_L_dfops_txt_0094
DfTop:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_01D4,r9
	mov.l	@r9,r1
	cmp/pl	r1
	bt.s	.L_txt_0172
	mov	r5,r11
	mov.l	.L_pool_01D8,r4
	mov.l	.L_pool_01DC,r1
	jsr	@r1
	nop
.L_txt_0172:
	mov.l	@r9,r3
	mov.l	.L_pool_01E0,r8
	mov	r3,r1
	add	#-1,r1
	mov	r1,r2
	add	r2,r2
	add	r1,r2
	mov	r2,r0
	shll2	r0
	mov.l	@(r0,r8),r1
	cmp/eq	r1,r10
	bt.s	.L_txt_019E
	mov	r3,r1
	add	r1,r1
	add	r3,r1
	mov	r1,r0
	shll2	r0
	mov.l	@(r0,r8),r6
	mov.l	.L_pool_01E4,r4
	mov.l	.L_pool_01DC,r1
	jsr	@r1
	mov	r10,r5
.L_txt_019E:
	tst	r11,r11
	bt	.L_txt_01B4
	mov.l	@r9,r1
	add	#-1,r1
	mov	r1,r2
	add	r2,r2
	add	r1,r2
	shll2	r2
	add	r8,r2
	mov.l	@(8,r2),r1
	mov.l	r1,@r11
.L_txt_01B4:
	mov.l	@r9,r2
	mov	r14,r15
	lds.l	@r15+,pr
	add	#-1,r2
	mov	r2,r1
	add	r1,r1
	add	r2,r1
	shll2	r1
	mov.l	@r15+,r14
	add	r8,r1
	mov.l	@(4,r1),r0
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_01D4:
	.long	_L_pmmem_dat_0E68
.L_pool_01D8:
	.long	_L_dfops_txt_007C
.L_pool_01DC:
	.long	BrFailure
.L_pool_01E0:
	.long	DatafileStack
.L_pool_01E4:
	.long	_L_dfops_txt_0094
DfTopType:
	mov.l	r14,@-r15
	mov.l	.L_pool_0210,r1
	mov.l	@r1,r1
	cmp/pl	r1
	bf.s	.L_txt_0206
	mov	r15,r14
	add	#-1,r1
	mov	r1,r2
	add	r2,r2
	add	r1,r2
	shll2	r2
	mov.l	.L_pool_0214,r1
	add	r1,r2
	bra	.L_txt_0208
	mov.l	@r2,r0
.L_txt_0206:
	mov	#0,r0
.L_txt_0208:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0210:
	.long	_L_pmmem_dat_0E68
.L_pool_0214:
	.long	DatafileStack
_L_dfops_txt_0218:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov	r6,r12
	mov.l	.L_pool_02E4,r10
	mov.l	.L_pool_02E8,r9
.L_txt_0232:
	mov.l	@r10,r1
	mov.l	@r8,r6
	mov.w	.L_pool_02E0,r5
	mov.l	@(40,r1),r0
	jsr	@r0
	mov	r9,r4
	mov.l	@r10,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov.l	@r8,r4
	tst	r0,r0
	bf.s	.L_txt_02CE
	mov	#0,r0
	mov	r9,r2
.L_txt_024E:
	mov.b	@r2,r0
	cmp/eq	#32,r0
	bt.s	.L_txt_024E
	add	#1,r2
	add	#-1,r2
	cmp/eq	#9,r0
	bt.s	.L_txt_024E
	add	#1,r2
	add	#-1,r2
	mov.b	@r2,r1
	tst	r1,r1
	bt	.L_txt_0232
	mov.l	r2,@r11
	bra	.L_txt_0274
	mov.b	@r2,r1
.L_txt_026C:
	tst	r1,r1
	bt	.L_txt_0280
	add	#1,r2
	mov.b	@r2,r1
.L_txt_0274:
	exts.b	r1,r0
	cmp/eq	#32,r0
	bt.s	.L_txt_0280
	cmp/eq	#9,r0
	bf.s	.L_txt_026C
	exts.b	r1,r1
.L_txt_0280:
	mov	#0,r1
	mov.b	r1,@r2
	add	#1,r2
.L_txt_0286:
	mov.b	@r2,r0
	cmp/eq	#32,r0
	bt.s	.L_txt_0286
	add	#1,r2
	add	#-1,r2
	cmp/eq	#9,r0
	bt.s	.L_txt_0286
	add	#1,r2
	add	#-1,r2
	mov.l	r2,@r12
	mov.b	@r2,r0
	cmp/eq	#34,r0
	bf	.L_txt_02BA
	add	#1,r2
.L_txt_02A2:
	mov.b	@r2,r0
	cmp/eq	#34,r0
	bt	.L_txt_02C8
	mov.b	@r2,r1
	tst	r1,r1
	bt.s	.L_txt_02CA
	mov	#0,r1
	bra	.L_txt_02A2
	add	#1,r2
.L_txt_02B4:
	tst	r1,r1
	bt	.L_txt_02C8
	add	#1,r2
.L_txt_02BA:
	mov.b	@r2,r1
	exts.b	r1,r0
	cmp/eq	#32,r0
	bt.s	.L_txt_02C8
	cmp/eq	#9,r0
	bf.s	.L_txt_02B4
	exts.b	r1,r1
.L_txt_02C8:
	mov	#0,r1
.L_txt_02CA:
	mov.b	r1,@r2
	mov	#1,r0
.L_txt_02CE:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_02E0:
	.short	0x0100
	.short	0x0000	! raw: .word 0x0000
.L_pool_02E4:
	.long	_L_brbegin_bss_0AB4
.L_pool_02E8:
	.long	_br_scratch_string
_L_dfops_txt_02EC:
	add	#101,r6
	mov.b	@r7+,r3
	mov.l	@r7,r15
	cmp/eq	r0,r4
_L_dfops_txt_02F4:
	add	#101,r6
	mov.b	@r7+,r3
	mov.l	@r7,r15
	cmp/eq	r0,r3
_L_dfops_txt_02FC:
	add	#101,r6
	mov.b	@r7+,r3
	mov.l	@r7,r15
	cmp/eq	r0,r2
_L_dfops_txt_0304:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_030C:
	mov	r7,r1
	swap.w	r6,r3
	add	#0,r10
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0314:
	add	#116,r3
	add	#117,r2
	mov.b	@r7+,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_031C:
	exts.b	r6,r5
	add	#109,r5
	mov.l	@(12,r3),r15
	cmp/eq	r0,r2
_L_dfops_txt_0324:
	exts.b	r6,r5
	add	#109,r5
	mov.l	@(4,r3),r15
	cmp/eq	r0,r6
_L_dfops_txt_032C:
	exts.b	r6,r5
	add	#109,r5
	mov.l	@(32,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0334:
	add	#102,r5
	add	#97,r2
	mov.b	@r7+,r3
	exts.w	r6,r9
	mov.b	@r0,r14
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0340:
	mov.l	@r7,r6
	mov	r6,r1
	add	#105,r4
	exts.b	r6,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_034C:
	add	#99,r3
	extu.b	r6,r1
	mov.l	@r7,r1
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0354:
	exts.w	r6,r4
	add	#98,r5
	mov.w	@r6+,r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_035C:
	extu.b	r6,r6
	mov.w	@r6,r15
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0364:
	exts.b	r6,r1
	extu.b	r6,r7
	mov.b	@r0,r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_036C:
	swap.w	r6,r6
	add	#101,r8
	mov.b	@r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0374:
	add	#105,r5
	mov.b	@r7+,r14
	mov.l	@(12,r3),r15
	cmp/eq	r0,r2
_L_dfops_txt_037C:
	exts.b	r6,r9
	add	#95,r4
	cmp/hs	r3,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0384:
	add	#105,r5
	mov.b	@r7+,r14
	mov.l	@(4,r3),r15
	cmp/eq	r0,r6
_L_dfops_txt_038C:
	exts.b	r6,r9
	add	#95,r4
	cmp/hi	r3,r1
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0394:
	add	#105,r5
	mov.b	@r7+,r14
	mov.l	@(32,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_039C:
	exts.b	r6,r9
	add	#95,r4
	cmp/eq	r0,r8
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_03A4:
	.short	0x4780	! raw: .word 0x4780
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_03A8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-20,r15
	mov	r15,r14
	mov.l	r5,@r14
	mov	#0,r3
	mov.l	r3,@(8,r14)
	mov.l	@(8,r5),r3
	mov	r4,r13
	mov.l	@(4,r5),r1
	mov.l	r3,@(16,r14)
	mov.l	@(8,r14),r3
	cmp/hs	r1,r3
	bf.s	.L_txt_03D6
	mov.l	r6,@(4,r14)
	bra	.L_txt_064C
	nop
.L_txt_03D6:
	mov.l	@(16,r14),r3
.L_txt_03D8:
	mov.l	@(4,r14),r10
	mov.l	@(4,r3),r1
	add	r1,r10
	mov.w	@r3,r1
	extu.w	r1,r2
	mov	#21,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_03EE
	mov	r2,r1
	bra	.L_txt_0630
	nop
.L_txt_03EE:
	add	r1,r1
	mova	.L_pool_03FC,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_03FC:
	mov.b	@(r0,r2),r0
	mov.b	@(r0,r2),r0
	.short	0x003A	! raw: .word 0x003a
	.short	0x003A	! raw: .word 0x003a
	mov.l	r5,@(r0,r0)
	mov.l	r5,@(r0,r0)
	mov.l	r5,@(r0,r0)
	.short	0x003A	! raw: .word 0x003a
	mov.l	r5,@(r0,r0)
	.short	0x00EA	! raw: .word 0x00ea
	.short	0x009A	! raw: .word 0x009a
	mov.b	r7,@(r0,r1)
	mov.b	@(r0,r7),r1
	mov.b	@(r0,r2),r0
	.short	0x003A	! raw: .word 0x003a
	mov.l	r5,@(r0,r0)
	.short	0x01F8	! raw: .word 0x01f8
	.short	0x0208	! raw: .word 0x0208
	mov.b	r6,@(r0,r0)
	mov.b	r8,@(r0,r1)
	.short	0x0188	! raw: .word 0x0188
	mov.b	@(r0,r8),r1
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.b	@r10,r4
	mov.l	@(28,r1),r1
	bra	.L_txt_062C
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.b	@r10+,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.b	@r10,r4
	mov.l	@(28,r1),r1
	bra	.L_txt_062C
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.b	@r10,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#1,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#2,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#3,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	bra	.L_txt_062C
	extu.b	r4,r4
	mov.l	@r10,r4
	mov.l	.L_pool_0668,r3
.L_txt_049A:
	jsr	@r3
	nop
	mov.l	.L_pool_066C,r1
	mov	r0,r4
	mov.l	.L_pool_0670,r3
	jsr	@r3
	mov.l	@r1,r5
	mov	r0,r11
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov	r11,r4
	mov.l	@(28,r1),r1
	shlr16	r4
	jsr	@r1
	shlr8	r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov	r11,r4
	mov.l	@r13,r5
	shlr16	r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov	r11,r4
	mov.l	@r13,r5
	shlr8	r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.l	@(28,r1),r1
	bra	.L_txt_062C
	extu.b	r11,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov	r10,r8
	mov.b	@r8+,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.b	@r8,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#2,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#3,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#4,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#5,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#6,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov	r10,r1
	mov.l	@r3,r2
	add	#7,r1
	mov.b	@r1,r4
	mov.l	@r13,r5
	mov.l	@(28,r2),r1
	bra	.L_txt_062C
	extu.b	r4,r4
	mov.w	@r10,r4
	mov.l	.L_pool_0668,r3
	bra	.L_txt_049A
	add	r4,r4
	mov.w	@r10,r4
	mov.l	.L_pool_0668,r3
	bra	.L_txt_049A
	extu.w	r4,r4
	bra	.L_txt_058A
	mov	#2,r3
	bra	.L_txt_058A
	mov	#3,r3
	mov	#4,r3
.L_txt_058A:
	mov.l	r3,@(12,r14)
	mov.l	@(12,r14),r3
	mov	#0,r9
	cmp/ge	r3,r9
	bt.s	.L_txt_0632
	mov.l	@(8,r14),r3
	mov	r10,r8
.L_txt_0598:
	mov.l	.L_pool_0668,r3
	jsr	@r3
	mov.l	@r8+,r4
	mov.l	.L_pool_066C,r1
	mov	r0,r4
	mov.l	.L_pool_0670,r3
	jsr	@r3
	mov.l	@r1,r5
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov	r0,r11
	mov.l	@r13,r5
	mov	r11,r4
	mov.l	@(28,r1),r1
	shlr16	r4
	jsr	@r1
	shlr8	r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov	r11,r4
	mov.l	@r13,r5
	shlr16	r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov	r11,r4
	mov.l	@r13,r5
	shlr8	r4
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r4,r4
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.l	@(28,r1),r1
	jsr	@r1
	extu.b	r11,r4
	mov.l	@(12,r14),r3
	add	#1,r9
	cmp/ge	r3,r9
	bf.s	.L_txt_0598
	mov.l	@(8,r14),r3
	bra	.L_txt_0632
	nop
	mov.l	.L_pool_0674,r0
	mov.l	@(16,r14),r3
	mov	r10,r6
	mov.l	@(12,r3),r5
	jsr	@r0
	mov	r13,r4
	bra	.L_txt_0632
	mov.l	@(8,r14),r3
	mov.l	@r10,r4
	tst	r4,r4
	bt	.L_txt_0622
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r8
	mov.l	.L_pool_0678,r0
	jsr	@r0
	mov.l	@r13,r9
	mov	r0,r1
	mov	r9,r7
	mov.l	@r10,r4
	mov	r1,r6
	mov.l	@(36,r8),r0
	jsr	@r0
	mov	#1,r5
.L_txt_0622:
	mov.l	.L_pool_0664,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.l	@(28,r1),r1
	mov	#0,r4
.L_txt_062C:
	jsr	@r1
	nop
.L_txt_0630:
	mov.l	@(8,r14),r3
.L_txt_0632:
	add	#1,r3
	mov.l	r3,@(8,r14)
	mov.l	@(16,r14),r3
	add	#16,r3
	mov.l	r3,@(16,r14)
	mov.l	@r14,r3
	mov.l	@(4,r3),r1
	mov.l	@(8,r14),r3
	cmp/hs	r1,r3
	bt.s	.L_txt_064C
	mov.l	@(16,r14),r3
	bra	.L_txt_03D8
	nop
.L_txt_064C:
	add	#20,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
.L_pool_0664:
	.long	_L_brbegin_bss_0AB4
.L_pool_0668:
	.long	__floatsisf
.L_pool_066C:
	.long	_L_dfops_txt_03A4
.L_pool_0670:
	.long	__divsf3
.L_pool_0674:
	.long	_L_dfops_txt_03A8
.L_pool_0678:
	.long	strlen
_L_dfops_txt_067C:
	.short	0x4780	! raw: .word 0x4780
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0680:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_0780,r3
	add	r3,r15
	mov	r15,r14
	mov.w	.L_pool_0782,r0
	mov.l	r5,@(r0,r14)
	mov.w	.L_pool_0784,r3
	add	r14,r3
	mov.l	r6,@r3
	mov	#0,r3
	mov.w	.L_pool_0786,r0
	mov.l	r3,@(r0,r14)
	mov.w	.L_pool_0782,r0
	mov.l	@(r0,r14),r3
	mov.w	.L_pool_0788,r0
	mov.l	@(8,r3),r3
	mov.l	r3,@(r0,r14)
	mov.w	.L_pool_0782,r0
	mov.l	@(r0,r14),r3
	mov.w	.L_pool_0786,r0
	mov.l	@(4,r3),r1
	mov.l	@(r0,r14),r0
	cmp/hs	r1,r0
	bf.s	.L_txt_06C4
	mov	r4,r11
	bra	.L_txt_0B66
	nop
.L_txt_06C4:
	mov.l	.L_pool_078C,r13
.L_txt_06C6:
	mov.w	.L_pool_0788,r3
	add	r14,r3
	mov.l	@r3,r0
	mov.w	.L_pool_0784,r3
	mov.l	@(4,r0),r1
	add	r14,r3
	mov.l	@r3,r12
	add	r1,r12
	mov.w	.L_pool_0788,r3
	mov.w	@r0,r1
	extu.w	r1,r2
	mov	#21,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_06E8
	add	r14,r3
	bra	.L_txt_0B3C
	nop
.L_txt_06E8:
	mov	r2,r1
	add	r1,r1
	mova	.L_pool_06F8,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_06F8:
	mov.b	@(r0,r2),r0
	mov.b	@(r0,r2),r0
	.short	0x0038	! raw: ldtlb
	.short	0x0038	! raw: ldtlb
	stc	r5_bank,r0
	stc	r5_bank,r0
	stc	r5_bank,r0
	.short	0x0038	! raw: ldtlb
	stc	r5_bank,r0
	.short	0x013A	! raw: .word 0x013a
	.short	0x0098	! raw: .word 0x0098
	mov.b	r12,@(r0,r1)
	.short	0x0270	! raw: .word 0x0270
	mov.b	@(r0,r2),r0
	.short	0x0038	! raw: ldtlb
	stc	r5_bank,r0
	.short	0x03F8	! raw: .word 0x03f8
	mov.b	@(r0,r0),r4
	mov.b	@(r0,r5),r0
	stc	gbr,r3
	mov.l	r1,@(r0,r3)
	.short	0x0338	! raw: .word 0x0338
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	bra	.L_txt_0B3C
	mov.b	r0,@r12
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov.b	r0,@r12
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#1,r1
	bra	.L_txt_0B3C
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov.b	r0,@r12
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#1,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#2,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#3,r1
	bra	.L_txt_0B3C
	mov.b	r0,@r1
.L_pool_0780:
	.short	0xFEE8
.L_pool_0782:
	.short	0x0100
.L_pool_0784:
	.short	0x0104
.L_pool_0786:
	.short	0x0108
.L_pool_0788:
	.short	0x0110
	.short	0x0000	! raw: .word 0x0000
.L_pool_078C:
	.long	_L_brbegin_bss_0AB4
	mov.w	.L_pool_08A0,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_08A0,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	nop
	mov	r0,r1
	mov	r1,r2
	shll16	r2
	shll8	r2
	mov.l	.L_pool_08A4,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_08A0,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_08A0,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll16	r2
	mov.l	.L_pool_08A8,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_08A0,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_08A0,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll8	r2
	mov.l	.L_pool_08AC,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_08A0,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_08A0,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	mov.w	.L_pool_08A2,r1
	and	r8,r1
	mov	r1,r8
	or	r2,r8
	mov.l	.L_pool_08B0,r1
	mov	r8,r5
	mov.l	.L_pool_08B4,r0
	jsr	@r0
	mov.l	@r1,r4
	mov	r0,r1
	mov.l	.L_pool_08B8,r3
	jsr	@r3
	mov	r1,r4
	mov	r0,r1
	bra	.L_txt_0B3C
	mov.l	r1,@r12
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov.b	r0,@r12
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#1,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#2,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#3,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#4,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#5,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#6,r1
	mov.b	r0,@r1
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r12,r1
	add	#7,r1
	bra	.L_txt_0B3C
	mov.b	r0,@r1
.L_pool_08A0:
	.short	0x0114
.L_pool_08A2:
	.short	0xFF00
.L_pool_08A4:
	.long	0x00FFFFFF
.L_pool_08A8:
	.long	0xFF00FFFF
.L_pool_08AC:
	.long	0xFFFF00FF
.L_pool_08B0:
	.long	_L_dfops_txt_067C
.L_pool_08B4:
	.long	__mulsf3
.L_pool_08B8:
	.long	__fixsfsi
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	nop
	mov	r0,r1
	mov	r1,r2
	shll16	r2
	shll8	r2
	mov.l	.L_pool_0A18,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll16	r2
	mov.l	.L_pool_0A1C,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll8	r2
	mov.l	.L_pool_0A20,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	mov.w	.L_pool_0A14,r1
	and	r8,r1
	mov	r1,r8
	or	r2,r8
	mov.l	.L_pool_0A24,r1
	mov	r8,r5
	mov.l	.L_pool_0A28,r0
	jsr	@r0
	mov.l	@r1,r4
	mov	r0,r1
	mov.l	.L_pool_0A2C,r3
	jsr	@r3
	mov	r1,r4
	mov	r0,r2
	mov	r2,r1
	rotl	r1
	movt	r1
	add	r2,r1
	shar	r1
	bra	.L_txt_0B3C
	mov.w	r1,@r12
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	nop
	mov	r0,r1
	mov	r1,r2
	shll16	r2
	shll8	r2
	mov.l	.L_pool_0A18,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll16	r2
	mov.l	.L_pool_0A1C,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll8	r2
	mov.l	.L_pool_0A20,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0A12,r0
	mov.l	@r13,r1
	add	r14,r0
	mov.l	@r11,r4
	mov.w	.L_pool_0A12,r3
	mov.l	@(24,r1),r1
	add	r14,r3
	mov.l	r1,@r0
	mov.l	@r3,r3
	jsr	@r3
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	mov.w	.L_pool_0A14,r1
	and	r8,r1
	mov	r1,r8
	or	r2,r8
	mov.l	.L_pool_0A24,r1
	mov	r8,r5
	mov.l	.L_pool_0A28,r0
	jsr	@r0
	mov.l	@r1,r4
	mov	r0,r1
	mov.l	.L_pool_0A2C,r3
	jsr	@r3
	mov	r1,r4
	mov	r0,r1
	bra	.L_txt_0B3C
	mov.w	r1,@r12
	bra	.L_txt_0A32
	mov	#2,r3
	bra	.L_txt_0A32
	mov	#3,r3
.L_pool_0A12:
	.short	0x0114
.L_pool_0A14:
	.short	0xFF00
	.short	0x0000	! raw: .word 0x0000
.L_pool_0A18:
	.long	0x00FFFFFF
.L_pool_0A1C:
	.long	0xFF00FFFF
.L_pool_0A20:
	.long	0xFFFF00FF
.L_pool_0A24:
	.long	_L_dfops_txt_067C
.L_pool_0A28:
	.long	__mulsf3
.L_pool_0A2C:
	.long	__fixsfsi
	mov	#4,r3
.L_txt_0A32:
	mov.w	.L_pool_0B80,r0
	mov.l	r3,@(r0,r14)
	mov.w	.L_pool_0B80,r0
	mov.l	@(r0,r14),r0
	mov	#0,r10
	cmp/ge	r0,r10
	bt	.L_txt_0B3C
.L_txt_0A40:
	mov.w	.L_pool_0B82,r3
	mov.l	@r13,r1
	add	r14,r3
	mov.l	@r11,r4
	mov.w	.L_pool_0B82,r0
	mov.l	@(24,r1),r1
	add	r14,r0
	mov.l	r1,@r3
	mov.l	@r0,r0
	jsr	@r0
	add	#1,r10
	mov	r0,r1
	mov	r1,r2
	shll16	r2
	shll8	r2
	mov.l	.L_pool_0B90,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0B82,r3
	mov.l	@r13,r1
	add	r14,r3
	mov.l	@r11,r4
	mov.w	.L_pool_0B82,r0
	mov.l	@(24,r1),r1
	add	r14,r0
	mov.l	r1,@r3
	mov.l	@r0,r0
	jsr	@r0
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll16	r2
	mov.l	.L_pool_0B94,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0B82,r3
	mov.l	@r13,r1
	add	r14,r3
	mov.l	@r11,r4
	mov.w	.L_pool_0B82,r0
	mov.l	@(24,r1),r1
	add	r14,r0
	mov.l	r1,@r3
	mov.l	@r0,r0
	jsr	@r0
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	shll8	r2
	mov.l	.L_pool_0B98,r1
	and	r8,r1
	mov	r1,r8
	mov.w	.L_pool_0B82,r3
	mov.l	@r13,r1
	add	r14,r3
	mov.l	@r11,r4
	mov.w	.L_pool_0B82,r0
	mov.l	@(24,r1),r1
	add	r14,r0
	mov.l	r1,@r3
	mov.l	@r0,r0
	jsr	@r0
	or	r2,r8
	mov	r0,r1
	extu.b	r1,r2
	mov.w	.L_pool_0B84,r1
	and	r8,r1
	mov	r1,r8
	or	r2,r8
	mov.l	.L_pool_0B9C,r1
	mov	r8,r5
	mov.l	.L_pool_0BA0,r3
	jsr	@r3
	mov.l	@r1,r4
	mov	r0,r1
	mov.l	.L_pool_0BA4,r0
	jsr	@r0
	mov	r1,r4
	mov	r0,r1
	mov.l	r1,@r12
	mov.w	.L_pool_0B80,r3
	add	r14,r3
	mov.l	@r3,r3
	cmp/ge	r3,r10
	bf.s	.L_txt_0A40
	add	#4,r12
	bra	.L_txt_0B3C
	nop
	mov.w	.L_pool_0B86,r0
	add	r14,r0
	mov	r12,r6
	mov.l	@r0,r3
	mov	r11,r4
	mov.l	.L_pool_0BA8,r0
	jsr	@r0
	mov.l	@(12,r3),r5
	bra	.L_txt_0B3C
	nop
	mov	#0,r10
.L_txt_0B06:
	mov.l	@r13,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r11,r4
	mov	r0,r7
	mov	r7,r2
	add	#1,r2
	mov	#1,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_0B26
	mov	r14,r0
	mov.b	r7,@(r0,r10)
	add	#1,r10
	mov.w	.L_pool_0B88,r1
	cmp/gt	r1,r10
	bf	.L_txt_0B06
.L_txt_0B26:
	mov	#0,r1
	mov	r14,r0
	mov.b	r1,@(r0,r10)
	mov.l	@(8,r11),r4
	tst	r4,r4
	bf	.L_txt_0B34
	mov.l	@(16,r13),r4
.L_txt_0B34:
	mov.l	.L_pool_0BAC,r0
	jsr	@r0
	mov	r14,r5
	mov.l	r0,@r12
.L_txt_0B3C:
	mov.w	.L_pool_0B8A,r3
	add	r14,r3
	mov.l	@r3,r0
	add	#1,r0
	mov.l	r0,@r3
	mov.w	.L_pool_0B86,r3
	add	r14,r3
	mov.l	@r3,r0
	add	#16,r0
	mov.l	r0,@r3
	mov.w	.L_pool_0B8C,r3
	add	r14,r3
	mov.l	@r3,r0
	mov.w	.L_pool_0B8A,r3
	mov.l	@(4,r0),r1
	add	r14,r3
	mov.l	@r3,r3
	cmp/hs	r1,r3
	bt	.L_txt_0B66
	bra	.L_txt_06C6
	nop
.L_txt_0B66:
	mov.w	.L_pool_0B8E,r3
	add	r3,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
.L_pool_0B80:
	.short	0x010C
.L_pool_0B82:
	.short	0x0114
.L_pool_0B84:
	.short	0xFF00
.L_pool_0B86:
	.short	0x0110
.L_pool_0B88:
	.short	0x00FE
.L_pool_0B8A:
	.short	0x0108
.L_pool_0B8C:
	.short	0x0100
.L_pool_0B8E:
	.short	0x0118
.L_pool_0B90:
	.long	0x00FFFFFF
.L_pool_0B94:
	.long	0xFF00FFFF
.L_pool_0B98:
	.long	0xFFFF00FF
.L_pool_0B9C:
	.long	_L_dfops_txt_067C
.L_pool_0BA0:
	.long	__mulsf3
.L_pool_0BA4:
	.long	__fixsfsi
.L_pool_0BA8:
	.long	_L_dfops_txt_0680
.L_pool_0BAC:
	.long	BrResStrDup
_L_dfops_txt_0BB0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	r4,@r14
	mov	r5,r13
	mov	r6,r12
	mov	#0,r8
	mov.l	@(4,r13),r1
	mov	#0,r11
	cmp/hs	r1,r8
	bt.s	.L_txt_0C6C
	mov.l	@(8,r13),r9
	mov	r9,r10
	add	#4,r10
.L_txt_0BDA:
	mov.w	@r9,r1
	extu.w	r1,r2
	mov	#21,r1
	cmp/hi	r1,r2
	bt.s	.L_txt_0C60
	mov	r2,r1
	add	r1,r1
	mova	.L_pool_0BF4,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_0BF4:
	sts	fpscr,r0
	sts	fpscr,r0
	mov.b	@(r0,r2),r0
	mov.b	@(r0,r2),r0
	.short	0x0030	! raw: .word 0x0030
	.short	0x0030	! raw: .word 0x0030
	.short	0x0030	! raw: .word 0x0030
	mov.b	@(r0,r2),r0
	.short	0x0030	! raw: .word 0x0030
	mov.b	r3,@(r0,r0)
	.short	0x0030	! raw: .word 0x0030
	.short	0x0030	! raw: .word 0x0030
	.short	0x0030	! raw: .word 0x0030
	sts	fpscr,r0
	mov.b	@(r0,r2),r0
	.short	0x0030	! raw: .word 0x0030
	.short	0x0040	! raw: .word 0x0040
	sts	fpul,r0
	.short	0x0030	! raw: .word 0x0030
	mov.b	r3,@(r0,r0)
	.short	0x0038	! raw: ldtlb
	mov.b	@(r0,r3),r0
	bra	.L_txt_0C60
	add	#2,r8
	bra	.L_txt_0C60
	add	#4,r8
	bra	.L_txt_0C60
	add	#8,r8
	bra	.L_txt_0C60
	add	#12,r8
	bra	.L_txt_0C60
	add	#16,r8
	tst	r12,r12
	bt	.L_txt_0C40
	mov.l	@r10,r1
	mov	r12,r6
	bra	.L_txt_0C42
	add	r1,r6
.L_txt_0C40:
	mov	#0,r6
.L_txt_0C42:
	mov.l	@(12,r9),r5
	mov.l	.L_pool_0C84,r3
	jsr	@r3
	mov.l	@r14,r4
	bra	.L_txt_0C60
	add	r0,r8
	mov.l	@r10,r0
	mov.l	@(r0,r12),r4
	tst	r4,r4
	bt	.L_txt_0C5E
	mov.l	.L_pool_0C88,r0
	jsr	@r0
	nop
	add	r0,r8
.L_txt_0C5E:
	add	#1,r8
.L_txt_0C60:
	add	#1,r11
	add	#16,r10
	mov.l	@(4,r13),r1
	cmp/hs	r1,r11
	bf.s	.L_txt_0BDA
	add	#16,r9
.L_txt_0C6C:
	add	#4,r14
	mov	r14,r15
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
.L_pool_0C84:
	.long	_L_dfops_txt_0BB0
.L_pool_0C88:
	.long	strlen
_L_dfops_txt_0C8C:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	exts.b	r6,r5
	add	#109,r5
	.short	0x2073	! raw: .word 0x2073
	add	#114,r4
	exts.b	r6,r9
	negc	r3,r7
	mov.w	r2,@-r0
	add	#0,r3
_L_dfops_txt_0CA4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	@r10,r1
	mov	#0,r9
	cmp/hs	r1,r9
	bt.s	.L_txt_0CEC
	mov	r5,r11
	mov.l	.L_pool_0D08,r12
	mov	#0,r8
.L_txt_0CC4:
	mov.l	@(4,r10),r1
	add	r8,r1
	mov.l	@(4,r1),r4
	mov.b	@r4,r2
	mov.b	@r11,r1
	cmp/eq	r1,r2
	bf	.L_txt_0CE2
	jsr	@r12
	mov	r11,r5
	tst	r0,r0
	bf	.L_txt_0CE2
	mov.l	@(4,r10),r1
	add	r8,r1
	bra	.L_txt_0CF6
	mov.l	@r1,r0
.L_txt_0CE2:
	mov.l	@r10,r1
	add	#1,r9
	cmp/hs	r1,r9
	bf.s	.L_txt_0CC4
	add	#8,r8
.L_txt_0CEC:
	mov.l	.L_pool_0D0C,r4
	mov.l	.L_pool_0D10,r1
	jsr	@r1
	mov	r11,r5
	mov	#0,r0
.L_txt_0CF6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0D08:
	.long	strcmp
.L_pool_0D0C:
	.long	_L_dfops_txt_0C8C
.L_pool_0D10:
	.long	BrFailure
_L_dfops_txt_0D14:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	exts.b	r6,r5
	add	#109,r5
	mov.w	r2,@-r0
	mov.b	@r0,r4
_L_dfops_txt_0D24:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	@r4,r2
	mov	#0,r1
	cmp/hs	r2,r1
	bt.s	.L_txt_0D50
	mov	r15,r14
	mov.l	@(4,r4),r4
	mov	r2,r1
	shll2	r1
	add	r1,r1
	mov	r1,r2
	add	r4,r2
.L_txt_0D3E:
	mov.l	@r4,r1
	cmp/eq	r1,r5
	bf	.L_txt_0D4A
	mov.l	@(4,r4),r0
	bra	.L_txt_0D5C
	mov	r14,r15
.L_txt_0D4A:
	add	#8,r4
	cmp/hs	r2,r4
	bf	.L_txt_0D3E
.L_txt_0D50:
	mov.l	.L_pool_0D64,r4
	mov.l	.L_pool_0D68,r1
	jsr	@r1
	nop
	mov	#0,r0
	mov	r14,r15
.L_txt_0D5C:
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0D64:
	.long	_L_dfops_txt_0D14
.L_pool_0D68:
	.long	BrFailure
_L_dfops_txt_0D6C:
	mov.b	r2,@r0
	add	#116,r3
	add	#117,r2
	mov.b	@r7+,r3
	mov.b	r2,@r0
	mov.b	r2,@r0
	.short	0x2573	! raw: .word 0x2573
	.short	0x0A00	! raw: .word 0x0a00
_L_dfops_txt_0D7C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r8
	mov	r6,r10
	mov.l	@r8,r6
	mov.l	.L_pool_0DB4,r5
	mov.l	.L_pool_0DB8,r0
	jsr	@r0
	mov.l	@r9,r4
	mov.l	.L_pool_0DBC,r0
	mov	#4,r7
	mov	r10,r6
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
.L_pool_0DB4:
	.long	_L_dfops_txt_0D6C
.L_pool_0DB8:
	.long	BrFilePrintf
.L_pool_0DBC:
	.long	_L_dfops_txt_0E30
_L_dfops_txt_0DC0:
	xtrct	r2,r5
	cmp/eq	r3,r1
	add	#0,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DC8:
	mov.b	r6,@-r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DCC:
	mov.w	r7,@-r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DD0:
	mov.b	r6,@-r5
	mov.w	r2,@-r12
	extu.b	r2,r4
	mov.b	r6,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_0DDC:
	div0s	r6,r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DE0:
	.short	0x2573	! raw: .word 0x2573
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DE4:
	div0s	r6,r5
	mov.w	r2,@-r12
	mov.b	@r0,r7
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0DEC:
	div0s	r6,r5
	mov.w	r2,@-r12
	extu.b	r2,r7
	div0s	r6,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_0DF8:
	div0s	r6,r5
	mov.w	r2,@-r12
	extu.b	r2,r7
	div0s	r6,r5
	mov.w	r2,@-r12
	mov.b	@r0,r7
_L_dfops_txt_0E04:
	.short	0x2023	! raw: .word 0x2023
	mov.w	r2,@-r0
	add	#0,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0E0C:
	mov.w	r2,@-r2
	add	#34,r3
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_0E14:
	.short	0x4E55	! raw: .word 0x4e55
	.short	0x4C4C	! raw: shad	r4,r12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_0E1C:
	.short	0x2023	! raw: .word 0x2023
	mov.w	r2,@-r0
	add	#10,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0E24:
	cmp/eq	r15,r14
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0E2C:
	.short	0x4780	! raw: .word 0x4780
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_0E30:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-44,r15
	mov	r15,r14
	mov	r4,r13
	mov.l	r5,@(4,r14)
	mov.l	r6,@(8,r14)
	mov.l	r7,@(12,r14)
	mov	#0,r2
	mov.l	@(8,r5),r3
	mov.l	r2,@(16,r14)
	mov.l	@(4,r5),r1
	cmp/hs	r1,r2
	bf.s	.L_txt_0E5E
	mov.l	r3,@(24,r14)
	bra	.L_txt_12FE
	nop
.L_txt_0E5E:
	add	#8,r3
	mov.l	@(24,r14),r2
	mov.l	r3,@(32,r14)
	add	#12,r2
	mov.l	r2,@(36,r14)
	mov.l	@(24,r14),r3
.L_txt_0E6A:
	mov.l	@(8,r14),r12
	mov.l	@(12,r14),r2
	mov	#0,r0
	mov.l	@(4,r3),r1
	cmp/ge	r2,r0
	bt.s	.L_txt_0E90
	add	r1,r12
.L_txt_0E78:
	mov.l	.L_pool_10F8,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov	#32,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	mov.l	r0,@(40,r14)
	mov.l	@(40,r14),r0
	mov.l	@(12,r14),r2
	add	#1,r0
	cmp/ge	r2,r0
	bf	.L_txt_0E78
.L_txt_0E90:
	mov.l	@(24,r14),r3
	mov.w	@r3,r1
	mov.l	.L_pool_10FC,r5
	mov.l	@r13,r4
	extu.w	r1,r1
	mov	r1,r0
	shll2	r0
	mov.l	.L_pool_1100,r1
	mov.l	.L_pool_1104,r2
	jsr	@r2
	mov.l	@(r0,r1),r6
	mov.l	@(24,r14),r2
	mov	#1,r3
	mov.w	@r2,r1
	extu.w	r1,r7
	mov	#21,r1
	cmp/hi	r1,r7
	bf.s	.L_txt_0EBA
	mov.l	r3,@(20,r14)
	bra	.L_txt_129A
	nop
.L_txt_0EBA:
	mov	r7,r1
	add	r1,r1
	mova	.L_pool_0EC8,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
.L_pool_0EC8:
	mov.b	@(r0,r2),r0
	.short	0x003A	! raw: .word 0x003a
	.short	0x004A	! raw: .word 0x004a
	.short	0x0058	! raw: sets
	.short	0x0088	! raw: .word 0x0088
	mov.l	r9,@(r0,r0)
	mov.b	r10,@(r0,r0)
	.short	0x00C8	! raw: .word 0x00c8
	stc	sr,r1
	.short	0x0118	! raw: .word 0x0118
	.short	0x0128	! raw: .word 0x0128
	mov.l	@(r0,r4),r1
	mov.l	r7,@(r0,r1)
	mov.l	@(r0,r9),r1
	.short	0x01B8	! raw: .word 0x01b8
	stc	r5_bank,r1
	.short	0x0350	! raw: .word 0x0350
	mov.l	r11,@(r0,r3)
	.short	0x0068	! raw: .word 0x0068
	.short	0x01EA	! raw: .word 0x01ea
	mov.b	@(r0,r7),r2
	.short	0x02DA	! raw: .word 0x02da
	mov.b	@r12,r6
	mov.l	.L_pool_1108,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_110C,r5
	mov.b	@r12,r6
	mov.l	.L_pool_1104,r2
	mov.l	@r13,r4
	jsr	@r2
	extu.b	r6,r6
	bra	.L_txt_129A
	mov	r0,r8
	mov.w	@r12,r6
	mov.l	.L_pool_1108,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_110C,r5
	mov.w	@r12,r6
	mov.l	.L_pool_1104,r2
	mov.l	@r13,r4
	jsr	@r2
	extu.w	r6,r6
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_1110,r5
	mov.l	@r12,r1
	mov.l	.L_pool_1104,r3
	mov.l	@r13,r4
	mov	r1,r7
	shlr8	r7
	extu.b	r7,r7
	mov	r1,r6
	shlr16	r6
	extu.b	r6,r6
	extu.b	r1,r1
	jsr	@r3
	mov.l	r1,@-r15
	mov	r0,r8
	bra	.L_txt_129A
	add	#4,r15
	mov.l	@r12,r6
	mov.l	.L_pool_1108,r5
	mov.l	.L_pool_1104,r2
	jsr	@r2
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	@r12,r6
	mov.l	.L_pool_110C,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_1114,r1
	jsr	@r1
	mov.l	@r12,r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1118,r1
	mov.l	@r1,r6
	mov.l	.L_pool_111C,r2
	jsr	@r2
	mov.l	@(4,r1),r7
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.w	@r12,r1
	mov.l	.L_pool_1124,r2
	mov.l	@(28,r14),r3
	extu.w	r1,r1
	mov.l	r1,@r14
	mov	r1,r4
	dmuls.l	r4,r2
	sts	macl,r4
	sts	mach,r3
	xtrct	r3,r4
	mov.l	.L_pool_1128,r2
	jsr	@r2
	nop
	mov.l	.L_pool_112C,r3
	mov	r0,r4
	mov.l	.L_pool_1130,r2
	jsr	@r2
	mov.l	@r3,r5
	mov.l	.L_pool_1134,r1
	jsr	@r1
	mov	r0,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_1134,r1
	jsr	@r1
	mov.l	@r12,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r2
	jsr	@r2
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	@r12,r6
	mov.l	@(4,r12),r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_1128,r2
	jsr	@r2
	mov.l	@r12,r4
	mov.l	.L_pool_112C,r3
	mov	r0,r4
	mov.l	.L_pool_1130,r2
	jsr	@r2
	mov.l	@r3,r5
	mov.l	.L_pool_1134,r1
	jsr	@r1
	mov	r0,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.w	@r12,r4
	mov.l	.L_pool_1128,r2
	jsr	@r2
	add	r4,r4
	mov.l	.L_pool_112C,r3
	mov	r0,r4
	mov.l	.L_pool_1130,r2
	jsr	@r2
	mov.l	@r3,r5
	mov.l	.L_pool_1134,r1
	jsr	@r1
	mov	r0,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.w	@r12,r4
	mov.l	.L_pool_1128,r2
	jsr	@r2
	extu.w	r4,r4
	mov.l	.L_pool_112C,r3
	mov	r0,r4
	mov.l	.L_pool_1130,r2
	jsr	@r2
	mov.l	@r3,r5
	mov.l	.L_pool_1134,r1
	jsr	@r1
	mov	r0,r4
	mov	r0,r6
	mov	r1,r7
	mov.l	.L_pool_1120,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.b	@r12,r5
	mov.l	@(36,r14),r2
	mov.l	.L_pool_1138,r0
	mov.l	@r2,r4
	jsr	@r0
	extu.b	r5,r5
	mov	r0,r6
	mov.l	.L_pool_113C,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.w	@r12,r5
	mov.l	@(36,r14),r2
	mov.l	.L_pool_1138,r0
	mov.l	@r2,r4
	jsr	@r0
	extu.w	r5,r5
	mov	r0,r6
	mov.l	.L_pool_113C,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	@(36,r14),r2
	mov.l	@r12,r5
	mov.l	.L_pool_1138,r0
	jsr	@r0
	mov.l	@r2,r4
	mov	r0,r6
	mov.l	.L_pool_113C,r5
	mov.l	.L_pool_1104,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
	mov.l	.L_pool_1128,r2
	jsr	@r2
	mov.l	@r12,r4
	mov.l	.L_pool_112C,r3
	mov	r0,r4
	mov.l	.L_pool_1130,r2
	jsr	@r2
	mov.l	@r3,r5
	mov.l	.L_pool_1134,r10
	jsr	@r10
	mov	r0,r4
	mov	r0,r8
	mov	r1,r9
	mov.l	@(4,r12),r4
	mov.l	.L_pool_1128,r3
	jsr	@r3
	mov.l	@r13,r11
	mov.l	.L_pool_112C,r2
	mov	r0,r4
	mov.l	.L_pool_1130,r3
	jsr	@r3
	mov.l	@r2,r5
	jsr	@r10
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov	r8,r6
	mov	r9,r7
	mov.l	.L_pool_1140,r5
	mov.l	.L_pool_1104,r2
	jsr	@r2
	mov	r11,r4
	mov	r0,r8
	bra	.L_txt_129A
	add	#8,r15
.L_pool_10F8:
	.long	_L_brbegin_bss_0AB4
.L_pool_10FC:
	.long	_L_dfops_txt_0DC0
.L_pool_1100:
	.long	_L_pmmem_dat_0E6C
.L_pool_1104:
	.long	BrFilePrintf
.L_pool_1108:
	.long	_L_dfops_txt_0DC8
.L_pool_110C:
	.long	_L_dfops_txt_0DCC
.L_pool_1110:
	.long	_L_dfops_txt_0DD0
.L_pool_1114:
	.long	__floatsidf
.L_pool_1118:
	.long	_L_dfops_txt_0E24
.L_pool_111C:
	.long	__muldf3
.L_pool_1120:
	.long	_L_dfops_txt_0DDC
.L_pool_1124:
	.long	0x01680000
.L_pool_1128:
	.long	__floatsisf
.L_pool_112C:
	.long	_L_dfops_txt_0E2C
.L_pool_1130:
	.long	__divsf3
.L_pool_1134:
	.long	__extendsfdf2
.L_pool_1138:
	.long	_L_dfops_txt_0D24
.L_pool_113C:
	.long	_L_dfops_txt_0DE0
.L_pool_1140:
	.long	_L_dfops_txt_0DE4
	mov.l	.L_pool_1318,r3
	jsr	@r3
	mov.l	@r12,r4
	mov.l	.L_pool_131C,r2
	mov	r0,r4
	mov.l	.L_pool_1320,r3
	jsr	@r3
	mov.l	@r2,r5
	mov.l	.L_pool_1324,r8
	jsr	@r8
	mov	r0,r4
	mov	r0,r9
	mov	r1,r10
	mov.l	@(8,r12),r4
	mov.l	.L_pool_1318,r2
	jsr	@r2
	mov.l	@r13,r11
	mov.l	.L_pool_131C,r3
	mov	r0,r4
	mov.l	.L_pool_1320,r2
	jsr	@r2
	mov.l	@r3,r5
	jsr	@r8
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov.l	.L_pool_1318,r3
	jsr	@r3
	mov.l	@(4,r12),r4
	mov.l	.L_pool_131C,r2
	mov	r0,r4
	mov.l	.L_pool_1320,r3
	jsr	@r3
	mov.l	@r2,r5
	jsr	@r8
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov	r9,r6
	mov	r10,r7
	mov.l	.L_pool_1328,r5
	mov.l	.L_pool_132C,r2
	jsr	@r2
	mov	r11,r4
	mov	r0,r8
	bra	.L_txt_129A
	add	#16,r15
	mov.l	.L_pool_1318,r3
	jsr	@r3
	mov.l	@r12,r4
	mov.l	.L_pool_131C,r2
	mov	r0,r4
	mov.l	.L_pool_1320,r3
	jsr	@r3
	mov.l	@r2,r5
	mov.l	.L_pool_1324,r8
	jsr	@r8
	mov	r0,r4
	mov	r0,r9
	mov	r1,r10
	mov.l	@(12,r12),r4
	mov.l	.L_pool_1318,r2
	jsr	@r2
	mov.l	@r13,r11
	mov.l	.L_pool_131C,r3
	mov	r0,r4
	mov.l	.L_pool_1320,r2
	jsr	@r2
	mov.l	@r3,r5
	jsr	@r8
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov.l	.L_pool_1318,r3
	jsr	@r3
	mov.l	@(8,r12),r4
	mov.l	.L_pool_131C,r2
	mov	r0,r4
	mov.l	.L_pool_1320,r3
	jsr	@r3
	mov.l	@r2,r5
	jsr	@r8
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov.l	.L_pool_1318,r2
	jsr	@r2
	mov.l	@(4,r12),r4
	mov.l	.L_pool_131C,r3
	mov	r0,r4
	mov.l	.L_pool_1320,r2
	jsr	@r2
	mov.l	@r3,r5
	jsr	@r8
	mov	r0,r4
	mov.l	r1,@-r15
	mov.l	r0,@-r15
	mov	r9,r6
	mov	r10,r7
	mov.l	.L_pool_1330,r5
	mov.l	.L_pool_132C,r3
	jsr	@r3
	mov	r11,r4
	mov	r0,r8
	bra	.L_txt_129A
	add	#24,r15
	mov.l	@(36,r14),r2
	mov.l	@r13,r4
	mov.l	@r2,r1
	mov.l	.L_pool_1334,r5
	mov.l	.L_pool_132C,r3
	jsr	@r3
	mov.l	@r1,r6
	mov	r0,r8
	mov.l	@(32,r14),r3
	mov	#0,r2
	mov.l	@r3,r1
	tst	r1,r1
	bt.s	.L_txt_125E
	mov.l	r2,@(20,r14)
	mov	#39,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_1252
	mov	r1,r9
.L_txt_123C:
	mov.l	.L_pool_1338,r2
	mov.l	@r2,r1
	mov.l	@r13,r5
	mov	#32,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	mov.l	r0,@(40,r14)
	mov.l	@(40,r14),r0
	add	#1,r0
	cmp/gt	r9,r0
	bf	.L_txt_123C
.L_txt_1252:
	mov.l	@(32,r14),r3
	mov.l	@r13,r4
	mov.l	.L_pool_133C,r5
	mov.l	.L_pool_132C,r2
	jsr	@r2
	mov.l	@r3,r6
.L_txt_125E:
	mov.l	.L_pool_1338,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov.l	@(28,r1),r1
	jsr	@r1
	mov	#10,r4
	mov.l	.L_pool_1340,r0
	mov.l	@(36,r14),r2
	mov	r12,r6
	mov.l	@(12,r14),r7
	mov	r13,r4
	mov.l	@r2,r5
	jsr	@r0
	add	#2,r7
	bra	.L_txt_129C
	mov.l	@(20,r14),r3
	mov.l	@r12,r6
	tst	r6,r6
	bt	.L_txt_1290
	mov.l	.L_pool_1344,r5
	mov.l	.L_pool_132C,r3
	jsr	@r3
	mov.l	@r13,r4
	bra	.L_txt_129A
	mov	r0,r8
.L_txt_1290:
	mov.l	.L_pool_1348,r5
	mov.l	.L_pool_132C,r2
	jsr	@r2
	mov.l	@r13,r4
	mov	r0,r8
.L_txt_129A:
	mov.l	@(20,r14),r3
.L_txt_129C:
	tst	r3,r3
	bt.s	.L_txt_12D8
	mov.l	@(16,r14),r2
	mov.l	@(32,r14),r2
	mov.l	@r2,r1
	tst	r1,r1
	bt.s	.L_txt_12D6
	mov	r8,r0
	mov	#39,r1
	cmp/gt	r1,r0
	bt	.L_txt_12CC
	mov	r1,r9
.L_txt_12B4:
	mov.l	.L_pool_1338,r3
	mov.l	@r3,r1
	mov.l	@r13,r5
	mov	#32,r4
	mov.l	@(28,r1),r1
	jsr	@r1
	mov.l	r0,@(40,r14)
	mov.l	@(40,r14),r0
	add	#1,r0
	cmp/gt	r9,r0
	bf.s	.L_txt_12B4
	mov.l	@(32,r14),r2
.L_txt_12CC:
	mov.l	@r13,r4
	mov.l	.L_pool_134C,r5
	mov.l	.L_pool_132C,r3
	jsr	@r3
	mov.l	@r2,r6
.L_txt_12D6:
	mov.l	@(16,r14),r2
.L_txt_12D8:
	mov.l	@(32,r14),r3
	add	#1,r2
	mov.l	r2,@(16,r14)
	add	#16,r3
	mov.l	@(36,r14),r2
	mov.l	r3,@(32,r14)
	mov.l	@(24,r14),r3
	add	#16,r2
	mov.l	r2,@(36,r14)
	add	#16,r3
	mov.l	@(4,r14),r2
	mov.l	r3,@(24,r14)
	mov.l	@(16,r14),r3
	mov.l	@(4,r2),r1
	cmp/hs	r1,r3
	bt.s	.L_txt_12FE
	mov.l	@(24,r14),r3
	bra	.L_txt_0E6A
	nop
.L_txt_12FE:
	add	#44,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_1318:
	.long	__floatsisf
.L_pool_131C:
	.long	_L_dfops_txt_0E2C
.L_pool_1320:
	.long	__divsf3
.L_pool_1324:
	.long	__extendsfdf2
.L_pool_1328:
	.long	_L_dfops_txt_0DEC
.L_pool_132C:
	.long	BrFilePrintf
.L_pool_1330:
	.long	_L_dfops_txt_0DF8
.L_pool_1334:
	.long	_L_dfops_txt_0DE0
.L_pool_1338:
	.long	_L_brbegin_bss_0AB4
.L_pool_133C:
	.long	_L_dfops_txt_0E04
.L_pool_1340:
	.long	_L_dfops_txt_0E30
.L_pool_1344:
	.long	_L_dfops_txt_0E0C
.L_pool_1348:
	.long	_L_dfops_txt_0E14
.L_pool_134C:
	.long	_L_dfops_txt_0E1C
_L_dfops_txt_1350:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	add	#101,r4
	add	#116,r8
	and	r6,r0
	mov.w	@r6+,r4
	mov.b	@r7+,r14
	mov.l	@r6+,r9
	mov.l	@r7,r5
	mov.l	r2,@r0
	.short	0x2573	! raw: .word 0x2573
	mov.b	r0,@r2
_L_dfops_txt_136C:
	ldc	r9,r6_bank
	exts.w	r6,r3
	add	#114,r2
	mov	r6,r5
	add	#32,r4
	add	#116,r3
	add	#117,r2
	mov.b	@r7+,r3
	add	#114,r5
	mov.b	@r2,r5
	mov.w	@r6,r14
	mov.w	@r6+,r13
	mov.l	r2,@r0
	.short	0x2573	! raw: .word 0x2573
	mov.b	r0,@r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_138C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r9
	mov	r6,r11
	mov	r14,r6
	add	#4,r6
	mov.l	.L_pool_13F0,r0
	jsr	@r0
	mov	r14,r5
	mov.l	.L_pool_13F4,r5
	mov.l	.L_pool_13F8,r8
	jsr	@r8
	mov.l	@r14,r4
	tst	r0,r0
	bt	.L_txt_13C0
	mov.l	.L_pool_13FC,r4
	mov.l	.L_pool_1400,r1
	jsr	@r1
	mov.l	@r14,r5
.L_txt_13C0:
	mov.l	@r9,r5
	jsr	@r8
	mov.l	@(4,r14),r4
	tst	r0,r0
	bt	.L_txt_13D2
	mov.l	.L_pool_1404,r4
	mov.l	.L_pool_1400,r1
	jsr	@r1
	mov.l	@(4,r14),r5
.L_txt_13D2:
	mov.l	.L_pool_1408,r0
	mov	r11,r6
	mov	r9,r5
	jsr	@r0
	mov	r10,r4
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
.L_pool_13F0:
	.long	_L_dfops_txt_0218
.L_pool_13F4:
	.long	_L_dfops_txt_0314
.L_pool_13F8:
	.long	strcmp
.L_pool_13FC:
	.long	_L_dfops_txt_1350
.L_pool_1400:
	.long	BrFailure
.L_pool_1404:
	.long	_L_dfops_txt_136C
.L_pool_1408:
	.long	_L_dfops_txt_147C
_L_dfops_txt_140C:
	mov.l	@(56,r6),r5
	swap.b	r7,r5
	add	#101,r0
	mov.b	@r7+,r3
	mov.b	@r6+,r5
	mov.w	r4,@-r0
	.short	0x4F46	! raw: .word 0x4f46
	and	r6,r0
	mov.b	@r2,r14
	add	#116,r3
	add	#114,r2
	add	#99,r5
	add	#117,r4
	add	#101,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_142C:
	mov.l	@(56,r6),r5
	exts.b	r6,r11
	not	r7,r15
	mov.b	@r2,r14
	mov.w	@r6+,r13
	mov.l	@r6,r13
	mov.l	@r7,r5
	and	r6,r0
	mov.w	@r6+,r4
	mov.b	@r7+,r14
	mov.l	@r6+,r9
	mov.l	@r7,r5
	mov.l	r2,@r0
	.short	0x2573	! raw: .word 0x2573
	mov.b	r0,@r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_144C:
	ldc	r9,r6_bank
	exts.w	r6,r3
	add	#114,r2
	mov	r6,r5
	add	#32,r4
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1460:
	ldc	r9,r6_bank
	exts.w	r6,r3
	add	#114,r2
	mov	r6,r5
	add	#32,r4
	add	#101,r6
	mov.b	@r7+,r3
	mov.l	@r7,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1474:
	.short	0x40F0	! raw: .word 0x40f0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_147C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-56,r15
	mov	r15,r14
	mov.l	r4,@(16,r14)
	mov.l	r5,@(20,r14)
	mov.l	r6,@(24,r14)
	mov	#0,r2
	mov.l	@(8,r5),r3
	mov.l	r2,@(28,r14)
	mov.l	@(4,r5),r1
	cmp/hs	r1,r2
	bf.s	.L_txt_14A8
	mov.l	r3,@(32,r14)
	bra	.L_txt_1834
	nop
.L_txt_14A8:
	mov.l	.L_pool_1718,r13
	mov	r3,r12
	add	#12,r12
.L_txt_14AE:
	mov.l	.L_pool_171C,r0
	mov.l	@(32,r14),r10
	mov	r14,r6
	mov.l	@(24,r14),r8
	add	#4,r6
	mov.l	@(4,r10),r1
	mov	r14,r5
	mov.l	@(16,r14),r4
	jsr	@r0
	add	r1,r8
	tst	r0,r0
	bf.s	.L_txt_14D2
	mov.l	@(32,r14),r2
	mov.l	.L_pool_1720,r4
	mov.l	.L_pool_1724,r11
	jsr	@r11
	nop
	mov.l	@(32,r14),r2
.L_txt_14D2:
	mov.w	@r2,r1
	extu.w	r1,r1
	mov	r1,r0
	shll2	r0
	mov.l	.L_pool_1728,r1
	mov.l	@(r0,r1),r5
	mov.l	.L_pool_172C,r0
	jsr	@r0
	mov.l	@r14,r4
	tst	r0,r0
	bt.s	.L_txt_14F4
	mov.l	@(32,r14),r10
	mov.l	.L_pool_1730,r4
	mov.l	.L_pool_1724,r3
	jsr	@r3
	mov.l	@r14,r5
	mov.l	@(32,r14),r10
.L_txt_14F4:
	mov.w	@r10,r1
	extu.w	r1,r7
	mov	#21,r1
	cmp/hi	r1,r7
	bf.s	.L_txt_1504
	mov.l	@(28,r14),r3
	bra	.L_txt_181C
	nop
.L_txt_1504:
	mov	r7,r1
	add	r1,r1
	mova	.L_pool_1514,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_1514:
	mov.b	@(r0,r2),r0
	.short	0x003A	! raw: .word 0x003a
	.short	0x0048	! raw: clrs
	mov.l	r5,@(r0,r0)
	stc	r4_bank,r0
	.short	0x00D0	! raw: .word 0x00d0
	mov.l	@(r0,r13),r0
	mov.l	@(r0,r15),r0
	mov.b	@(r0,r3),r1
	mov.l	@(r0,r4),r1
	.short	0x0158	! raw: .word 0x0158
	.short	0x0178	! raw: .word 0x0178
	stc	r2_bank,r1
	stc	r4_bank,r1
	mov.l	@(r0,r12),r1
	.short	0x01DA	! raw: .word 0x01da
	stc	r3_bank,r2
	mov.l	r13,@(r0,r2)
	mov.b	r6,@(r0,r0)
	stc	r6_bank,r1
	.short	0x01E8	! raw: .word 0x01e8
	mov.l	@(r0,r14),r1
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1734,r11
	jsr	@r11
	mov	#0,r5
	bra	.L_txt_181A
	mov.b	r0,@r8
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1738,r2
	jsr	@r2
	mov	#0,r5
	bra	.L_txt_181A
	mov.b	r0,@r8
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1734,r3
	jsr	@r3
	mov	#0,r5
	bra	.L_txt_181A
	mov.w	r0,@r8
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1738,r10
	jsr	@r10
	mov	#0,r5
	bra	.L_txt_181A
	mov.w	r0,@r8
	mov	r14,r9
	add	#8,r9
	mov	#0,r6
	mov	r9,r5
	mov.l	.L_pool_1738,r11
	jsr	@r11
	mov.l	@(4,r14),r4
	mov.l	@(8,r14),r1
	mov.l	r0,@(44,r14)
	mov.b	@r1,r0
	cmp/eq	#44,r0
	bt.s	.L_txt_159C
	mov	#0,r6
	mov.l	.L_pool_173C,r4
	mov.l	.L_pool_1724,r2
	jsr	@r2
	nop
	mov	#0,r6
.L_txt_159C:
	mov	r9,r5
	mov.l	@(8,r14),r4
	mov.l	.L_pool_1738,r3
	jsr	@r3
	add	#1,r4
	mov.l	@(8,r14),r1
	mov.l	r0,@(52,r14)
	mov.b	@r1,r0
	cmp/eq	#44,r0
	bt.s	.L_txt_15BC
	mov	#0,r6
	mov.l	.L_pool_173C,r4
	mov.l	.L_pool_1724,r10
	jsr	@r10
	nop
	mov	#0,r6
.L_txt_15BC:
	mov	r9,r5
	mov.l	@(8,r14),r4
	mov.l	.L_pool_1738,r11
	jsr	@r11
	add	#1,r4
	mov.l	@(44,r14),r1
	mov.l	@(52,r14),r2
	shll16	r1
	shll8	r2
	or	r2,r1
	or	r0,r1
	bra	.L_txt_181A
	mov.l	r1,@r8
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1734,r3
	jsr	@r3
	mov	#0,r5
	bra	.L_txt_181A
	mov.l	r0,@r8
	mov.l	@(4,r14),r4
	mov	#0,r6
	mov.l	.L_pool_1738,r10
	jsr	@r10
	mov	#0,r5
	bra	.L_txt_181A
	mov.l	r0,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1740,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1744,r11
	jsr	@r11
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1748,r0
	jsr	@r0
	nop
	bra	.L_txt_181A
	mov.l	r0,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1740,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1744,r2
	jsr	@r2
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1748,r0
	jsr	@r0
	nop
	mov.l	r0,@(12,r14)
	mov	r0,r1
	mov.l	.L_pool_174C,r3
	mov.l	@(36,r14),r11
	mov.l	.L_pool_1750,r10
	mov.l	@(40,r14),r2
	dmuls.l	r1,r3
	mov	#-1,r2
	shll8	r2
	mov.l	r10,@r2
	sts	mach,r11
	mov.l	r11,@(16,r2)
	sts	macl,r1
	mov.l	r1,@(20,r2)
	mov.l	@(20,r2),r1
	bra	.L_txt_181A
	mov.w	r1,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1754,r1
	jsr	@r1
	nop
	bra	.L_txt_181A
	mov.l	r0,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov.l	r0,@r8
	bra	.L_txt_181A
	mov.l	r1,@(4,r8)
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1740,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1744,r3
	jsr	@r3
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1748,r0
	jsr	@r0
	nop
	bra	.L_txt_181A
	mov.l	r0,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1740,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1744,r10
	jsr	@r10
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1748,r0
	jsr	@r0
	nop
	mov	r0,r1
	rotl	r1
	movt	r1
	add	r0,r1
	shar	r1
	bra	.L_txt_181A
	mov.w	r1,@r8
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1740,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1744,r11
	jsr	@r11
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1748,r0
	jsr	@r0
	nop
	bra	.L_txt_181A
	mov.w	r0,@r8
	mov.l	@(4,r14),r5
	mov.l	.L_pool_1758,r0
	jsr	@r0
	mov.l	@r12,r4
	bra	.L_txt_181A
	mov.b	r0,@r8
	mov.l	@(4,r14),r5
	mov.l	.L_pool_1758,r0
	jsr	@r0
	mov.l	@r12,r4
	bra	.L_txt_181A
	mov.w	r0,@r8
	mov.l	@(4,r14),r5
	mov.l	.L_pool_1758,r0
	bra	.L_txt_1814
	mov.l	@r12,r4
	mov	#2,r2
	bra	.L_txt_1706
	mov.l	r2,@(52,r14)
	mov	#3,r3
	bra	.L_txt_1706
	mov.l	r3,@(52,r14)
	mov	#4,r10
	mov.l	r10,@(52,r14)
.L_txt_1706:
	mov.l	@(52,r14),r11
	mov	#0,r9
	cmp/ge	r11,r9
	bf.s	.L_txt_1714
	mov.l	@(28,r14),r3
	bra	.L_txt_181C
	nop
.L_txt_1714:
	bra	.L_txt_1762
	mov.l	@(4,r14),r1
.L_pool_1718:
	.long	atof
.L_pool_171C:
	.long	_L_dfops_txt_0218
.L_pool_1720:
	.long	_L_dfops_txt_140C
.L_pool_1724:
	.long	BrFailure
.L_pool_1728:
	.long	_L_pmmem_dat_0E6C
.L_pool_172C:
	.long	strcmp
.L_pool_1730:
	.long	_L_dfops_txt_142C
.L_pool_1734:
	.long	strtol
.L_pool_1738:
	.long	strtoul
.L_pool_173C:
	.long	_L_dfops_txt_144C
.L_pool_1740:
	.long	_L_dfops_txt_1474
.L_pool_1744:
	.long	__muldf3
.L_pool_1748:
	.long	__fixdfsi
.L_pool_174C:
	.long	0x00010000
.L_pool_1750:
	.long	0x01680000
.L_pool_1754:
	.long	__truncdfsf2
.L_pool_1758:
	.long	_L_dfops_txt_0CA4
.L_txt_175C:
	mov.l	@(4,r14),r1
.L_txt_175E:
	add	#1,r1
	mov.l	r1,@(4,r14)
.L_txt_1762:
	mov.b	@r1,r0
	cmp/eq	#44,r0
	bt.s	.L_txt_175C
	cmp/eq	#32,r0
	bt.s	.L_txt_175C
	cmp/eq	#9,r0
	bt.s	.L_txt_175E
	mov.l	@(4,r14),r1
	mov.b	@r1,r1
	tst	r1,r1
	bf	.L_txt_1780
	mov.l	.L_pool_184C,r4
	mov.l	.L_pool_1850,r2
	jsr	@r2
	nop
.L_txt_1780:
	jsr	@r13
	mov.l	@(4,r14),r4
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_1854,r1
	mov.l	@r1,r6
	mov.l	.L_pool_1858,r3
	jsr	@r3
	mov.l	@(4,r1),r7
	mov	r0,r4
	mov	r1,r5
	mov.l	.L_pool_185C,r0
	jsr	@r0
	nop
	mov.l	@(4,r14),r1
	bra	.L_txt_17A8
	mov.l	r0,@r8
.L_txt_17A2:
	bt	.L_txt_17B8
	add	#1,r1
	mov.l	r1,@(4,r14)
.L_txt_17A8:
	mov.b	@r1,r0
	tst	r0,r0
	bt.s	.L_txt_17B8
	cmp/eq	#44,r0
	bt.s	.L_txt_17B8
	cmp/eq	#32,r0
	bf.s	.L_txt_17A2
	cmp/eq	#9,r0
.L_txt_17B8:
	mov.l	@(52,r14),r10
	add	#1,r9
	cmp/ge	r10,r9
	bf.s	.L_txt_1714
	add	#4,r8
	bra	.L_txt_181C
	mov.l	@(28,r14),r3
	mov.l	@r12,r1
	mov.l	@(4,r14),r4
	mov.l	.L_pool_1860,r0
	jsr	@r0
	mov.l	@r1,r5
	tst	r0,r0
	bt	.L_txt_17DC
	mov.l	.L_pool_1864,r4
	mov.l	.L_pool_1850,r11
	jsr	@r11
	mov.l	@(4,r14),r5
.L_txt_17DC:
	mov.l	@r12,r5
	mov.l	.L_pool_1868,r0
	mov.l	@(16,r14),r4
	jsr	@r0
	mov	r8,r6
	bra	.L_txt_181C
	mov.l	@(28,r14),r3
	mov.l	.L_pool_1860,r0
	mov.l	.L_pool_186C,r5
	jsr	@r0
	mov.l	@(4,r14),r4
	tst	r0,r0
	bt.s	.L_txt_1800
	mov.l	@(4,r14),r5
	mov.b	@r5,r0
	cmp/eq	#34,r0
	bt.s	.L_txt_1806
	mov.l	@(16,r14),r2
.L_txt_1800:
	mov	#0,r1
	bra	.L_txt_181A
	mov.l	r1,@r8
.L_txt_1806:
	mov.l	@(8,r2),r4
	tst	r4,r4
	bf.s	.L_txt_1812
	add	#1,r5
	mov.l	.L_pool_1870,r1
	mov.l	@r1,r4
.L_txt_1812:
	mov.l	.L_pool_1874,r0
.L_txt_1814:
	jsr	@r0
	nop
	mov.l	r0,@r8
.L_txt_181A:
	mov.l	@(28,r14),r3
.L_txt_181C:
	mov.l	@(32,r14),r10
	add	#16,r12
	mov.l	@(20,r14),r11
	add	#1,r3
	mov.l	r3,@(28,r14)
	add	#16,r10
	mov.l	@(4,r11),r1
	cmp/hs	r1,r3
	bt.s	.L_txt_1834
	mov.l	r10,@(32,r14)
	bra	.L_txt_14AE
	nop
.L_txt_1834:
	add	#56,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#1,r0
.L_pool_184C:
	.long	_L_dfops_txt_1460
.L_pool_1850:
	.long	BrFailure
.L_pool_1854:
	.long	_L_dfops_txt_1474
.L_pool_1858:
	.long	__muldf3
.L_pool_185C:
	.long	__fixdfsi
.L_pool_1860:
	.long	strcmp
.L_pool_1864:
	.long	_L_dfops_txt_136C
.L_pool_1868:
	.long	_L_dfops_txt_147C
.L_pool_186C:
	.long	_L_dfops_txt_0E14
.L_pool_1870:
	.long	_L_brbegin_bss_0AC4
.L_pool_1874:
	.long	BrResStrDup
_L_dfops_txt_1878:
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
	mov	r5,r11
	mov	r6,r12
	mov	#1,r9
	mov.l	@(4,r11),r1
	mov	#0,r10
	cmp/hs	r1,r10
	bt.s	.L_txt_18C2
	mov.l	@(8,r11),r8
.L_txt_189C:
	mov.w	@r8,r1
	extu.w	r1,r0
	cmp/eq	#16,r0
	bf.s	.L_txt_18B6
	mov	r12,r6
	mov	r13,r4
	mov.l	@(4,r8),r1
	mov.l	.L_pool_18D8,r2
	mov.l	@(12,r8),r5
	jsr	@r2
	add	r1,r6
	bra	.L_txt_18B8
	add	r0,r9
.L_txt_18B6:
	add	#1,r9
.L_txt_18B8:
	add	#1,r10
	mov.l	@(4,r11),r1
	cmp/hs	r1,r10
	bf.s	.L_txt_189C
	add	#16,r8
.L_txt_18C2:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_18D8:
	.long	_L_dfops_txt_1878
DfStructWriteArray:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r11
	mov	r5,r10
	mov	r7,r12
	mov	#0,r8
	cmp/ge	r12,r8
	bt.s	.L_txt_1910
	mov	r6,r9
.L_txt_18FA:
	mov	r9,r6
	mov.l	@(4,r11),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r11,r4
	add	#1,r8
	mov.l	@(12,r10),r1
	cmp/ge	r12,r8
	bf.s	.L_txt_18FA
	add	r1,r9
.L_txt_1910:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov	r8,r0
	rts
	mov.l	@r15+,r8
DfStructReadArray:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r11
	mov	r7,r12
	mov	#0,r8
	cmp/ge	r12,r8
	bt.s	.L_txt_1966
	mov	r6,r9
.L_txt_1942:
	mov.l	.L_pool_197C,r1
	mov.l	@r1,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov.l	@r10,r4
	tst	r0,r0
	bf.s	.L_txt_1966
	mov	r9,r6
	mov.l	@(4,r10),r1
	mov	r11,r5
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r10,r4
	add	#1,r8
	mov.l	@(12,r11),r1
	cmp/ge	r12,r8
	bf.s	.L_txt_1942
	add	r1,r9
.L_txt_1966:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov	r8,r0
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_197C:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_1980:
	mov.l	@(4,r4),r3
	mov.l	@(20,r5),r4
	mov.l	@(56,r4),r2
	mov.l	@(52,r4),r15
	.short	0x4F44	! raw: .word 0x4f44
	.short	0x454C	! raw: shad	r4,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1990:
	mov.l	@(4,r4),r3
	mov.l	@(20,r5),r4
	mov.l	@(56,r4),r2
	mov.l	@(24,r4),r15
	stc.l	spc,@-r1
	stc.l	r5_bank,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_19A0:
	mov.l	@(48,r4),r0
	ldc	r1,spc
	shll	r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19A8:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	.short	0x434C	! raw: shad	r4,r3
	.short	0x4950	! raw: .word 0x4950
	mov.l	@(0,r5),r15
	.short	0x4C41	! raw: .word 0x4c41
	.short	0x4E45	! raw: .word 0x4e45
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_19BC:
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	shll	r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19C4:
	.short	0x4641	! raw: .word 0x4641
	.short	0x4345	! raw: .word 0x4345
	mov.l	@(0,r0),r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19CC:
	.short	0x4341	! raw: .word 0x4341
	.short	0x4D45	! raw: .word 0x4d45
	mov.l	@(4,r4),r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19D4:
	.short	0x4C49	! raw: .word 0x4c49
	.short	0x4748	! raw: .word 0x4748
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19DC:
	mac.w	@r4+,@r2+
	mov.l	@(56,r4),r5
	stc.l	r5_bank,@-r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19E4:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	.short	0x4944	! raw: .word 0x4944
	ldc	r5,spc
	mov.l	@(36,r4),r4
	mov.l	@(36,r5),r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_19F8:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(48,r4),r3
	.short	0x4154	! raw: .word 0x4154
	mac.w	@r4+,@r9+
	shll	r14
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1A10:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	mac.w	@r4+,@r12+
	.short	0x4F4B	! raw: .word 0x4f4b
	mov.l	@(20,r5),r15
	mov.l	@(0,r0),r0
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1A24:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	.short	0x4555	! raw: .word 0x4555
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(0,r0),r2
_L_dfops_txt_1A34:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	mov.l	@(20,r5),r1
	.short	0x4154	! raw: .word 0x4154
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1A44:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(8,r5),r4
	.short	0x4958	! raw: .word 0x4958
	div1	r3,r3
	mov.l	@(48,r4),r15
	mov.l	@(0,r0),r0
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1A5C:
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	mac.w	@r5+,@r13+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(8,r5),r4
	.short	0x4958	! raw: .word 0x4958
	div1	r3,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1A70:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	.short	0x4348	! raw: .word 0x4348
	.short	0x494C	! raw: shad	r4,r9
	shll	r4
_L_dfops_txt_1A80:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	mac.w	@r4+,@r2+
	mov.l	@(56,r4),r5
	stc.l	r5_bank,@-r4
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1A90:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	.short	0x4341	! raw: .word 0x4341
	.short	0x4D45	! raw: .word 0x4d45
	mov.l	@(4,r4),r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1AA0:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	.short	0x4C49	! raw: .word 0x4c49
	.short	0x4748	! raw: .word 0x4748
	mov.l	@(0,r0),r4
_L_dfops_txt_1AAC:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1ABC:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	mov.l	@(8,r5),r4
	ldc	r1,spc
	mov.l	@(24,r4),r3
	sts.l	fpul,@-r15
	shll	r13
_L_dfops_txt_1ACC:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	shll	r12
_L_dfops_txt_1AD8:
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(0,r0),r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1AE0:
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(0,r0),r0
_L_dfops_txt_1AE8:
	mov.l	@(36,r4),r0
	mov.l	@(20,r4),r8
	stc.l	r5_bank,@-r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1AF0:
	mov.l	@(12,r4),r3
	mov.l	@(20,r4),r2
	ldc	r5,spc
	mac.w	@r4+,@r4+
	sts.l	fpul,@-r15
	mov.l	@(8,r5),r15
	.short	0x4546	! raw: .word 0x4546
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B00:
	ldc	r9,spc
	.short	0x4445	! raw: .word 0x4445
	mov.l	@(60,r5),r8
	mov.l	@(32,r4),r3
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r5+
	mov.l	@(20,r4),r2
	shll	r6
_L_dfops_txt_1B10:
	ldc	r9,spc
	.short	0x4445	! raw: .word 0x4445
	mov.l	@(60,r5),r8
	.short	0x424C	! raw: shad	r4,r2
	ldc	r5,spc
	mac.w	@r5+,@r4+
	mov.l	@(20,r4),r2
	shll	r6
_L_dfops_txt_1B20:
	.short	0x4F50	! raw: .word 0x4f50
	stc.l	spc,@-r1
	.short	0x4954	! raw: .word 0x4954
	mov.l	@(60,r5),r9
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(60,r5),r0
	mov.l	@(20,r4),r2
	shll	r6
_L_dfops_txt_1B30:
	mac.w	@r4+,@r3+
	mac.w	@r4+,@r12+
	mov.l	@(8,r5),r5
	mov.l	@(52,r4),r15
	.short	0x4150	! raw: .word 0x4150
	mov.l	@(8,r5),r15
	.short	0x4546	! raw: .word 0x4546
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B40:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	mac.w	@r5+,@r12+
	cmp/eq	r0,r1
_L_dfops_txt_1B4C:
	.short	0x4641	! raw: .word 0x4641
	.short	0x4345	! raw: .word 0x4345
	mov.l	@(52,r4),r15
	.short	0x4154	! raw: .word 0x4154
	sts.l	fpul,@-r5
	.short	0x4941	! raw: .word 0x4941
	shll	r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B5C:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4641	! raw: .word 0x4641
	.short	0x4345	! raw: .word 0x4345
	mov.l	@(60,r5),r3
	cmp/eq	r0,r1
_L_dfops_txt_1B68:
	mov.l	@(20,r4),r6
	mov.l	@(16,r5),r2
	.short	0x4558	! raw: .word 0x4558
	mov.l	@(20,r5),r15
	mov.l	@(0,r0),r6
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B74:
	mov.l	@(20,r4),r6
	mov.l	@(16,r5),r2
	stc.l	spc,@-r9
	stc.l	r5_bank,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1B80:
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B90:
	mov.l	@(36,r4),r0
	mov.l	@(60,r4),r6
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1B98:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4341	! raw: .word 0x4341
	.short	0x4D45	! raw: .word 0x4d45
	mov.l	@(4,r4),r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BA4:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4C49	! raw: .word 0x4c49
	.short	0x4748	! raw: .word 0x4748
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BB0:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(36,r4),r15
	.short	0x4E46	! raw: .word 0x4e46
	shll	r15
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BBC:
	ldc	r1,spc
	.short	0x494D	! raw: shld	r4,r9
	mov.l	@(8,r5),r15
	.short	0x4154	! raw: .word 0x4154
	shll	r5
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BC8:
	ldc	r1,spc
	.short	0x494D	! raw: shld	r4,r9
	mov.l	@(16,r5),r15
	mov.l	@(4,r4),r2
	stc.l	r5_bank,@-r14
	mac.w	@r4+,@r6+
	mov.l	@(52,r4),r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BD8:
	ldc	r1,spc
	.short	0x494D	! raw: shld	r4,r9
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1BE0:
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	shll	r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BEC:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	shll	r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1BF8:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4641	! raw: .word 0x4641
	.short	0x4345	! raw: .word 0x4345
	mov.l	@(0,r0),r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1C04:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	mov.l	@(20,r4),r6
	mov.l	@(16,r5),r2
	stc.l	spc,@-r9
	stc.l	r5_bank,@-r5
	mov.l	@(20,r5),r15
	mov.l	@(0,r0),r6
_L_dfops_txt_1C14:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	mov.l	@(20,r4),r6
	mov.l	@(16,r5),r2
	stc.l	spc,@-r9
	stc.l	r5_bank,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1C24:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1C38:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	.short	0x4348	! raw: .word 0x4348
	.short	0x494C	! raw: shad	r4,r9
	shll	r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1C48:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	mov.l	@(36,r4),r3
	.short	0x424C	! raw: shad	r4,r2
	ldc	r9,spc
	shll	r7
_L_dfops_txt_1C58:
	.short	0x4F4C	! raw: shad	r4,r15
	mac.w	@r5+,@r4+
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(0,r0),r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1C64:
	.short	0x4144	! raw: .word 0x4144
	mac.w	@r5+,@r4+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1C74:
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1C80:
	mov.l	@(36,r4),r0
	mov.l	@(20,r4),r8
	.short	0x4C4D	! raw: shld	r4,r12
	.short	0x4150	! raw: .word 0x4150
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_1C8C:
	mov.l	@(48,r4),r2
	mac.w	@r5+,@r5+
	.short	0x494D	! raw: shld	r4,r9
	ldc.l	@r1+,spc
	mac.w	@r5+,@r5+
	mov.l	@(48,r4),r0
	ldc	r1,spc
	shll	r5
_L_dfops_txt_1C9C:
	.short	0x494D	! raw: shld	r4,r9
	ldc.l	@r1+,spc
	mac.w	@r5+,@r5+
	mov.l	@(48,r4),r0
	ldc	r1,spc
	shll	r5
_L_dfops_txt_1CA8:
	ldc	r5,spc
	shll	r4
_L_dfops_txt_1CAC:
	mov.w	r2,@-r10
	mov.w	r3,@r13
	cmp/ge	r7,r6
	mov.w	r2,@-r0
	negc	r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1CB8:
	mov.b	r3,@r10
	add	#37,r8
	sub	r3,r0
	add	#32,r8
	mov.b	r6,@-r5
	.short	0x0A00	! raw: .word 0x0a00
_L_dfops_txt_1CC4:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r2
	mov	#58,r1
	cmp/hi	r1,r2
	bt.s	.L_txt_1CE4
	mov	r6,r7
	mov	r2,r0
	shll2	r0
	mov.l	.L_pool_1CFC,r1
	mov.l	@(r0,r1),r6
	mov.l	.L_pool_1D00,r5
	mov.l	.L_pool_1D04,r0
	bra	.L_txt_1CEC
	mov.l	@r4,r4
.L_txt_1CE4:
	mov.l	.L_pool_1D08,r5
	mov.l	@r4,r4
	mov.l	.L_pool_1D04,r0
	mov	r2,r6
.L_txt_1CEC:
	jsr	@r0
	nop
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_1CFC:
	.long	_L_pmmem_dat_0EC4
.L_pool_1D00:
	.long	_L_dfops_txt_1CAC
.L_pool_1D04:
	.long	BrFilePrintf
.L_pool_1D08:
	.long	_L_dfops_txt_1CB8
_L_dfops_txt_1D0C:
	.short	0x4368	! raw: .word 0x4368
	add	#110,r5
	mov.b	@r2,r11
	.short	0x4944	! raw: .word 0x4944
	mulu	r6,r0
	mov.b	@r7+,r15
	mov.l	r6,@-r0
	mov.w	@r7+,r15
	mov.b	@r6+,r14
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1D20:
	.short	0x4368	! raw: .word 0x4368
	add	#110,r5
	mov.b	@r2,r11
	.short	0x4944	! raw: .word 0x4944
	mulu	r6,r0
	mov.b	@r7+,r15
	or	r6,r0
	exts.w	r6,r14
	add	#110,r7
	cmp/eq	r2,r10
	.short	0x2573	! raw: .word 0x2573
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1D38:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r5,r11
	mov	r14,r6
	add	#4,r6
	mov.l	.L_pool_1DD8,r0
	jsr	@r0
	mov	r14,r5
	tst	r0,r0
	bf.s	.L_txt_1D5E
	mov.l	@r14,r1
	bra	.L_txt_1DC4
	mov	#-1,r0
.L_txt_1D5E:
	mov.b	@r1,r0
	cmp/eq	#42,r0
	bt.s	.L_txt_1D70
	mov.l	@r14,r1
	mov.l	.L_pool_1DDC,r4
	mov.l	.L_pool_1DE0,r1
	jsr	@r1
	nop
	mov.l	@r14,r1
.L_txt_1D70:
	mov	r1,r4
	add	#1,r4
	mov.l	r4,@r14
	mov.b	@r4,r0
	cmp/eq	#48,r0
	bf.s	.L_txt_1D8A
	mov	#0,r9
	mov.l	.L_pool_1DE4,r0
	mov	#0,r6
	jsr	@r0
	mov	#0,r5
	bra	.L_txt_1DB2
	mov	r0,r9
.L_txt_1D8A:
	mov.l	.L_pool_1DE8,r10
	mov.l	.L_pool_1DEC,r8
.L_txt_1D8E:
	mov.l	@r8,r4
	jsr	@r10
	mov.l	@r14,r5
	tst	r0,r0
	bt	.L_txt_1DA2
	add	#1,r9
	mov	#58,r1
	cmp/hi	r1,r9
	bf.s	.L_txt_1D8E
	add	#4,r8
.L_txt_1DA2:
	mov	#58,r1
	cmp/hi	r1,r9
	bf.s	.L_txt_1DB4
	tst	r11,r11
	mov.l	.L_pool_1DF0,r4
	mov.l	.L_pool_1DE0,r1
	jsr	@r1
	mov.l	@r14,r5
.L_txt_1DB2:
	tst	r11,r11
.L_txt_1DB4:
	bt.s	.L_txt_1DC2
	mov.l	@(4,r14),r4
	mov.l	.L_pool_1DE4,r0
	mov	#0,r6
	jsr	@r0
	mov	#0,r5
	mov.l	r0,@r11
.L_txt_1DC2:
	mov	r9,r0
.L_txt_1DC4:
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_1DD8:
	.long	_L_dfops_txt_0218
.L_pool_1DDC:
	.long	_L_dfops_txt_1D0C
.L_pool_1DE0:
	.long	BrFailure
.L_pool_1DE4:
	.long	strtoul
.L_pool_1DE8:
	.long	strcmp
.L_pool_1DEC:
	.long	_L_pmmem_dat_0EC4
.L_pool_1DF0:
	.long	_L_dfops_txt_1D20
_L_dfops_txt_1DF4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r9
	mov	r6,r10
	mov.l	r5,@r14
	mov.l	.L_pool_1E3C,r8
	mov.l	@r8,r1
	mov	#1,r6
	mov.l	@r9,r7
	mov	#4,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r14,r4
	mov.l	r10,@r14
	mov.l	@r8,r1
	mov	#1,r6
	mov.l	@r9,r7
	mov	#4,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r14,r4
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_1E3C:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_1E40:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov.l	.L_pool_1EBC,r9
	mov.l	@r9,r1
	mov	r4,r8
	mov.l	@r8,r4
	mov	r15,r14
	mov.l	@(20,r1),r0
	jsr	@r0
	mov	r5,r10
	tst	r0,r0
	bf.s	.L_txt_1EAA
	mov	#-1,r0
	mov.l	@r9,r1
	movt	r6
	mov.l	@r8,r7
	mov	#4,r5
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r14,r4
	mov.l	@r9,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov.l	@r8,r4
	tst	r0,r0
	bf.s	.L_txt_1EAA
	mov	#-1,r0
	mov	r14,r4
	mov.l	@r14,r1
	add	#4,r4
	mov.l	@r8,r7
	mov.l	r1,@r14
	mov.l	@r9,r1
	movt	r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	#4,r5
	mov.l	@r9,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov.l	@r8,r4
	tst	r0,r0
	bf.s	.L_txt_1EAA
	mov	#-1,r0
	tst	r10,r10
	bt.s	.L_txt_1EA8
	mov.l	@(4,r14),r1
	mov.l	r1,@r10
.L_txt_1EA8:
	mov.l	@r14,r0
.L_txt_1EAA:
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_1EBC:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_1EC0:
	.short	0x2063	! raw: .word 0x2063
	mov.w	@r7+,r15
	mov.b	@r7+,r14
	mov.w	r2,@-r0
	negc	r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1ECC:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r6
	mov.l	.L_pool_1EE4,r5
	mov.l	.L_pool_1EE8,r0
	jsr	@r0
	mov.l	@r4,r4
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_1EE4:
	.long	_L_dfops_txt_1EC0
.L_pool_1EE8:
	.long	BrFilePrintf
_L_dfops_txt_1EEC:
	exts.w	r6,r3
	add	#110,r5
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1EF4:
	exts.w	r6,r14
	mov.w	r6,@-r0
	mov.w	@r6+,r12
	mov.w	@r6+,r13
	mov.b	@r7+,r14
	.short	0x2063	! raw: .word 0x2063
	mov.w	@r7+,r15
	mov.b	@r7+,r14
	mov.l	r6,@-r0
	mov.l	@r7,r15
	.short	0x2063	! raw: .word 0x2063
	mov.w	@r7+,r8
	neg	r6,r14
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1F10:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r14,r6
	add	#4,r6
	mov.l	.L_pool_1F4C,r0
	jsr	@r0
	mov	r14,r5
	mov.l	.L_pool_1F50,r5
	mov.l	.L_pool_1F54,r0
	jsr	@r0
	mov.l	@r14,r4
	tst	r0,r0
	bt	.L_txt_1F36
	mov.l	.L_pool_1F58,r4
	mov.l	.L_pool_1F5C,r1
	jsr	@r1
	nop
.L_txt_1F36:
	mov.l	.L_pool_1F60,r0
	mov	#0,r6
	mov.l	@(4,r14),r4
	jsr	@r0
	mov	#0,r5
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_1F4C:
	.long	_L_dfops_txt_0218
.L_pool_1F50:
	.long	_L_dfops_txt_1EEC
.L_pool_1F54:
	.long	strcmp
.L_pool_1F58:
	.long	_L_dfops_txt_1EF4
.L_pool_1F5C:
	.long	BrFailure
.L_pool_1F60:
	.long	strtoul
_L_dfops_txt_1F64:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	r5,@r14
	mov.l	.L_pool_1F88,r1
	mov.l	@r1,r1
	mov	#1,r6
	mov.l	@r4,r7
	mov	#4,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r14,r4
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_1F88:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_1F8C:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_1FB0,r1
	mov.l	@r1,r1
	mov	#1,r6
	mov.l	@r4,r7
	mov	#4,r5
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r14,r4
	mov.l	@r14+,r0
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_1FB0:
	.long	_L_brbegin_bss_0AB4
DfCountSizeText:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#1,r0
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1FC0:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#4,r0
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_1FCC:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-12,r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r12
	mov	r6,r13
	cmp/eq	r12,r13
	bf.s	.L_txt_1FF2
	mov	r7,r10
	mul.l	r10,r12
	sts	macl,r12
	movt	r10
.L_txt_1FF2:
	mov	r10,r0
	cmp/eq	#1,r0
	bf.s	.L_txt_1FFE
	mul.l	r12,r10
	bra	.L_txt_2036
	mov	r8,r0
.L_txt_1FFE:
	mov.l	@(44,r14),r0
	sts	macl,r1
	mul.l	r0,r1
	mov.l	.L_pool_204C,r0
	jsr	@r0
	sts	macl,r4
	mov.l	r0,@r14
	mov	r8,r11
	mov	#0,r9
	cmp/ge	r10,r9
	bt.s	.L_txt_2034
	mov.l	@r14,r1
.L_txt_2016:
	mov.l	@(44,r14),r0
	mov	r11,r5
	mul.l	r0,r12
	mov	r1,r4
	mov.l	r1,@(8,r14)
	sts	macl,r8
	mov.l	.L_pool_2050,r0
	jsr	@r0
	sts	macl,r6
	add	r13,r11
	add	#1,r9
	mov.l	@(8,r14),r1
	cmp/ge	r10,r9
	bf.s	.L_txt_2016
	add	r8,r1
.L_txt_2034:
	mov.l	@r14,r0
.L_txt_2036:
	add	#12,r14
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
.L_pool_204C:
	.long	BrScratchAllocate
.L_pool_2050:
	.long	memcpy
_L_dfops_txt_2054:
	mov.b	r2,@r0
	extu.b	r6,r2
	mov	r6,r15
	mov.b	@r2,r11
	mov.b	r6,@-r5
	.short	0x0A00	! raw: .word 0x0a00
_L_dfops_txt_2060:
	mov.b	r2,@r0
	add	#105,r3
	add	#101,r10
	mov.w	r2,@-r0
	negc	r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_206C:
	mov.b	r2,@r0
	mov.b	r2,@r0
	mov.b	r3,@r5
	sub	r7,r8
	cmp/eq	r2,r10
	mov.b	r3,@r5
	sub	r7,r2
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_207C:
	mov.b	r3,@r5
	sub	r7,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_2084:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r10
	mov.l	r5,@r14
	mov	r6,r5
	mov	r7,r6
	mov.l	@(36,r14),r7
	mov.l	.L_pool_2168,r0
	mov.l	@(40,r14),r2
	mul.l	r5,r7
	mov.l	r2,@-r15
	mov.l	@r14,r4
	jsr	@r0
	sts	macl,r12
	mov	r0,r13
	mov.l	.L_pool_216C,r5
	mov.l	.L_pool_2170,r11
	mov.l	@r10,r4
	jsr	@r11
	mov	r12,r6
	mov.l	@r10,r4
	mov.l	.L_pool_2174,r5
	jsr	@r11
	mov.l	@(40,r14),r6
	mov.l	@(40,r14),r2
	mov	#0,r8
	mul.l	r12,r2
	mov	r13,r9
	bra	.L_txt_212A
	add	#4,r15
.L_txt_20D0:
	mov	#31,r1
	and	r8,r1
	tst	r1,r1
	bf	.L_txt_20E8
	mov	r8,r6
	mov.b	@r9,r7
	mov.l	.L_pool_2178,r5
	mov.l	@r10,r4
	jsr	@r11
	extu.b	r7,r7
	bra	.L_txt_20F4
	cmp/pz	r8
.L_txt_20E8:
	mov.b	@r9,r6
	mov.l	.L_pool_217C,r5
	mov.l	@r10,r4
	jsr	@r11
	extu.b	r6,r6
	cmp/pz	r8
.L_txt_20F4:
	bt.s	.L_txt_20FA
	mov	r8,r0
	add	#31,r0
.L_txt_20FA:
	mov	r0,r1
	shar	r1
	shar	r1
	shar	r1
	shar	r1
	shar	r1
	shll2	r1
	add	r1,r1
	shll2	r1
	mov	r8,r0
	sub	r1,r0
	cmp/eq	#31,r0
	bf.s	.L_txt_2124
	mov.l	@(40,r14),r2
	mov.l	.L_pool_2180,r1
	mov.l	@r1,r1
	mov.l	@r10,r5
	mov.l	@(28,r1),r1
	jsr	@r1
	mov	#10,r4
	mov.l	@(40,r14),r2
.L_txt_2124:
	mul.l	r12,r2
	add	#1,r8
	add	#1,r9
.L_txt_212A:
	sts	macl,r1
	cmp/ge	r1,r8
	bf.s	.L_txt_20D0
	mov	r8,r0
	and	#31,r0
	tst	r0,r0
	bt	.L_txt_2144
	mov.l	@r10,r5
	mov.l	.L_pool_2180,r1
	mov.l	@r1,r1
	mov.l	@(28,r1),r1
	jsr	@r1
	mov	#10,r4
.L_txt_2144:
	mov.l	@r14,r2
	cmp/eq	r2,r13
	bt	.L_txt_2150
	mov.l	.L_pool_2184,r1
	jsr	@r1
	mov	r13,r4
.L_txt_2150:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_2168:
	.long	_L_dfops_txt_1FCC
.L_pool_216C:
	.long	_L_dfops_txt_2054
.L_pool_2170:
	.long	BrFilePrintf
.L_pool_2174:
	.long	_L_dfops_txt_2060
.L_pool_2178:
	.long	_L_dfops_txt_206C
.L_pool_217C:
	.long	_L_dfops_txt_207C
.L_pool_2180:
	.long	_L_brbegin_bss_0AB4
.L_pool_2184:
	.long	BrScratchFree
_L_dfops_txt_2188:
	extu.b	r6,r2
	mov	r6,r15
	mov.b	@r0,r11
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_2190:
	exts.w	r6,r14
	mov.l	r6,@r0
	exts.w	r6,r12
	neg	r6,r3
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_219C:
	add	#105,r3
	add	#101,r10
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_21A4:
	exts.w	r6,r14
	.short	0x2073	! raw: .word 0x2073
	negc	r7,r9
	mov.b	@r0,r5
_L_dfops_txt_21AC:
	extu.b	r6,r2
	mov	r6,r15
	mov.b	@r2,r11
	add	#105,r3
	add	#101,r10
	xtrct	r6,r0
	mov	r7,r9
	mov.w	@r6,r13
	add	#99,r4
	mov.b	@r0,r8
_L_dfops_txt_21C0:
	lds.l	@r4+,fpscr
	.short	0x426C	! raw: shad	r6,r2
	mov	r6,r15
	mov.l	@r5,r11
	mov.w	@r6,r5
	mov.b	@r5+,r4
	swap.b	r7,r5
	add	#58,r4
	mov.l	r6,@r0
	exts.w	r6,r12
	neg	r6,r3
	mov.b	r7,@-r0
	exts.w	r6,r15
	cmp/str	r6,r0
	exts.b	r6,r15
	negc	r3,r7
	mov.w	r2,@-r0
	mov.b	@r0,r4
_L_dfops_txt_21E4:
	extu.b	r6,r2
	mov	r6,r15
	mov.b	@r2,r11
	mov.b	@r6+,r1
	mov.l	@r7,r4
	mov	r7,r5
	add	#32,r3
	swap.w	r6,r13
	add	#109,r3
	mov.b	@r7+,r1
	swap.b	r6,r3
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_21FC:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-20,r15
	mov	r15,r14
	mov	r4,r13
	mov	r5,r11
	mov.l	r6,@(12,r14)
	mov.l	r7,@(16,r14)
	mov	r14,r8
	add	#8,r8
	mov	r14,r10
	add	#4,r10
	mov	r8,r6
	mov.l	.L_pool_2364,r0
	jsr	@r0
	mov	r10,r5
	mov.l	.L_pool_2368,r5
	mov.l	.L_pool_236C,r12
	jsr	@r12
	mov.l	@(4,r14),r4
	mov	r0,r1
	tst	r1,r1
	bt.s	.L_txt_2242
	mov	#0,r6
	mov.l	.L_pool_2370,r4
	mov.l	.L_pool_2374,r1
	jsr	@r1
	nop
	mov	#0,r6
.L_txt_2242:
	mov	#0,r5
	mov.l	.L_pool_2378,r0
	jsr	@r0
	mov.l	@(8,r14),r4
	mov	r0,r9
	mov	r8,r6
	mov	r10,r5
	mov.l	.L_pool_2364,r12
	jsr	@r12
	mov	r13,r4
	mov.l	.L_pool_237C,r5
	mov.l	.L_pool_236C,r0
	jsr	@r0
	mov.l	@(4,r14),r4
	mov	r0,r1
	tst	r1,r1
	bt.s	.L_txt_2270
	mov	#0,r6
	mov.l	.L_pool_2380,r4
	mov.l	.L_pool_2374,r1
	jsr	@r1
	nop
	mov	#0,r6
.L_txt_2270:
	mov	#0,r5
	mov.l	.L_pool_2378,r12
	jsr	@r12
	mov.l	@(8,r14),r4
	mov	r0,r1
	mov.l	@(16,r14),r0
	cmp/eq	r0,r1
	bt.s	.L_txt_228C
	tst	r11,r11
	mov.l	.L_pool_2384,r4
	mov.l	.L_pool_2374,r1
	jsr	@r1
	nop
	tst	r11,r11
.L_txt_228C:
	bf.s	.L_txt_22B0
	mov.l	@(12,r14),r12
	mov	#55,r12
	add	r14,r12
	mov.b	@r12,r12
	mov.l	@(16,r14),r0
	mov.l	@(8,r13),r4
	mul.l	r0,r9
	tst	r4,r4
	bf.s	.L_txt_22A6
	extu.b	r12,r6
	mov.l	.L_pool_2388,r1
	mov.l	@r1,r4
.L_txt_22A6:
	mov.l	.L_pool_238C,r0
	jsr	@r0
	sts	macl,r5
	bra	.L_txt_22C0
	mov	r0,r11
.L_txt_22B0:
	mov.l	@r12,r1
	cmp/ge	r9,r1
	bt.s	.L_txt_22C2
	mov	r14,r1
	mov.l	.L_pool_2390,r4
	mov.l	.L_pool_2374,r1
	jsr	@r1
	mov	r9,r5
.L_txt_22C0:
	mov	r14,r1
.L_txt_22C2:
	add	#2,r1
	mov.l	@(12,r14),r0
	mov	#0,r2
	mov.l	r9,@r0
	mov.b	r2,@r1
	mov.l	@(16,r14),r12
	mul.l	r12,r9
	mov	#0,r8
	sts	macl,r1
	cmp/ge	r1,r8
	bt.s	.L_txt_234A
	mov	r14,r10
	add	#1,r10
	mov	r14,r6
.L_txt_22DE:
	add	#8,r6
	mov	r14,r5
	add	#4,r5
	mov.l	.L_pool_2364,r0
	jsr	@r0
	mov	r13,r4
	mov.l	@(4,r14),r4
	mov	#16,r6
	mov.l	.L_pool_2394,r12
	jsr	@r12
	mov	#0,r5
	mov	r0,r1
	cmp/eq	r1,r8
	bt.s	.L_txt_2306
	mov.l	@(8,r14),r2
	mov.l	.L_pool_2374,r1
	mov.l	.L_pool_2398,r4
	jsr	@r1
	nop
	mov.l	@(8,r14),r2
.L_txt_2306:
	mov.b	@r2,r1
	tst	r1,r1
	bt	.L_txt_233E
.L_txt_230C:
	mov	r2,r3
	add	#1,r3
	mov.b	@r3,r1
	tst	r1,r1
	bt.s	.L_txt_233E
	mov	#16,r6
	mov	#0,r5
	mov.b	@r2,r1
	mov	r14,r4
	mov.b	r1,@r14
	mov.b	@r3,r1
	mov.l	.L_pool_2378,r0
	jsr	@r0
	mov.b	r1,@r10
	mov	r0,r1
	mov	r11,r0
	mov.b	r1,@(r0,r8)
	mov.l	@(8,r14),r1
	add	#2,r1
	mov.l	r1,@(8,r14)
	mov	r1,r2
	mov.b	@r2,r1
	tst	r1,r1
	bf.s	.L_txt_230C
	add	#1,r8
.L_txt_233E:
	mov.l	@(16,r14),r12
	mul.l	r12,r9
	sts	macl,r1
	cmp/ge	r1,r8
	bf.s	.L_txt_22DE
	mov	r14,r6
.L_txt_234A:
	add	#20,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov	r11,r0
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_2364:
	.long	_L_dfops_txt_0218
.L_pool_2368:
	.long	_L_dfops_txt_2188
.L_pool_236C:
	.long	strcmp
.L_pool_2370:
	.long	_L_dfops_txt_2190
.L_pool_2374:
	.long	BrFailure
.L_pool_2378:
	.long	strtoul
.L_pool_237C:
	.long	_L_dfops_txt_219C
.L_pool_2380:
	.long	_L_dfops_txt_21A4
.L_pool_2384:
	.long	_L_dfops_txt_21AC
.L_pool_2388:
	.long	_L_brbegin_bss_0AC4
.L_pool_238C:
	.long	BrResAllocate
.L_pool_2390:
	.long	_L_dfops_txt_21C0
.L_pool_2394:
	.long	strtol
.L_pool_2398:
	.long	_L_dfops_txt_21E4
_L_dfops_txt_239C:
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
	mov	r4,r10
	mov	r5,r11
	mov	r6,r5
	mov	r7,r6
	mov.l	@(40,r14),r7
	mov.l	.L_pool_2424,r0
	mov.l	@(44,r14),r9
	mul.l	r7,r5
	mov	r11,r4
	mov.l	r9,@(4,r14)
	sts	macl,r12
	sts	macl,r2
	mov.l	r2,@r14
	jsr	@r0
	mov.l	r9,@-r15
	mov	r0,r13
	mov.l	.L_pool_2428,r8
	mov.l	@r8,r1
	mov	#1,r6
	mov.l	@r10,r7
	mov	#4,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r14,r4
	mov	r14,r4
	mov.l	@r8,r1
	add	#4,r4
	mov.l	@r10,r7
	mov	#1,r6
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	#4,r5
	mov.l	@r8,r1
	mov	r9,r6
	mov.l	@r10,r7
	mov	r12,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r13,r4
	cmp/eq	r11,r13
	bt.s	.L_txt_240A
	add	#4,r15
	mov.l	.L_pool_242C,r1
	jsr	@r1
	mov	r13,r4
.L_txt_240A:
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_2424:
	.long	_L_dfops_txt_1FCC
.L_pool_2428:
	.long	_L_brbegin_bss_0AB4
.L_pool_242C:
	.long	BrScratchFree
_L_dfops_txt_2430:
	lds.l	@r4+,fpscr
	.short	0x426C	! raw: shad	r6,r2
	mov	r6,r15
	mov.l	@r5,r11
	mov.w	@r6,r5
	mov.l	@r4,r4
	exts.b	r6,r9
	mov.l	@r7,r1
	add	#58,r9
	mov.l	r6,@r0
	exts.w	r6,r12
	neg	r6,r3
	mov.b	r7,@-r0
	exts.w	r6,r15
	cmp/str	r6,r0
	exts.b	r6,r15
	negc	r3,r7
	mov.w	r2,@-r0
	mov.b	@r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_2458:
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
	mov	r4,r9
	mov	r5,r8
	mov	r6,r12
	mov	r7,r10
	mov.l	@(40,r14),r13
	mov.l	.L_pool_2504,r11
	mov.l	@r11,r1
	mov	#1,r6
	mov.l	@r9,r7
	mov	#4,r5
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r14,r4
	mov	r14,r4
	mov.l	@r14,r1
	add	#4,r4
	mov.l	@r9,r7
	mov.l	r1,@r14
	mov.l	@r11,r1
	mov	#1,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	#4,r5
	mov.l	@(4,r14),r1
	cmp/eq	r10,r1
	bt.s	.L_txt_24AC
	tst	r8,r8
	mov.l	.L_pool_2508,r4
	mov.l	.L_pool_250C,r1
	jsr	@r1
	nop
	tst	r8,r8
.L_txt_24AC:
	bf.s	.L_txt_24C8
	mov.l	@r14,r5
	mov.l	@r14,r1
	mov.l	@(8,r9),r4
	mul.l	r10,r1
	tst	r4,r4
	bf.s	.L_txt_24BE
	extu.b	r13,r6
	mov.l	@(16,r11),r4
.L_txt_24BE:
	mov.l	.L_pool_2510,r0
	jsr	@r0
	sts	macl,r5
	bra	.L_txt_24D8
	mov	r0,r8
.L_txt_24C8:
	mov.l	@r12,r1
	cmp/ge	r5,r1
	bt.s	.L_txt_24DA
	mov.l	@r14,r1
	mov.l	.L_pool_2514,r4
	mov.l	.L_pool_250C,r1
	jsr	@r1
	nop
.L_txt_24D8:
	mov.l	@r14,r1
.L_txt_24DA:
	mov.l	r1,@r12
	mov.l	.L_pool_2504,r1
	mov.l	@r1,r1
	mov.l	@r9,r7
	mov.l	@r14,r5
	mov	r10,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	add	#8,r14
	mov	r14,r15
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
.L_pool_2504:
	.long	_L_brbegin_bss_0AB4
.L_pool_2508:
	.long	_L_dfops_txt_21AC
.L_pool_250C:
	.long	BrFailure
.L_pool_2510:
	.long	BrResAllocate
.L_pool_2514:
	.long	_L_dfops_txt_2430
_L_dfops_txt_2518:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@(4,r14),r2
	mov.l	@(8,r14),r1
	mul.l	r2,r1
	sts	macl,r1
	mul.l	r6,r1
	sts	macl,r2
	mov	r2,r1
	add	#31,r1
	cmp/pz	r1
	bt	.L_txt_2534
	mov	r2,r1
	add	#62,r1
.L_txt_2534:
	shar	r1
	shar	r1
	shar	r1
	shar	r1
	shar	r1
	mov	r1,r0
	mov	r14,r15
	mov.l	@r15+,r14
	rts
	add	#2,r0
_L_dfops_txt_2548:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@(4,r14),r2
	mov.l	@(8,r14),r1
	mul.l	r2,r1
	sts	macl,r1
	mul.l	r6,r1
	mov.l	@r15+,r14
	sts	macl,r1
	mov	r1,r0
	rts
	add	#8,r0
_L_dfops_txt_2560:
	mov.w	@r6,r14
	mov.w	@r6+,r13
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_2568:
	exts.w	r6,r14
	mulu	r6,r0
	extu.w	r6,r1
	mov.b	@r0,r5
_L_dfops_txt_2570:
	exts.w	r6,r14
	mulu	r6,r0
	extu.w	r6,r1
	mov.b	@r2,r5
	add	#116,r3
	add	#105,r2
	not	r6,r14
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_2580:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r5,r8
	mov	r14,r6
	add	#4,r6
	mov.l	.L_pool_25E8,r0
	jsr	@r0
	mov	r14,r5
	mov.l	.L_pool_25EC,r5
	mov.l	.L_pool_25F0,r0
	jsr	@r0
	mov.l	@r14,r4
	tst	r0,r0
	bt.s	.L_txt_25B0
	mov.l	@(4,r14),r1
	mov.l	.L_pool_25F4,r4
	mov.l	.L_pool_25F8,r1
	jsr	@r1
	nop
	mov.l	@(4,r14),r1
.L_txt_25B0:
	tst	r1,r1
	bt	.L_txt_25BA
	mov.b	@r1,r0
	cmp/eq	#34,r0
	bt	.L_txt_25C2
.L_txt_25BA:
	mov.l	.L_pool_25FC,r4
	mov.l	.L_pool_25F8,r1
	jsr	@r1
	nop
.L_txt_25C2:
	mov.w	.L_pool_25E4,r9
	mov	r9,r6
	mov	r8,r4
	mov.l	@(4,r14),r5
	mov.l	.L_pool_2600,r0
	jsr	@r0
	add	#1,r5
	mov	#0,r1
	mov	r8,r0
	mov.b	r1,@(r0,r9)
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_25E4:
	.short	0x00FF
	.short	0x0000	! raw: .word 0x0000
.L_pool_25E8:
	.long	_L_dfops_txt_0218
.L_pool_25EC:
	.long	_L_dfops_txt_2560
.L_pool_25F0:
	.long	strcmp
.L_pool_25F4:
	.long	_L_dfops_txt_2568
.L_pool_25F8:
	.long	BrFailure
.L_pool_25FC:
	.long	_L_dfops_txt_2570
.L_pool_2600:
	.long	strncpy
_L_dfops_txt_2604:
	mov.b	r2,@r0
	mov.w	@r6,r14
	mov.w	@r6+,r13
	mov.l	r2,@r0
	.short	0x2573	! raw: .word 0x2573
	xor	r0,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_2614:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r5,r6
	tst	r6,r6
	bf.s	.L_txt_2622
	mov	r15,r14
	mov.l	.L_pool_2634,r6
.L_txt_2622:
	mov.l	.L_pool_2638,r5
	mov.l	.L_pool_263C,r0
	jsr	@r0
	mov.l	@r4,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
.L_pool_2634:
	.long	_L_dfops_txt_0E14
.L_pool_2638:
	.long	_L_dfops_txt_2604
.L_pool_263C:
	.long	BrFilePrintf
_L_dfops_txt_2640:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#1,r0
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_264C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	r5,r9
	mov	#0,r8
	mov.l	.L_pool_269C,r11
.L_txt_2662:
	mov.l	@r11,r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov.l	@r10,r4
	mov	r0,r3
	mov	r3,r2
	add	#1,r2
	mov	#1,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_2682
	mov	r9,r0
	mov.b	r3,@(r0,r8)
	add	#1,r8
	mov.w	.L_pool_2698,r1
	cmp/gt	r1,r8
	bf	.L_txt_2662
.L_txt_2682:
	mov	#0,r1
	mov	r9,r0
	mov.b	r1,@(r0,r8)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_2698:
	.short	0x00FE
	.short	0x0000	! raw: .word 0x0000
.L_pool_269C:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_26A0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r10
	tst	r10,r10
	bt.s	.L_txt_26D0
	mov	r4,r11
	mov.l	.L_pool_26F0,r1
	mov.l	@r1,r8
	mov.l	.L_pool_26F4,r0
	mov.l	@r11,r9
	jsr	@r0
	mov	r10,r4
	mov	r0,r1
	mov	r9,r7
	mov	r1,r6
	mov	#1,r5
	mov.l	@(36,r8),r0
	jsr	@r0
	mov	r10,r4
.L_txt_26D0:
	mov.l	.L_pool_26F0,r1
	mov.l	@r1,r1
	mov.l	@r11,r5
	mov.l	@(28,r1),r1
	jsr	@r1
	mov	#0,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_26F0:
	.long	_L_brbegin_bss_0AB4
.L_pool_26F4:
	.long	strlen
_L_dfops_txt_26F8:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	tst	r5,r5
	bf.s	.L_txt_2706
	mov	r15,r14
	bra	.L_txt_270E
	movt	r0
.L_txt_2706:
	mov	r5,r4
	mov.l	.L_pool_2718,r0
	jsr	@r0
	add	#1,r4
.L_txt_270E:
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_2718:
	.long	strlen
_L_dfops_txt_271C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r8
	mov.l	.L_pool_2768,r10
.L_txt_2730:
	mov.l	.L_pool_276C,r1
	mov.l	@r1,r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov.l	@r9,r4
	tst	r0,r0
	bf.s	.L_txt_2754
	mov	r8,r1
	tst	r1,r1
	bt.s	.L_txt_2754
	add	#-1,r8
	mov	r14,r6
	add	#4,r6
	mov	r14,r5
	jsr	@r10
	mov	r9,r4
	bra	.L_txt_2730
	nop
.L_txt_2754:
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_2768:
	.long	_L_dfops_txt_0218
.L_pool_276C:
	.long	_L_brbegin_bss_0AB4
_L_dfops_txt_2770:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_2790,r1
	mov.l	@r1,r1
	mov	r5,r2
	mov.l	@r4,r5
	mov	r15,r14
	mov.l	@(48,r1),r1
	jsr	@r1
	mov	r2,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_2790:
	.long	_L_brbegin_bss_0AB4
DfChunksInterpret:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r11
.L_txt_27AA:
	mov.l	@(4,r9),r1
.L_txt_27AC:
	mov	r14,r5
	mov.l	@(12,r1),r1
	mov	r9,r4
	jsr	@r1
	mov.l	r1,@(4,r14)
	cmp/eq	#-1,r0
	bf.s	.L_txt_27C0
	mov	r0,r10
	bra	.L_txt_282C
	mov	#0,r0
.L_txt_27C0:
	mov.l	@r11,r7
	mov	#0,r3
	cmp/ge	r7,r3
	bt	.L_txt_27D8
	mov.l	@(4,r11),r2
.L_txt_27CA:
	mov.l	@r2,r1
	cmp/eq	r1,r10
	bt	.L_txt_27D8
	add	#1,r3
	cmp/ge	r7,r3
	bf.s	.L_txt_27CA
	add	#12,r2
.L_txt_27D8:
	mov.l	@r11,r1
	cmp/ge	r1,r3
	bt.s	.L_txt_281E
	mov	r3,r1
	add	r1,r1
	add	r3,r1
	mov	r1,r8
	shll2	r8
	mov.l	@(4,r11),r2
	mov	r8,r1
	add	r2,r1
	add	#4,r1
	mov.b	@r1,r1
	extu.b	r1,r1
	tst	r1,r1
	bt	.L_txt_2802
	mov.l	@(4,r9),r1
	mov.l	@(20,r1),r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r12
.L_txt_2802:
	mov	r12,r7
	mov.l	@(4,r11),r1
	mov	r10,r5
	mov.l	@r14,r6
	add	r8,r1
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r1
	tst	r1,r1
	bt	.L_txt_27AA
	add	#8,r14
	bra	.L_txt_282E
	nop
.L_txt_281E:
	mov.l	@(4,r9),r1
	mov.l	@r14,r5
	mov.l	@(4,r1),r0
	jsr	@r0
	mov	r9,r4
	bra	.L_txt_27AC
	mov.l	@(4,r9),r1
.L_txt_282C:
	add	#8,r14
.L_txt_282E:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
_L_dfops_txt_2840:
	ldc	r9,r6_bank
	add	#97,r6
	mov.b	@r6+,r12
	mov.l	r6,@-r0
	extu.b	r6,r9
	mov.b	@r2,r5
	add	#114,r0
	extu.w	r6,r9
	mov.b	@r7+,r9
	mov.l	@r7+,r9
	mov.b	@r2,r5
	mov.w	@r6,r3
	extu.b	r6,r12
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_285C:
	mov.w	@r6,r4
	add	#97,r4
	swap.w	r6,r6
	mov.w	@r6+,r12
	.short	0x2E63	! raw: .word 0x2e63
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_2868:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_2884,r6
	mov.w	.L_pool_2880,r5
	mov.l	.L_pool_2888,r4
	mov.l	.L_pool_288C,r1
	jsr	@r1
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_2880:
	.short	0x067F
	.short	0x0000	! raw: .word 0x0000
.L_pool_2884:
	.long	_L_dfops_txt_2840
.L_pool_2888:
	.long	_L_dfops_txt_285C
.L_pool_288C:
	.long	BrFatal
_L_dfops_txt_2890:
	mov.l	@(20,r6),r2
	mov.b	@r6+,r1
	mov.l	r4,@r0
	exts.b	r6,r9
	mov.l	@r7,r1
	add	#0,r9
_L_dfops_txt_289C:
	mov.l	@(8,r7),r7
	mov.b	@r7+,r9
	mov.b	@r2,r5
	.short	0x4269	! raw: .word 0x4269
	mov.w	@r6,r14
	add	#121,r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_dfops_txt_28AC:
	mov.l	@(20,r6),r2
	mov.b	@r6+,r1
	mov.b	r5,@-r0
	swap.b	r7,r5
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_28B8:
	mov.l	@(8,r7),r7
	mov.b	@r7+,r9
	mov.b	@r2,r5
	mov.l	@(20,r6),r4
	add	#116,r8
	.short	0x0000	! raw: .word 0x0000
_L_dfops_txt_28C4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_28FC,r5
	mov.l	.L_pool_2900,r9
	jsr	@r9
	mov	#8,r6
	tst	r0,r0
	bf.s	.L_txt_28E2
	mov	#8,r6
	bra	.L_txt_28F0
	movt	r0
.L_txt_28E2:
	mov.l	.L_pool_2904,r5
	jsr	@r9
	mov	r8,r4
	tst	r0,r0
	bf.s	.L_txt_28F0
	mov	#2,r0
	mov	#0,r0
.L_txt_28F0:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_28FC:
	.long	_L_pmmem_dat_10F0
.L_pool_2900:
	.long	memcmp
.L_pool_2904:
	.long	_L_pmmem_dat_10F8
DfOpen:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r5,r10
	mov.l	.L_pool_2998,r1
	mov.l	@r1,r5
	tst	r10,r10
	bt.s	.L_txt_2930
	mov.l	r5,@r14
	add	#-12,r1
	mov.l	@r1,r1
	mov.l	@(12,r1),r0
	jsr	@r0
	nop
	bra	.L_txt_2940
	mov	r0,r8
.L_txt_2930:
	add	#-12,r1
	mov.l	.L_pool_299C,r6
	mov.l	@r1,r1
	mov	r14,r7
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#8,r5
	mov	r0,r8
.L_txt_2940:
	tst	r8,r8
	bf.s	.L_txt_294A
	mov	#25,r6
	bra	.L_txt_2988
	mov	#0,r0
.L_txt_294A:
	mov.l	.L_pool_29A0,r1
	mov.l	.L_pool_29A4,r0
	mov.l	@r1,r4
	jsr	@r0
	mov	#12,r5
	mov	r0,r9
	mov.l	r8,@r9
	mov.l	.L_pool_29A8,r1
	mov.l	@r14,r0
	tst	r0,r0
	bt.s	.L_txt_2972
	mov.l	r1,@(4,r9)
	cmp/eq	#1,r0
	bf.s	.L_txt_297C
	tst	r10,r10
	mov.l	.L_pool_29AC,r1
	bt	.L_txt_297A
	mov.l	.L_pool_29B0,r1
	bra	.L_txt_297C
	mov.l	r1,@(4,r9)
.L_txt_2972:
	tst	r10,r10
	mov.l	.L_pool_29B4,r1
	bt	.L_txt_297A
	mov.l	.L_pool_29B8,r1
.L_txt_297A:
	mov.l	r1,@(4,r9)
.L_txt_297C:
	mov.l	.L_pool_29BC,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#21,r4
	mov	r9,r0
.L_txt_2988:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_2998:
	.long	_L_brbegin_bss_0AC0
.L_pool_299C:
	.long	_L_dfops_txt_28C4
.L_pool_29A0:
	.long	_L_brbegin_bss_0AC4
.L_pool_29A4:
	.long	BrResAllocate
.L_pool_29A8:
	.long	_BrFilePrimsNull
.L_pool_29AC:
	.long	_L_pmmem_dat_1070
.L_pool_29B0:
	.long	_L_pmmem_dat_10B0
.L_pool_29B4:
	.long	_L_pmmem_dat_0FF0
.L_pool_29B8:
	.long	_L_pmmem_dat_1030
.L_pool_29BC:
	.long	DfPush
DfClose:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	.L_pool_2A10,r8
	mov.l	.L_pool_2A14,r9
.L_txt_29D2:
	jsr	@r8
	nop
	cmp/eq	#21,r0
	bt.s	.L_txt_29EA
	mov	#0,r5
	jsr	@r8
	nop
	mov	#0,r5
	jsr	@r9
	mov	r0,r4
	bra	.L_txt_29D2
	nop
.L_txt_29EA:
	mov.l	.L_pool_2A14,r0
	jsr	@r0
	mov	#21,r4
	mov.l	.L_pool_2A18,r1
	mov.l	@r1,r1
	mov.l	@(16,r1),r1
	jsr	@r1
	mov.l	@r10,r4
	mov.l	.L_pool_2A1C,r1
	jsr	@r1
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_2A10:
	.long	DfTopType
.L_pool_2A14:
	.long	DfPop
.L_pool_2A18:
	.long	_L_brbegin_bss_0AB4
.L_pool_2A1C:
	.long	BrResFree
BrWriteModeSet:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_2A30,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_2A30:
	.long	_L_brbegin_bss_0AC0

