! ==========================================================
! Modulo: fileload.s (Libreria: brfw)
! ==========================================================

	.global	BrActorLoad
	.global	BrActorLoadMany
	.global	BrActorSave
	.global	BrActorSaveMany
	.global	BrMaterialCount
	.global	BrMaterialEnum
	.global	BrMaterialLoad
	.global	BrMaterialLoadMany
	.global	BrMaterialSave
	.global	BrMaterialSaveMany
	.global	BrModelCount
	.global	BrModelEnum
	.global	BrModelLoad
	.global	BrModelLoadMany
	.global	BrModelSave
	.global	BrModelSaveMany
	.global	BrPixelmapLoad
	.global	BrPixelmapLoadMany
	.global	BrPixelmapSave
	.global	BrPixelmapSaveMany
	.global	BrQsort
	.global	BrResAllocate
	.global	BrResFree
	.global	DfChunksInterpret
	.global	DfClose
	.global	DfOpen
	.global	DfPop
	.global	DfTopType
	.global	_L_brbegin_bss_0AC4
	.global	_L_datafile_txt_000C
	.global	_L_datafile_txt_00E8
	.global	_L_datafile_txt_015C
	.global	_L_datafile_txt_02DC
	.global	_L_datafile_txt_04F8
	.global	_L_datafile_txt_074C
	.global	_L_datafile_txt_09A0
	.global	_L_datafile_txt_0BD0
	.global	_L_datafile_txt_0E74
	.global	_L_datafile_txt_0F64
	.global	_L_datafile_txt_1130
	.global	_L_datafile_txt_11D0
	.global	_L_datafile_txt_1304
	.global	_L_datafile_txt_14A8
	.global	_L_datafile_txt_1548
	.global	_L_datafile_txt_15D4
	.global	_L_datafile_txt_1660
	.global	_L_datafile_txt_1708
	.global	_L_datafile_txt_1758
	.global	_L_datafile_txt_17A8
	.global	_L_datafile_txt_17F8
	.global	_L_datafile_txt_1848
	.global	_L_datafile_txt_1B7C
	.global	_L_datafile_txt_1C78
	.global	_L_datafile_txt_1D28
	.global	_L_datafile_txt_1EA8
	.global	_L_datafile_txt_1FAC
	.global	_L_fileload_txt_008C
	.global	_L_fileload_txt_009C
	.global	_L_fileload_txt_034C
	.global	_L_fileload_txt_0584
	.global	_L_fileload_txt_0718
	.global	_L_pmmem_dat_0B18
	.global	_L_pmmem_dat_0C1C
	.global	_L_pmmem_dat_0C6C
	.global	_L_pmmem_dat_0CA4

	.section .text
	.align 1
BrModelLoadMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r9
	extu.w	r6,r12
	mov.l	.L_pool_0074,r0
	jsr	@r0
	mov	#0,r5
	mov	r0,r11
	tst	r11,r11
	bf.s	.L_txt_0028
	mov	#0,r8
	bra	.L_txt_0060
	mov	#0,r0
.L_txt_0028:
	cmp/ge	r12,r8
	bt	.L_txt_0058
	mov.l	.L_pool_0078,r13
.L_txt_002E:
	mov.l	.L_pool_007C,r5
	mov.l	.L_pool_0080,r2
	jsr	@r2
	mov	r11,r4
	mov	r0,r10
	mov.l	.L_pool_0084,r0
	jsr	@r0
	nop
	cmp/eq	#23,r0
	bf.s	.L_txt_0052
	tst	r10,r10
	mov	#0,r5
	jsr	@r13
	mov	#23,r4
	mov.l	r0,@r9
	add	#4,r9
	add	#1,r8
	tst	r10,r10
.L_txt_0052:
	bt.s	.L_txt_0058
	cmp/ge	r12,r8
	bf	.L_txt_002E
.L_txt_0058:
	mov.l	.L_pool_0088,r1
	jsr	@r1
	mov	r11,r4
	mov	r8,r0
.L_txt_0060:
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
.L_pool_0074:
	.long	DfOpen
.L_pool_0078:
	.long	DfPop
.L_pool_007C:
	.long	_L_pmmem_dat_0B18
.L_pool_0080:
	.long	DfChunksInterpret
.L_pool_0084:
	.long	DfTopType
.L_pool_0088:
	.long	DfClose
_L_fileload_txt_008C:
	mov.l	r14,@-r15
	mov.l	@r5,r2
	mov	r15,r14
	mov.l	@r4,r1
	mov.l	@r15+,r14
	mov	r2,r0
	rts
	sub	r1,r0
_L_fileload_txt_009C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov.l	@(8,r10),r1
	tst	r1,r1
	bt.s	.L_txt_0148
	mov	r5,r13
	mov	r10,r8
	add	#14,r8
	mov.l	.L_pool_01F8,r1
	mov.l	.L_pool_01FC,r0
	mov.w	@r8,r5
	mov	#9,r6
	mov.l	@r1,r4
	extu.w	r5,r5
	jsr	@r0
	shll2	r5
	mov.w	@r8,r1
	mov	#0,r7
	extu.w	r1,r1
	cmp/ge	r1,r7
	bt.s	.L_txt_00F2
	mov	r0,r12
	mov	r8,r5
	mov	#0,r2
.L_txt_00DC:
	mov.l	@(8,r10),r1
	add	#1,r7
	add	r2,r1
	mov.l	@(16,r1),r1
	add	#36,r2
	mov.l	r1,@r0
	mov.w	@r5,r1
	extu.w	r1,r1
	cmp/ge	r1,r7
	bf.s	.L_txt_00DC
	add	#4,r0
.L_txt_00F2:
	mov.l	.L_pool_0200,r7
	mov	r10,r8
	add	#14,r8
	mov.l	.L_pool_0204,r1
	mov	#4,r6
	mov.w	@r8,r5
	mov	r12,r4
	jsr	@r1
	extu.w	r5,r5
	mov	#1,r9
	mov.w	@r8,r1
	extu.w	r1,r1
	cmp/ge	r1,r9
	bt.s	.L_txt_0138
	mov	r9,r7
	mov	r8,r5
	mov	r12,r3
	add	#4,r3
	mov	r12,r6
	add	#4,r6
.L_txt_011A:
	mov	r3,r1
	mov.l	@r3,r2
	add	#-4,r1
	mov.l	@r1,r1
	cmp/eq	r1,r2
	bt	.L_txt_012C
	mov.l	r2,@r6
	add	#4,r6
	add	#1,r9
.L_txt_012C:
	mov.w	@r5,r1
	add	#1,r7
	extu.w	r1,r1
	cmp/ge	r1,r7
	bf.s	.L_txt_011A
	add	#4,r3
.L_txt_0138:
	mov	r9,r1
	shll2	r1
	add	r12,r1
	add	#-4,r1
	mov.l	@r1,r1
	tst	r1,r1
	bf	.L_txt_0148
	add	#-1,r9
.L_txt_0148:
	mov	#0,r8
	mov	r10,r1
	add	#12,r1
	mov.w	@r1,r1
	mov	#0,r7
	extu.w	r1,r1
	cmp/ge	r1,r8
	bt.s	.L_txt_0174
	mov.l	@(4,r10),r2
	mov	r1,r3
.L_txt_015C:
	mov.l	@(12,r2),r1
	tst	r1,r1
	bf	.L_txt_016A
	mov.l	@(16,r2),r1
	tst	r1,r1
	bt.s	.L_txt_016E
	add	#1,r7
.L_txt_016A:
	bra	.L_txt_0174
	mov	#1,r8
.L_txt_016E:
	cmp/ge	r3,r7
	bf.s	.L_txt_015C
	add	#32,r2
.L_txt_0174:
	mov.l	.L_pool_0208,r0
	mov	r10,r5
	jsr	@r0
	mov	r13,r4
	mov	r10,r11
	add	#12,r11
	mov.w	@r11,r1
	extu.w	r1,r6
	tst	r6,r6
	bt	.L_txt_01A0
	mov.l	@(4,r10),r5
	mov.l	.L_pool_020C,r0
	jsr	@r0
	mov	r13,r4
	tst	r8,r8
	bt	.L_txt_01A0
	mov.w	@r11,r6
	mov.l	.L_pool_0210,r0
	mov	r13,r4
	mov.l	@(4,r10),r5
	jsr	@r0
	extu.w	r6,r6
.L_txt_01A0:
	mov	r10,r8
	add	#14,r8
	mov.w	@r8,r1
	extu.w	r1,r6
	tst	r6,r6
	bt	.L_txt_01D4
	mov.l	@(8,r10),r5
	mov.l	.L_pool_0214,r0
	jsr	@r0
	mov	r13,r4
	tst	r9,r9
	bt.s	.L_txt_01D4
	mov	r9,r6
	mov.l	.L_pool_0218,r0
	mov	r12,r5
	jsr	@r0
	mov	r13,r4
	mov.l	.L_pool_021C,r0
	mov	r12,r7
	mov.w	@r8,r6
	mov	r13,r4
	mov.l	@(8,r10),r5
	extu.w	r6,r6
	jsr	@r0
	mov.l	r9,@-r15
	add	#4,r15
.L_txt_01D4:
	mov.l	.L_pool_0220,r0
	jsr	@r0
	mov	r13,r4
	mov.l	.L_pool_0224,r1
	jsr	@r1
	mov	r12,r4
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
.L_pool_01F8:
	.long	_L_brbegin_bss_0AC4
.L_pool_01FC:
	.long	BrResAllocate
.L_pool_0200:
	.long	_L_fileload_txt_008C
.L_pool_0204:
	.long	BrQsort
.L_pool_0208:
	.long	_L_datafile_txt_0BD0
.L_pool_020C:
	.long	_L_datafile_txt_015C
.L_pool_0210:
	.long	_L_datafile_txt_02DC
.L_pool_0214:
	.long	_L_datafile_txt_074C
.L_pool_0218:
	.long	_L_datafile_txt_04F8
.L_pool_021C:
	.long	_L_datafile_txt_09A0
.L_pool_0220:
	.long	_L_datafile_txt_000C
.L_pool_0224:
	.long	BrResFree
BrModelSaveMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r13
	extu.w	r6,r11
	mov	#0,r8
	mov.l	.L_pool_02A4,r0
	jsr	@r0
	mov	#1,r5
	mov	r0,r10
	tst	r10,r10
	.short	0x8D20	! raw: bt.s	0000028e	(slot mov	#0,r0)
	mov	#0,r0
	mov.l	.L_pool_02A8,r5
	mov.l	.L_pool_02AC,r0
	jsr	@r0
	mov	r10,r4
	tst	r13,r13
	bt.s	.L_txt_0274
	cmp/ge	r11,r8
	bt.s	.L_txt_0270
	mov	#0,r9
	mov.l	.L_pool_02B0,r12
	mov	r13,r8
.L_txt_0264:
	mov.l	@r8+,r4
	jsr	@r12
	mov	r10,r5
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_0264
.L_txt_0270:
	bra	.L_txt_0286
	mov	r11,r8
.L_txt_0274:
	mov.l	.L_pool_02B0,r5
	mov.l	.L_pool_02B4,r0
	mov	r10,r6
	jsr	@r0
	mov	#0,r4
	mov.l	.L_pool_02B8,r0
	jsr	@r0
	mov	#0,r4
	mov	r0,r8
.L_txt_0286:
	mov.l	.L_pool_02BC,r1
	jsr	@r1
	mov	r10,r4
.L_pool_028C:
	.long	0x60836FE3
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
.L_pool_02A4:
	.long	DfOpen
.L_pool_02A8:
	.long	0x0000FACE
.L_pool_02AC:
	.long	_L_datafile_txt_00E8
.L_pool_02B0:
	.long	_L_fileload_txt_009C
.L_pool_02B4:
	.long	BrModelEnum
.L_pool_02B8:
	.long	BrModelCount
.L_pool_02BC:
	.long	DfClose
BrActorLoadMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r9
	extu.w	r6,r12
	mov.l	.L_pool_0334,r0
	jsr	@r0
	mov	#0,r5
	mov	r0,r11
	tst	r11,r11
.L_pool_02E0:
	.long	0x8F02E800
.L_pool_02E4:
	.long	0xA01CE000
.L_txt_02E8:
	cmp/ge	r12,r8
	bt	.L_txt_0318
	mov.l	.L_pool_0338,r13
.L_txt_02EE:
	mov.l	.L_pool_033C,r5
	mov.l	.L_pool_0340,r2
	jsr	@r2
	mov	r11,r4
	mov	r0,r10
	mov.l	.L_pool_0344,r0
	jsr	@r0
	nop
	cmp/eq	#4,r0
	bf.s	.L_txt_0312
	tst	r10,r10
	mov	#0,r5
	jsr	@r13
	mov	#4,r4
	mov.l	r0,@r9
	add	#4,r9
	add	#1,r8
	tst	r10,r10
.L_txt_0312:
	bt.s	.L_txt_0318
	cmp/ge	r12,r8
	bf	.L_txt_02EE
.L_txt_0318:
	mov.l	.L_pool_0348,r1
	jsr	@r1
	mov	r11,r4
	mov	r8,r0
.L_txt_0320:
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
.L_pool_0334:
	.long	DfOpen
.L_pool_0338:
	.long	DfPop
.L_pool_033C:
	.long	_L_pmmem_dat_0C1C
.L_pool_0340:
	.long	DfChunksInterpret
.L_pool_0344:
	.long	DfTopType
.L_pool_0348:
	.long	DfClose
_L_fileload_txt_034C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	mov.l	.L_pool_0444,r0
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov	r8,r5
	add	#40,r5
	mov.w	@r5,r1
	extu.w	r1,r0
	cmp/eq	#6,r0
	bt	.L_txt_037E
	mov.l	.L_pool_0448,r0
	jsr	@r0
	mov	r9,r4
	mov.l	.L_pool_044C,r0
	jsr	@r0
	mov	r9,r4
.L_txt_037E:
	mov.l	@(28,r8),r5
	tst	r5,r5
	bt	.L_txt_038A
	mov.l	.L_pool_0450,r0
	jsr	@r0
	mov	r9,r4
.L_txt_038A:
	mov.l	@(24,r8),r5
	tst	r5,r5
	bt.s	.L_txt_039A
	mov	r8,r1
	mov.l	.L_pool_0454,r0
	jsr	@r0
	mov	r9,r4
	mov	r8,r1
.L_txt_039A:
	add	#92,r1
	mov.l	@r1,r1
	tst	r1,r1
	bt.s	.L_txt_0414
	mov	r8,r1
	add	#18,r1
	mov.b	@r1,r1
	mov	#5,r2
	extu.b	r1,r1
	add	#-2,r1
	cmp/hi	r2,r1
	bt.s	.L_txt_0414
	add	r1,r1
	mova	.L_pool_03C0,r0
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_03C0:
	mov.b	@(r0,r0),r0
	mov.l	@(r0,r1),r0
	mov.b	r5,@(r0,r0)
	.short	0x0030	! raw: .word 0x0030
	mov.b	r5,@(r0,r0)
	stc	spc,r0
	mov	r8,r1
	add	#92,r1
	mov.l	@r1,r5
	mov.l	.L_pool_0458,r0
	jsr	@r0
	mov	r9,r4
.L_pool_03D8:
	.long	0xD020A019
	nop
	mov	r8,r1
	add	#92,r1
	mov.l	@r1,r5
	mov.l	.L_pool_0460,r0
	jsr	@r0
	mov	r9,r4
	mov.l	.L_pool_0464,r0
	.short	0xA010	! raw: bra	00000410	(slot nop	)
	nop
	mov	r8,r1
	add	#92,r1
	mov.l	@r1,r5
	mov.l	.L_pool_0468,r0
	jsr	@r0
	mov	r9,r4
	mov.l	.L_pool_046C,r0
	.short	0xA007	! raw: bra	00000410	(slot nop	)
	nop
	mov	r8,r1
	add	#92,r1
	mov.l	@r1,r5
	mov.l	.L_pool_0470,r0
	jsr	@r0
	mov	r9,r4
	mov.l	.L_pool_0474,r0
.L_pool_0410:
	.long	0x400B6493
.L_txt_0414:
	mov.l	@(8,r8),r8
	tst	r8,r8
	bt.s	.L_txt_0430
	mov	r9,r5
	mov.l	.L_pool_0478,r11
	mov.l	.L_pool_047C,r10
.L_txt_0420:
	jsr	@r11
	mov	r8,r4
	jsr	@r10
	mov	r9,r4
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_0420
	mov	r9,r5
.L_txt_0430:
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
.L_pool_0444:
	.long	_L_datafile_txt_14A8
.L_pool_0448:
	.long	_L_datafile_txt_1B7C
.L_pool_044C:
	.long	_L_datafile_txt_1660
.L_pool_0450:
	.long	_L_datafile_txt_15D4
.L_pool_0454:
	.long	_L_datafile_txt_1548
.L_pool_0458:
	.long	_L_datafile_txt_1EA8
.L_pool_045C:
	.long	_L_datafile_txt_1708
.L_pool_0460:
	.long	_L_datafile_txt_1FAC
.L_pool_0464:
	.long	_L_datafile_txt_1758
.L_pool_0468:
	.long	_L_datafile_txt_1C78
.L_pool_046C:
	.long	_L_datafile_txt_17A8
.L_pool_0470:
	.long	_L_datafile_txt_1D28
.L_pool_0474:
	.long	_L_datafile_txt_17F8
.L_pool_0478:
	.long	_L_fileload_txt_034C
.L_pool_047C:
	.long	_L_datafile_txt_1848
BrActorSaveMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r8
	extu.w	r6,r11
	mov.l	.L_pool_04E4,r0
	jsr	@r0
	mov	#1,r5
	mov	r0,r10
	tst	r10,r10
	bf.s	.L_txt_04A8
	mov	#1,r5
	bra	.L_txt_04D0
	mov	#0,r0
.L_txt_04A8:
	mov.l	.L_pool_04E8,r0
	jsr	@r0
	mov	r10,r4
	mov	#0,r9
	cmp/ge	r11,r9
	bt	.L_txt_04C8
	mov.l	.L_pool_04EC,r13
	mov.l	.L_pool_04F0,r12
.L_txt_04B8:
	mov.l	@r8+,r4
	jsr	@r13
	mov	r10,r5
	jsr	@r12
	mov	r10,r4
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_04B8
.L_txt_04C8:
	mov.l	.L_pool_04F4,r1
	jsr	@r1
	mov	r10,r4
	mov	r11,r0
.L_txt_04D0:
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
.L_pool_04E4:
	.long	DfOpen
.L_pool_04E8:
	.long	_L_datafile_txt_00E8
.L_pool_04EC:
	.long	_L_fileload_txt_034C
.L_pool_04F0:
	.long	_L_datafile_txt_000C
.L_pool_04F4:
	.long	DfClose
BrMaterialLoadMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r9
	extu.w	r6,r12
	mov.l	.L_pool_056C,r0
	jsr	@r0
	mov	#0,r5
	mov	r0,r11
	tst	r11,r11
	bf.s	.L_txt_0520
	mov	#0,r8
.L_pool_051C:
	.long	0xA01CE000
.L_txt_0520:
	cmp/ge	r12,r8
	bt	.L_txt_0550
	mov.l	.L_pool_0570,r13
.L_txt_0526:
	mov.l	.L_pool_0574,r5
	mov.l	.L_pool_0578,r2
	jsr	@r2
	mov	r11,r4
	mov	r0,r10
.L_pool_0530:
	.long	0xD012400B
	nop
	cmp/eq	#3,r0
	bf.s	.L_txt_054A
	tst	r10,r10
	mov	#0,r5
	jsr	@r13
	mov	#3,r4
	mov.l	r0,@r9
	add	#4,r9
	add	#1,r8
	tst	r10,r10
.L_txt_054A:
	bt.s	.L_txt_0550
	cmp/ge	r12,r8
	bf	.L_txt_0526
.L_txt_0550:
	mov.l	.L_pool_0580,r1
	jsr	@r1
	mov	r11,r4
	mov	r8,r0
.L_txt_0558:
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
.L_pool_056C:
	.long	DfOpen
.L_pool_0570:
	.long	DfPop
.L_pool_0574:
	.long	_L_pmmem_dat_0C6C
.L_pool_0578:
	.long	DfChunksInterpret
.L_pool_057C:
	.long	DfTopType
.L_pool_0580:
	.long	DfClose
_L_fileload_txt_0584:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	mov.l	.L_pool_05F4,r0
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov.l	@(52,r8),r6
	tst	r6,r6
	bt.s	.L_txt_05A8
	mov	#28,r5
	mov.l	.L_pool_05F8,r0
	jsr	@r0
	mov	r9,r4
.L_txt_05A8:
	mov	r8,r1
	add	#72,r1
	mov.l	@r1,r6
	tst	r6,r6
	bt.s	.L_txt_05BA
	mov	#31,r5
.L_pool_05B4:
	.long	0xD010400B
	mov	r9,r4
.L_txt_05BA:
	mov	r8,r1
	add	#76,r1
	mov.l	@r1,r6
	tst	r6,r6
	bt.s	.L_txt_05CC
	mov	#30,r5
	mov.l	.L_pool_05F8,r0
	jsr	@r0
	mov	r9,r4
.L_txt_05CC:
	mov	r8,r1
	add	#68,r1
	mov.l	@r1,r6
	tst	r6,r6
	.short	0x8D03	! raw: bt.s	000005de	(slot mov	#32,r5)
	mov	#32,r5
	mov.l	.L_pool_05F8,r0
	jsr	@r0
.L_pool_05DC:
	.long	0x6493D007
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_05F4:
	.long	_L_datafile_txt_0E74
.L_pool_05F8:
	.long	_L_datafile_txt_0F64
.L_pool_05FC:
	.long	_L_datafile_txt_000C
BrMaterialSaveMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r8
	extu.w	r6,r11
	mov.l	.L_pool_0674,r0
	jsr	@r0
	mov	#1,r5
	mov	r0,r10
	tst	r10,r10
	bf.s	.L_txt_0626
	mov	#5,r5
	bra	.L_txt_0662
	mov	#0,r0
.L_txt_0626:
	mov.l	.L_pool_0678,r0
	jsr	@r0
	mov	r10,r4
	tst	r8,r8
	bt.s	.L_txt_0648
	mov	#0,r9
	cmp/ge	r11,r9
	bt	.L_txt_0644
	mov.l	.L_pool_067C,r12
.L_txt_0638:
	mov.l	@r8+,r4
	jsr	@r12
	mov	r10,r5
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_0638
.L_txt_0644:
	bra	.L_txt_065A
	mov	r11,r8
.L_txt_0648:
	mov.l	.L_pool_067C,r5
	mov.l	.L_pool_0680,r0
	mov	r10,r6
	jsr	@r0
	mov	#0,r4
	mov.l	.L_pool_0684,r0
	jsr	@r0
	mov	#0,r4
	mov	r0,r8
.L_txt_065A:
	mov.l	.L_pool_0688,r1
	jsr	@r1
	mov	r10,r4
	mov	r8,r0
.L_txt_0662:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0674:
	.long	DfOpen
.L_pool_0678:
	.long	_L_datafile_txt_00E8
.L_pool_067C:
	.long	_L_fileload_txt_0584
.L_pool_0680:
	.long	BrMaterialEnum
.L_pool_0684:
	.long	BrMaterialCount
.L_pool_0688:
	.long	DfClose
BrPixelmapLoadMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r9
	extu.w	r6,r12
	mov.l	.L_pool_0700,r0
	jsr	@r0
	mov	#0,r5
	mov	r0,r11
	tst	r11,r11
.L_pool_06AC:
	.long	0x8F02E800
	bra	.L_txt_06EC
	mov	#0,r0
.L_txt_06B4:
	cmp/ge	r12,r8
	bt	.L_txt_06E4
	mov.l	.L_pool_0704,r13
.L_txt_06BA:
	mov.l	.L_pool_0708,r5
	mov.l	.L_pool_070C,r2
	jsr	@r2
.L_pool_06C0:
	.long	0x64B36A03
	mov.l	.L_pool_0710,r0
	jsr	@r0
	nop
	cmp/eq	#2,r0
	bf.s	.L_txt_06DE
	tst	r10,r10
	mov	#0,r5
	jsr	@r13
	mov	#2,r4
	mov.l	r0,@r9
	add	#4,r9
	add	#1,r8
	tst	r10,r10
.L_txt_06DE:
	bt.s	.L_txt_06E4
	cmp/ge	r12,r8
	bf	.L_txt_06BA
.L_txt_06E4:
	mov.l	.L_pool_0714,r1
	jsr	@r1
	mov	r11,r4
	mov	r8,r0
.L_txt_06EC:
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
.L_pool_0700:
	.long	DfOpen
.L_pool_0704:
	.long	DfPop
.L_pool_0708:
	.long	_L_pmmem_dat_0CA4
.L_pool_070C:
	.long	DfChunksInterpret
.L_pool_0710:
	.long	DfTopType
.L_pool_0714:
	.long	DfClose
_L_fileload_txt_0718:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r8
	mov.l	.L_pool_0758,r0
	mov	r9,r5
	jsr	@r0
	mov	r8,r4
	mov.l	@(12,r9),r4
	tst	r4,r4
	bt	.L_txt_0740
	mov.l	.L_pool_075C,r0
	jsr	@r0
	mov	r8,r5
	mov.l	.L_pool_0760,r0
	jsr	@r0
	mov	r8,r4
.L_txt_0740:
	mov.l	.L_pool_0764,r0
	mov	r9,r5
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0758:
	.long	_L_datafile_txt_1130
.L_pool_075C:
	.long	_L_fileload_txt_0718
.L_pool_0760:
	.long	_L_datafile_txt_1304
.L_pool_0764:
	.long	_L_datafile_txt_11D0
BrPixelmapSaveMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r8
	extu.w	r6,r11
	mov.l	.L_pool_07CC,r0
	jsr	@r0
	mov	#1,r5
	mov	r0,r10
	tst	r10,r10
	bf.s	.L_txt_0790
	mov	#2,r5
	bra	.L_txt_07B8
	mov	#0,r0
.L_txt_0790:
	mov.l	.L_pool_07D0,r0
	jsr	@r0
	mov	r10,r4
	mov	#0,r9
	cmp/ge	r11,r9
	bt	.L_txt_07B0
	mov.l	.L_pool_07D4,r13
	mov.l	.L_pool_07D8,r12
.L_txt_07A0:
	mov.l	@r8+,r4
	jsr	@r13
	mov	r10,r5
	jsr	@r12
	mov	r10,r4
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_07A0
.L_txt_07B0:
	mov.l	.L_pool_07DC,r1
	jsr	@r1
	mov	r10,r4
	mov	r11,r0
.L_txt_07B8:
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
.L_pool_07CC:
	.long	DfOpen
.L_pool_07D0:
	.long	_L_datafile_txt_00E8
.L_pool_07D4:
	.long	_L_fileload_txt_0718
.L_pool_07D8:
	.long	_L_datafile_txt_000C
.L_pool_07DC:
	.long	DfClose
BrModelLoad:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_0804,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	cmp/eq	#1,r0
	bf.s	.L_txt_07F8
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_07F8:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0804:
	.long	BrModelLoadMany
BrModelSave:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	r5,@r14
	mov.l	.L_pool_0824,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	add	#4,r14
.L_pool_081C:
	.long	0x6FE34F26
	rts
	mov.l	@r15+,r14
.L_pool_0824:
	.long	BrModelSaveMany
BrMaterialLoad:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_084C,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	cmp/eq	#1,r0
	bf.s	.L_txt_0840
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_0840:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_084C:
	.long	BrMaterialLoadMany
BrMaterialSave:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
.L_pool_0858:
	.long	0x2E52D004
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_086C:
	.long	BrMaterialSaveMany
BrPixelmapLoad:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_0894,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	cmp/eq	#1,r0
	bf.s	.L_txt_0888
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_0888:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0894:
	.long	BrPixelmapLoadMany
BrPixelmapSave:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
.L_pool_089C:
	.long	0x7FFC6EF3
	mov.l	r5,@r14
	mov.l	.L_pool_08B4,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_08B4:
	.long	BrPixelmapSaveMany
BrActorLoad:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	.L_pool_08DC,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	cmp/eq	#1,r0
	bf.s	.L_txt_08D0
	mov	#0,r0
	mov.l	@r14,r0
.L_txt_08D0:
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_08DC:
	.long	BrActorLoadMany
BrActorSave:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov.l	r5,@r14
	mov.l	.L_pool_08FC,r0
	mov	#1,r6
	jsr	@r0
	mov	r14,r5
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_08FC:
	.long	BrActorSaveMany

