! ==========================================================
! Modulo: datafile.s (Libreria: brfw)
! ==========================================================

	.global	BrActorAdd
	.global	BrActorAllocate
	.global	BrFailure
	.global	BrFileRead
	.global	BrMapFind
	.global	BrMaterialAllocate
	.global	BrMaterialFind
	.global	BrModelAllocate
	.global	BrModelFind
	.global	BrNullFilesystem
	.global	BrPixelmapFileSize
	.global	BrPixelmapPixelSize
	.global	BrResAllocate
	.global	BrResFree
	.global	BrScratchAllocate
	.global	BrScratchFree
	.global	BrTableFind
	.global	DatafileStack
	.global	DfPop
	.global	DfPush
	.global	DfStructReadArray
	.global	DfStructWriteArray
	.global	DfTop
	.global	FopRead_BOUNDS
	.global	_BrDefaultFilesystem
	.global	_L_brbegin_bss_0AC4
	.global	_L_brbegin_txt_01D4
	.global	_L_brbegin_txt_0204
	.global	_L_brbegin_txt_0228
	.global	_L_datafile_dat_0070
	.global	_L_datafile_dat_00F0
	.global	_L_datafile_dat_02F4
	.global	_L_datafile_dat_04F6
	.global	_L_datafile_dat_06F8
	.global	_L_datafile_rod_0000
	.global	_L_datafile_txt_0000
	.global	_L_datafile_txt_000C
	.global	_L_datafile_txt_0028
	.global	_L_datafile_txt_0038
	.global	_L_datafile_txt_004C
	.global	_L_datafile_txt_005C
	.global	_L_datafile_txt_0070
	.global	_L_datafile_txt_0084
	.global	_L_datafile_txt_0094
	.global	_L_datafile_txt_00A8
	.global	_L_datafile_txt_00BC
	.global	_L_datafile_txt_00CC
	.global	_L_datafile_txt_00D4
	.global	_L_datafile_txt_00DC
	.global	_L_datafile_txt_00E8
	.global	_L_datafile_txt_0138
	.global	_L_datafile_txt_0140
	.global	_L_datafile_txt_0148
	.global	_L_datafile_txt_0150
	.global	_L_datafile_txt_015C
	.global	_L_datafile_txt_01D0
	.global	_L_datafile_txt_0230
	.global	_L_datafile_txt_02B4
	.global	_L_datafile_txt_02C0
	.global	_L_datafile_txt_02CC
	.global	_L_datafile_txt_02DC
	.global	_L_datafile_txt_0350
	.global	_L_datafile_txt_036C
	.global	_L_datafile_txt_03CC
	.global	_L_datafile_txt_03E0
	.global	_L_datafile_txt_0464
	.global	_L_datafile_txt_04F8
	.global	_L_datafile_txt_057C
	.global	_L_datafile_txt_059C
	.global	_L_datafile_txt_0664
	.global	_L_datafile_txt_066C
	.global	_L_datafile_txt_0674
	.global	_L_datafile_txt_0680
	.global	_L_datafile_txt_068C
	.global	_L_datafile_txt_0698
	.global	_L_datafile_txt_06A4
	.global	_L_datafile_txt_06B0
	.global	_L_datafile_txt_06B8
	.global	_L_datafile_txt_074C
	.global	_L_datafile_txt_07C0
	.global	_L_datafile_txt_07D0
	.global	_L_datafile_txt_0894
	.global	_L_datafile_txt_08A0
	.global	_L_datafile_txt_08AC
	.global	_L_datafile_txt_09A0
	.global	_L_datafile_txt_0A64
	.global	_L_datafile_txt_0A88
	.global	_L_datafile_txt_0B5C
	.global	_L_datafile_txt_0B68
	.global	_L_datafile_txt_0B74
	.global	_L_datafile_txt_0BD0
	.global	_L_datafile_txt_0C40
	.global	_L_datafile_txt_0C50
	.global	_L_datafile_txt_0CA0
	.global	_L_datafile_txt_0D28
	.global	_L_datafile_txt_0D34
	.global	_L_datafile_txt_0D40
	.global	_L_datafile_txt_0D4C
	.global	_L_datafile_txt_0D58
	.global	_L_datafile_txt_0DA4
	.global	_L_datafile_txt_0DB0
	.global	_L_datafile_txt_0DBC
	.global	_L_datafile_txt_0DD0
	.global	_L_datafile_txt_0DE4
	.global	_L_datafile_txt_0DF8
	.global	_L_datafile_txt_0E00
	.global	_L_datafile_txt_0E04
	.global	_L_datafile_txt_0E08
	.global	_L_datafile_txt_0E0C
	.global	_L_datafile_txt_0E14
	.global	_L_datafile_txt_0E1C
	.global	_L_datafile_txt_0E28
	.global	_L_datafile_txt_0E74
	.global	_L_datafile_txt_0EC0
	.global	_L_datafile_txt_0F64
	.global	_L_datafile_txt_0FA8
	.global	_L_datafile_txt_0FB8
	.global	_L_datafile_txt_0FC8
	.global	_L_datafile_txt_0FDC
	.global	_L_datafile_txt_0FF4
	.global	_L_datafile_txt_1008
	.global	_L_datafile_txt_1018
	.global	_L_datafile_txt_1028
	.global	_L_datafile_txt_1038
	.global	_L_datafile_txt_1048
	.global	_L_datafile_txt_105C
	.global	_L_datafile_txt_1070
	.global	_L_datafile_txt_1080
	.global	_L_datafile_txt_1090
	.global	_L_datafile_txt_10A0
	.global	_L_datafile_txt_10B0
	.global	_L_datafile_txt_10C0
	.global	_L_datafile_txt_10D0
	.global	_L_datafile_txt_10E0
	.global	_L_datafile_txt_10F0
	.global	_L_datafile_txt_10FC
	.global	_L_datafile_txt_1108
	.global	_L_datafile_txt_1110
	.global	_L_datafile_txt_1118
	.global	_L_datafile_txt_1124
	.global	_L_datafile_txt_1130
	.global	_L_datafile_txt_117C
	.global	_L_datafile_txt_11D0
	.global	_L_datafile_txt_12A8
	.global	_L_datafile_txt_1304
	.global	_L_datafile_txt_1320
	.global	_L_datafile_txt_1350
	.global	_L_datafile_txt_1364
	.global	_L_datafile_txt_137C
	.global	_L_datafile_txt_138C
	.global	_L_datafile_txt_13A0
	.global	_L_datafile_txt_13B0
	.global	_L_datafile_txt_13C0
	.global	_L_datafile_txt_13D0
	.global	_L_datafile_txt_13E0
	.global	_L_datafile_txt_13FC
	.global	_L_datafile_txt_1418
	.global	_L_datafile_txt_1434
	.global	_L_datafile_txt_1444
	.global	_L_datafile_txt_1454
	.global	_L_datafile_txt_1468
	.global	_L_datafile_txt_1478
	.global	_L_datafile_txt_148C
	.global	_L_datafile_txt_149C
	.global	_L_datafile_txt_14A8
	.global	_L_datafile_txt_14F4
	.global	_L_datafile_txt_1548
	.global	_L_datafile_txt_1588
	.global	_L_datafile_txt_15D4
	.global	_L_datafile_txt_1614
	.global	_L_datafile_txt_1660
	.global	_L_datafile_txt_167C
	.global	_L_datafile_txt_1708
	.global	_L_datafile_txt_1724
	.global	_L_datafile_txt_1758
	.global	_L_datafile_txt_1774
	.global	_L_datafile_txt_17A8
	.global	_L_datafile_txt_17C4
	.global	_L_datafile_txt_17F8
	.global	_L_datafile_txt_1814
	.global	_L_datafile_txt_1848
	.global	_L_datafile_txt_1864
	.global	_L_datafile_txt_18A0
	.global	_L_datafile_txt_18AC
	.global	_L_datafile_txt_18B8
	.global	_L_datafile_txt_18C4
	.global	_L_datafile_txt_18D0
	.global	_L_datafile_txt_18E8
	.global	_L_datafile_txt_18F4
	.global	_L_datafile_txt_1900
	.global	_L_datafile_txt_190C
	.global	_L_datafile_txt_1918
	.global	_L_datafile_txt_1924
	.global	_L_datafile_txt_1938
	.global	_L_datafile_txt_1948
	.global	_L_datafile_txt_1958
	.global	_L_datafile_txt_1968
	.global	_L_datafile_txt_1978
	.global	_L_datafile_txt_1988
	.global	_L_datafile_txt_1998
	.global	_L_datafile_txt_19A8
	.global	_L_datafile_txt_19B8
	.global	_L_datafile_txt_19C8
	.global	_L_datafile_txt_19D8
	.global	_L_datafile_txt_19E8
	.global	_L_datafile_txt_19F8
	.global	_L_datafile_txt_1A08
	.global	_L_datafile_txt_1A18
	.global	_L_datafile_txt_1A28
	.global	_L_datafile_txt_1A38
	.global	_L_datafile_txt_1A48
	.global	_L_datafile_txt_1A58
	.global	_L_datafile_txt_1A68
	.global	_L_datafile_txt_1A78
	.global	_L_datafile_txt_1A88
	.global	_L_datafile_txt_1A98
	.global	_L_datafile_txt_1AA8
	.global	_L_datafile_txt_1AB8
	.global	_L_datafile_txt_1AC4
	.global	_L_datafile_txt_1AD0
	.global	_L_datafile_txt_1ADC
	.global	_L_datafile_txt_1AE8
	.global	_L_datafile_txt_1AF8
	.global	_L_datafile_txt_1B0C
	.global	_L_datafile_txt_1B18
	.global	_L_datafile_txt_1B28
	.global	_L_datafile_txt_1B38
	.global	_L_datafile_txt_1B50
	.global	_L_datafile_txt_1B60
	.global	_L_datafile_txt_1B7C
	.global	_L_datafile_txt_1BE4
	.global	_L_datafile_txt_1C64
	.global	_L_datafile_txt_1C68
	.global	_L_datafile_txt_1C6C
	.global	_L_datafile_txt_1C78
	.global	_L_datafile_txt_1D18
	.global	_L_datafile_txt_1D1C
	.global	_L_datafile_txt_1D28
	.global	_L_datafile_txt_1D74
	.global	_L_datafile_txt_1DC8
	.global	_L_datafile_txt_1DE4
	.global	_L_datafile_txt_1E04
	.global	_L_datafile_txt_1E24
	.global	_L_datafile_txt_1E34
	.global	_L_datafile_txt_1E44
	.global	_L_datafile_txt_1E54
	.global	_L_datafile_txt_1E60
	.global	_L_datafile_txt_1E6C
	.global	_L_datafile_txt_1E7C
	.global	_L_datafile_txt_1E8C
	.global	_L_datafile_txt_1E9C
	.global	_L_datafile_txt_1EA8
	.global	_L_datafile_txt_1EF4
	.global	_L_datafile_txt_1F48
	.global	_L_datafile_txt_1F60
	.global	_L_datafile_txt_1F74
	.global	_L_datafile_txt_1F7C
	.global	_L_datafile_txt_1F84
	.global	_L_datafile_txt_1F90
	.global	_L_datafile_txt_1FA0
	.global	_L_datafile_txt_1FAC
	.global	_L_datafile_txt_1FF8
	.global	_L_pmmem_dat_00A4
	.global	_L_pmmem_dat_00E4
	.global	_L_pmmem_dat_0114
	.global	_L_pmmem_dat_0174
	.global	_L_pmmem_dat_01F4
	.global	_L_pmmem_dat_0254
	.global	_L_pmmem_dat_02B4
	.global	_L_pmmem_dat_02E4
	.global	_L_pmmem_dat_0304
	.global	_L_pmmem_dat_0344
	.global	_L_pmmem_dat_0424
	.global	_L_pmmem_dat_0434
	.global	_L_pmmem_dat_0574
	.global	_L_pmmem_dat_0644
	.global	_L_pmmem_dat_088C
	.global	_L_pmmem_dat_08E4
	.global	_L_pmmem_dat_0904
	.global	_L_pmmem_dat_09CC
	.global	_L_pmmem_dat_0A54
	.global	__ashlsi3
	.global	__movstr
	.global	__sdivsi3
	.global	longway

	.section .text
	.align 1
_L_datafile_txt_0000:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#1,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_000C:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#0,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0028:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	mov.l	@(8,r5),r4
	.short	0x4545	! raw: .word 0x4545
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0038:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	ldc	r1,spc
	.short	0x494D	! raw: shld	r4,r9
	.short	0x4154	! raw: .word 0x4154
	mac.w	@r4+,@r9+
	shll	r14
_L_datafile_txt_004C:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r13+
	.short	0x4445	! raw: .word 0x4445
	shll	r12
_L_datafile_txt_005C:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	.short	0x4D41	! raw: .word 0x4d41
	mov.l	@(20,r4),r4
	mov.l	@(36,r4),r2
	.short	0x414C	! raw: shad	r4,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0070:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	.short	0x4341	! raw: .word 0x4341
	.short	0x4D45	! raw: .word 0x4d45
	mov.l	@(4,r4),r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_0084:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	.short	0x4C49	! raw: .word 0x4c49
	.short	0x4748	! raw: .word 0x4748
	mov.l	@(0,r0),r4
_L_datafile_txt_0094:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	mov.l	@(36,r4),r0
	mov.l	@(20,r4),r8
	.short	0x4C4D	! raw: shld	r4,r12
	.short	0x4150	! raw: .word 0x4150
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_00A8:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(12,r5),r2
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_00BC:
	.short	0x4649	! raw: .word 0x4649
	.short	0x4C45	! raw: .word 0x4c45
	mov.l	@(16,r5),r15
	mov.l	@(0,r5),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r14+
	.short	0x4E45	! raw: .word 0x4e45
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_00CC:
	add	#101,r6
	add	#115,r2
	exts.w	r6,r9
	mov.b	@r0,r14
_L_datafile_txt_00D4:
	add	#121,r4
	add	#101,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_00DC:
	swap.w	r6,r6
	mov.w	@r6+,r12
	mov.l	@(36,r6),r15
	mov.l	@r6+,r14
	mov.b	@r0,r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_00E8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-8,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	r5,@r14
	mov	#2,r1
	mov.l	r1,@(4,r14)
	mov.l	.L_pool_0134,r10
	mov	r14,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#18,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0134:
	.long	_L_pmmem_dat_00A4
_L_datafile_txt_0138:
	add	#46,r0
	add	#91,r6
	mov.l	@(52,r5),r10
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0140:
	add	#46,r0
	add	#91,r6
	mov.l	@(52,r5),r9
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0148:
	add	#46,r0
	add	#91,r6
	mov.l	@(52,r5),r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0150:
	mov.l	@r7,r2
	mov.l	@(24,r7),r15
	mov.l	@r7,r5
	add	#101,r4
	add	#0,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_015C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r12
	mov.l	@(4,r8),r10
	mov.l	@(24,r10),r0
	jsr	@r0
	mov	r6,r9
	mov	r0,r13
	mov.l	.L_pool_01C8,r11
	mov	#0,r6
	mov.l	@(4,r8),r1
	mov	r11,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r13,r6
	mul.l	r0,r9
	mov	#23,r5
	mov	r8,r4
	sts	macl,r1
	mov.l	@(8,r10),r0
	jsr	@r0
	add	r1,r6
	mov.l	@(4,r8),r1
	mov	r9,r5
	mov.l	@(16,r1),r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_01CC,r0
	mov	r9,r7
	mov	r12,r6
	mov	r11,r5
	jsr	@r0
	mov	r8,r4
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
.L_pool_01C8:
	.long	_L_pmmem_dat_00E4
.L_pool_01CC:
	.long	DfStructWriteArray
_L_datafile_txt_01D0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r7,r8
	mov.l	.L_pool_0220,r0
	mov	#0,r5
	jsr	@r0
	mov	#23,r4
	mov	r0,r10
	mov	#32,r1
	mov.l	.L_pool_0224,r0
	mul.l	r1,r8
	mov	#4,r6
	mov	r10,r4
	jsr	@r0
	sts	macl,r5
	mov	r0,r1
	mov.l	r1,@(4,r10)
	mov.l	.L_pool_0228,r5
	mov.l	.L_pool_022C,r0
	mov	r8,r7
	mov	r1,r6
	jsr	@r0
	mov	r9,r4
	mov	r10,r1
	add	#12,r1
	mov.w	r8,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0220:
	.long	DfTop
.L_pool_0224:
	.long	BrResAllocate
.L_pool_0228:
	.long	_L_pmmem_dat_00E4
.L_pool_022C:
	.long	DfStructReadArray
_L_datafile_txt_0230:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r8
	mov	r6,r9
	mov.l	.L_pool_029C,r10
	mov	#0,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(36,r1),r1
	jsr	@r1
	mov.l	r1,@r14
	mov	r0,r1
	mov	r1,r5
	mov.l	.L_pool_02A0,r1
	jsr	@r1
	mov	r9,r4
	mov	r0,r9
	mov	#32,r1
	mul.l	r1,r9
	mov	#4,r6
	mov.l	.L_pool_02A4,r0
	mov.l	.L_pool_02A8,r1
	mov.l	@r1,r4
	jsr	@r0
	sts	macl,r5
	mov	r0,r11
	mov	r9,r7
	mov	r11,r6
	mov	r10,r5
	mov.l	.L_pool_02AC,r0
	jsr	@r0
	mov	r8,r4
	mov.l	.L_pool_02B0,r1
	mov	r9,r6
	mov	r11,r5
	jsr	@r1
	mov	#6,r4
	add	#4,r14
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
.L_pool_029C:
	.long	_L_pmmem_dat_00E4
.L_pool_02A0:
	.long	longway
.L_pool_02A4:
	.long	BrResAllocate
.L_pool_02A8:
	.long	_L_brbegin_bss_0AC4
.L_pool_02AC:
	.long	DfStructReadArray
.L_pool_02B0:
	.long	DfPush
_L_datafile_txt_02B4:
	mov.w	@r6,r13
	add	#46,r0
	add	#91,r6
	dmuls.l	r5,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_02C0:
	mov.w	@r6,r13
	add	#46,r0
	add	#91,r6
	dmuls.l	r5,r0
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_02CC:
	mov.l	@r7,r2
	mov.l	@(24,r7),r15
	mov.l	@r7,r5
	add	#101,r4
	add	#95,r8
	add	#118,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_02DC:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r12
	mov.l	@(4,r8),r10
	mov.l	@(24,r10),r0
	jsr	@r0
	mov	r6,r9
	mov	r0,r13
	mov.l	.L_pool_0348,r11
	mov	#0,r6
	mov.l	@(4,r8),r1
	mov	r11,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r13,r6
	mul.l	r0,r9
	mov	#24,r5
	mov	r8,r4
	sts	macl,r1
	mov.l	@(8,r10),r0
	jsr	@r0
	add	r1,r6
	mov.l	@(4,r8),r1
	mov	r9,r5
	mov.l	@(16,r1),r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_034C,r0
	mov	r9,r7
	mov	r12,r6
	mov	r11,r5
	jsr	@r0
	mov	r8,r4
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
.L_pool_0348:
	.long	_L_pmmem_dat_0114
.L_pool_034C:
	.long	DfStructWriteArray
_L_datafile_txt_0350:
	mov.l	@(20,r6),r6
	add	#116,r2
	swap.b	r7,r5
	mov.w	r5,@-r0
	mov.l	@(40,r3),r6
	mov.b	r7,@-r0
	exts.w	r6,r15
	xtrct	r6,r0
	exts.b	r6,r1
	add	#32,r9
	exts.b	r6,r5
	add	#114,r4
	mov.w	@r6+,r9
	add	#0,r3
_L_datafile_txt_036C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	r7,r9
	mov.l	.L_pool_03B8,r0
	mov	#0,r5
	jsr	@r0
	mov	#23,r4
	mov	r0,r8
	mov	r8,r1
	add	#12,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	cmp/hi	r1,r9
	bf	.L_txt_039A
	mov.l	.L_pool_03BC,r4
	mov.l	.L_pool_03C0,r1
	jsr	@r1
	nop
.L_txt_039A:
	mov.l	.L_pool_03C4,r5
	mov.l	.L_pool_03C8,r0
	mov	r9,r7
	mov.l	@(4,r8),r6
	jsr	@r0
	mov	r10,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_03B8:
	.long	DfTop
.L_pool_03BC:
	.long	_L_datafile_txt_0350
.L_pool_03C0:
	.long	BrFailure
.L_pool_03C4:
	.long	_L_pmmem_dat_0114
.L_pool_03C8:
	.long	DfStructReadArray
_L_datafile_txt_03CC:
	mov.l	@r7,r2
	mov.l	@(60,r6),r15
	mov.b	@r6+,r12
	mov.l	@(24,r7),r15
	mov.l	@r7,r5
	add	#101,r4
	add	#95,r8
	add	#118,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_03E0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r8
	mov	r6,r9
	mov.l	.L_pool_044C,r10
	mov	#0,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(36,r1),r1
	jsr	@r1
	mov.l	r1,@r14
	mov	r0,r1
	mov	r1,r5
	mov.l	.L_pool_0450,r1
	jsr	@r1
	mov	r9,r4
	mov	r0,r9
	mov	#32,r1
	mul.l	r1,r9
	mov	#4,r6
	mov.l	.L_pool_0454,r0
	mov.l	.L_pool_0458,r1
	mov.l	@r1,r4
	jsr	@r0
	sts	macl,r5
	mov	r0,r11
	mov	r9,r7
	mov	r11,r6
	mov	r10,r5
	mov.l	.L_pool_045C,r0
	jsr	@r0
	mov	r8,r4
	mov.l	.L_pool_0460,r1
	mov	r9,r6
	mov	r11,r5
	jsr	@r1
	mov	#6,r4
	add	#4,r14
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
.L_pool_044C:
	.long	_L_pmmem_dat_0174
.L_pool_0450:
	.long	longway
.L_pool_0454:
	.long	BrResAllocate
.L_pool_0458:
	.long	_L_brbegin_bss_0AC4
.L_pool_045C:
	.long	DfStructReadArray
.L_pool_0460:
	.long	DfPush
_L_datafile_txt_0464:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_04E4,r3
	add	r3,r15
	mov	r15,r14
	mov	r4,r11
	mov	r7,r12
	mov	r12,r8
	add	#1,r8
	mov	r8,r5
	shll2	r5
	mov.l	.L_pool_04E8,r1
	mov.l	@r1,r4
	mov.l	.L_pool_04EC,r0
	jsr	@r0
	mov	#9,r6
	mov	r0,r10
	mov	#0,r1
	mov	#1,r9
	cmp/hs	r8,r9
	bt.s	.L_txt_04BE
	mov.l	r1,@r10
	mov.l	.L_pool_04F0,r13
	mov	r10,r8
	add	#4,r8
.L_txt_04A2:
	mov.l	@(4,r11),r1
	mov	r14,r5
	mov.l	@(56,r1),r0
	jsr	@r0
	mov	r11,r4
	jsr	@r13
	mov	r0,r4
	mov.l	r0,@r8
	add	#1,r9
	mov	r12,r1
	add	#1,r1
	cmp/hs	r1,r9
	bf.s	.L_txt_04A2
	add	#4,r8
.L_txt_04BE:
	mov	r12,r6
	add	#1,r6
	mov.l	.L_pool_04F4,r1
	mov	r10,r5
	jsr	@r1
	mov	#5,r4
	mov.w	.L_pool_04E6,r3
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
	mov	#0,r0
.L_pool_04E4:
	.short	0xFF00
.L_pool_04E6:
	.short	0x0100
.L_pool_04E8:
	.long	_L_brbegin_bss_0AC4
.L_pool_04EC:
	.long	BrResAllocate
.L_pool_04F0:
	.long	BrMaterialFind
.L_pool_04F4:
	.long	DfPush
_L_datafile_txt_04F8:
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
	mov	r5,r13
	mov.l	@(4,r10),r1
	mov.l	@(24,r1),r0
	jsr	@r0
	mov	r6,r12
	mov	#0,r9
	cmp/ge	r12,r9
	bt.s	.L_txt_0534
	mov	r0,r11
	mov	r13,r8
.L_txt_0520:
	mov.l	@r8+,r1
	mov.l	@(4,r10),r2
	mov.l	@r1,r5
	mov.l	@(60,r2),r0
	jsr	@r0
	mov	r10,r4
	add	#1,r9
	cmp/ge	r12,r9
	bf.s	.L_txt_0520
	add	r0,r11
.L_txt_0534:
	mov	r11,r6
	mov.l	@(4,r10),r1
	mov	#22,r5
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	r10,r4
	mov.l	@(4,r10),r1
	mov	r12,r5
	mov.l	@(16,r1),r1
	jsr	@r1
	mov	r10,r4
	mov	#0,r9
	cmp/ge	r12,r9
	bt.s	.L_txt_0564
	mov	r13,r8
.L_txt_0552:
	mov.l	@r8+,r1
	mov.l	@(4,r10),r2
	mov.l	@r1,r5
	mov.l	@(52,r2),r0
	jsr	@r0
	mov	r10,r4
	add	#1,r9
	cmp/ge	r12,r9
	bf	.L_txt_0552
.L_txt_0564:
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
_L_datafile_txt_057C:
	exts.w	r6,r3
	add	#108,r5
	mov.b	@r2,r4
	exts.w	r6,r14
	add	#32,r4
	add	#101,r2
	mov.b	@r6+,r1
	xtrct	r6,r0
	mov.b	@r7+,r1
	mov.l	@r7,r5
.L_pool_0590:
	.long	0x69616C20
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#0,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_059C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r6,r10
	mov.l	.L_pool_0640,r0
	jsr	@r0
	mov	r10,r4
	mov	r0,r12
	mov.l	@r8,r7
	mov.l	.L_pool_0644,r0
	mov	r10,r6
	mov	#1,r5
	jsr	@r0
	mov	r12,r4
	cmp/eq	r10,r0
	bt.s	.L_txt_05D4
	mov	#0,r9
	mov.l	.L_pool_0648,r4
	mov.l	.L_pool_064C,r1
	jsr	@r1
	nop
.L_txt_05D4:
	mov	#0,r11
	cmp/ge	r10,r11
	bt.s	.L_txt_05EA
	mov	r12,r8
.L_txt_05DC:
	mov.b	@r8+,r1
	tst	r1,r1
	bf	.L_txt_05E4
	add	#1,r11
.L_txt_05E4:
	add	#1,r9
	cmp/ge	r10,r9
	bf	.L_txt_05DC
.L_txt_05EA:
	mov	r11,r5
	shll2	r5
	mov.l	.L_pool_0650,r1
	mov.l	@r1,r4
	mov.l	.L_pool_0654,r0
	jsr	@r0
	mov	#9,r6
	mov	r0,r13
	mov	#0,r9
	cmp/ge	r11,r9
	bt.s	.L_txt_061A
	mov	r12,r8
	mov	r13,r10
.L_txt_0604:
	mov.l	.L_pool_0658,r2
	jsr	@r2
	mov	r8,r4
	mov.l	r0,@r10
.L_txt_060C:
	mov.b	@r8+,r1
	tst	r1,r1
	bf	.L_txt_060C
	add	#1,r9
	cmp/ge	r11,r9
	bf.s	.L_txt_0604
	add	#4,r10
.L_txt_061A:
	mov.l	.L_pool_065C,r1
	jsr	@r1
	mov	r12,r4
	mov.l	.L_pool_0660,r1
	mov	r11,r6
	mov	r13,r5
	jsr	@r1
	mov	#5,r4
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
.L_pool_0640:
	.long	BrScratchAllocate
.L_pool_0644:
	.long	BrFileRead
.L_pool_0648:
	.long	_L_datafile_txt_057C
.L_pool_064C:
	.long	BrFailure
.L_pool_0650:
	.long	_L_brbegin_bss_0AC4
.L_pool_0654:
	.long	BrResAllocate
.L_pool_0658:
	.long	BrMaterialFind
.L_pool_065C:
	.long	BrScratchFree
.L_pool_0660:
	.long	DfPush
_L_datafile_txt_0664:
	extu.b	r6,r6
	not	r6,r1
	add	#0,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_066C:
	add	#101,r4
	add	#116,r8
	add	#114,r5
	mov.b	@r0,r5
_L_datafile_txt_0674:
	add	#109,r3
	exts.w	r6,r15
	add	#104,r4
	exts.b	r6,r9
	mov.b	@r0,r7
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0680:
	add	#101,r6
	add	#116,r2
	mov	r6,r9
	mov	r7,r5
	mov.l	@(12,r3),r11
	mov.l	@(0,r0),r13
_L_datafile_txt_068C:
	add	#101,r6
	add	#116,r2
	mov	r6,r9
	mov	r7,r5
	mov.l	@(8,r3),r11
	mov.l	@(0,r0),r13
_L_datafile_txt_0698:
	add	#101,r6
	add	#116,r2
	mov	r6,r9
	mov	r7,r5
	mov.l	@(4,r3),r11
	mov.l	@(0,r0),r13
_L_datafile_txt_06A4:
	add	#101,r6
	add	#116,r2
	mov	r6,r9
	mov	r7,r5
	mov.l	@(0,r3),r11
	mov.l	@(0,r0),r13
_L_datafile_txt_06B0:
	mov.l	@r7,r2
	mov.l	@(24,r6),r15
	mov	r6,r1
	mov.b	@r0,r5
_L_datafile_txt_06B8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r7,r8
	mov.l	.L_pool_073C,r0
	mov	#0,r5
	jsr	@r0
	mov	#23,r4
	mov	r0,r11
	mov	#36,r1
	mov.l	.L_pool_0740,r0
	mul.l	r1,r8
	mov	#5,r6
	mov	r11,r4
	jsr	@r0
	sts	macl,r5
	mov.l	r0,@(8,r11)
	mov	r11,r10
	add	#14,r10
	mov.w	r8,@r10
	extu.w	r8,r8
	mov.l	.L_pool_0744,r5
	mov.l	.L_pool_0748,r0
	mov	r8,r7
	mov.l	@(8,r11),r6
	jsr	@r0
	mov	r9,r4
	mov.w	@r10,r1
	mov	#0,r3
	extu.w	r1,r1
	cmp/ge	r1,r3
	bt.s	.L_txt_0726
	mov	r10,r6
	mov.w	.L_pool_0738,r5
	mov	#0,r7
.L_txt_0708:
	mov.l	@(8,r11),r1
	add	r7,r1
	mov	r1,r2
	add	#20,r2
	mov.w	@r2,r1
	extu.w	r1,r1
	tst	r1,r1
	bf	.L_txt_071A
	mov.w	r5,@r2
.L_txt_071A:
	mov.w	@r6,r1
	add	#1,r3
	extu.w	r1,r1
	cmp/ge	r1,r3
	bf.s	.L_txt_0708
	add	#36,r7
.L_txt_0726:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0738:
	.short	0xFFFF
	.short	0x0000	! raw: .word 0x0000
.L_pool_073C:
	.long	DfTop
.L_pool_0740:
	.long	BrResAllocate
.L_pool_0744:
	.long	_L_pmmem_dat_01F4
.L_pool_0748:
	.long	DfStructReadArray
_L_datafile_txt_074C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r12
	mov.l	@(4,r8),r10
	mov.l	@(24,r10),r0
	jsr	@r0
	mov	r6,r9
	mov	r0,r13
	mov.l	.L_pool_07B8,r11
	mov	#0,r6
	mov.l	@(4,r8),r1
	mov	r11,r5
	mov.l	@(36,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r13,r6
	mul.l	r0,r9
	mov	#53,r5
	mov	r8,r4
	sts	macl,r1
	mov.l	@(8,r10),r0
	jsr	@r0
	add	r1,r6
	mov.l	@(4,r8),r1
	mov	r9,r5
	mov.l	@(16,r1),r1
	jsr	@r1
	mov	r8,r4
	mov.l	.L_pool_07BC,r0
	mov	r9,r7
	mov	r12,r6
	mov	r11,r5
	jsr	@r0
	mov	r8,r4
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
.L_pool_07B8:
	.long	_L_pmmem_dat_01F4
.L_pool_07BC:
	.long	DfStructWriteArray
_L_datafile_txt_07C0:
	mov.l	@r7,r2
	mov.l	@(60,r6),r15
	mov.b	@r6+,r12
	mov.l	@(24,r6),r15
	mov	r6,r1
	exts.w	r5,r5
	cmp/eq	r0,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_07D0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	r7,r8
	mov.l	.L_pool_0880,r0
	mov	#0,r5
	jsr	@r0
	mov	#8,r4
	mov	r0,r11
	mov	#36,r1
	mov.l	.L_pool_0884,r0
	mul.l	r1,r8
	mov	#5,r6
	mov	r11,r4
	jsr	@r0
	sts	macl,r5
	mov.l	r0,@(8,r11)
	mov	r11,r9
	add	#14,r9
	mov.w	r8,@r9
	extu.w	r8,r8
	mov.l	.L_pool_0888,r5
	mov.l	.L_pool_088C,r0
	mov	r8,r7
	mov.l	@(8,r11),r6
	jsr	@r0
	mov	r10,r4
	mov.w	@r9,r1
	mov	#0,r10
	extu.w	r1,r1
	cmp/ge	r1,r10
	bt.s	.L_txt_086A
	mov	#0,r9
	mov.l	.L_pool_0890,r12
.L_txt_0820:
	mov.l	@(8,r11),r1
	add	r9,r1
	mov	r1,r8
	add	#20,r8
	mov.w	@r8,r1
	extu.w	r1,r1
	tst	r1,r1
	bf.s	.L_txt_0838
	mov	r1,r5
	mov.w	.L_pool_087E,r1
	bra	.L_txt_085A
	mov.w	r1,@r8
.L_txt_0838:
	add	#-1,r5
	cmp/pz	r5
	bt.s	.L_txt_0844
	mov	r5,r2
	mov	r1,r2
	add	#14,r2
.L_txt_0844:
	mov	r2,r1
	shar	r1
	shar	r1
	shar	r1
	shar	r1
	shll2	r1
	shll2	r1
	sub	r1,r5
	jsr	@r12
	mov	#1,r4
	mov.w	r0,@r8
.L_txt_085A:
	mov	r11,r1
	add	#14,r1
	mov.w	@r1,r1
	add	#1,r10
	extu.w	r1,r1
	cmp/ge	r1,r10
	bf.s	.L_txt_0820
	add	#36,r9
.L_txt_086A:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_087E:
	.short	0xFFFF
.L_pool_0880:
	.long	DfTop
.L_pool_0884:
	.long	BrResAllocate
.L_pool_0888:
	.long	_L_pmmem_dat_0254
.L_pool_088C:
	.long	DfStructReadArray
.L_pool_0890:
	.long	__ashlsi3
_L_datafile_txt_0894:
	mov.w	@r6,r13
	add	#101,r4
	add	#105,r2
	extu.b	r6,r1
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_08A0:
	mov.l	@r7,r2
	mov.l	@(60,r6),r15
	mov.b	@r6+,r12
	mov.l	@(24,r6),r15
	mov	r6,r1
	mov.b	@r0,r5
_L_datafile_txt_08AC:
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
	mov	r4,r9
	mov	r6,r8
	mov.l	.L_pool_0980,r10
	mov	#0,r6
	mov.l	@(4,r9),r1
	mov	r10,r5
.L_pool_08CC:
	.long	0x5119410B
	mov.l	r1,@(8,r14)
	mov	r0,r1
	mov	r1,r5
	mov.l	.L_pool_0984,r1
	jsr	@r1
	mov	r8,r4
	mov	r0,r12
	mov.l	.L_pool_0988,r8
	mov	r14,r5
	jsr	@r8
	mov	#6,r4
	mov	r0,r11
	mov	r14,r5
	add	#4,r5
	jsr	@r8
	mov	#5,r4
	mov	r0,r13
	mov.l	.L_pool_098C,r1
	mov	r11,r5
	mov.l	@r14,r6
	jsr	@r1
	mov	#6,r4
	mov	#36,r11
	mov.l	.L_pool_0990,r1
	mov	#5,r6
	mul.l	r11,r12
	mov.l	.L_pool_0994,r0
	mov.l	@r1,r4
	jsr	@r0
	sts	macl,r5
	mov	r0,r8
	mov	r12,r7
	mov	r8,r6
	mov	r10,r5
	mov.l	.L_pool_0998,r0
	jsr	@r0
	mov	r9,r4
	mov	#0,r1
	cmp/hs	r12,r1
	bt.s	.L_txt_0954
	mov.l	r1,@r14
	mov	r11,r6
	mov.w	.L_pool_097C,r7
.L_txt_0926:
	mov.l	@r14,r1
	mul.l	r6,r1
	sts	macl,r2
	add	r8,r2
	mov	r2,r3
	add	#16,r3
	mov.w	@r3,r1
	extu.w	r1,r1
	mov	r1,r0
	shll2	r0
	mov.l	@(r0,r13),r1
	add	#20,r2
	mov.l	r1,@r3
	mov.w	@r2,r1
	extu.w	r1,r1
	tst	r1,r1
	bf	.L_txt_094A
	mov.w	r7,@r2
.L_txt_094A:
	mov.l	@r14,r1
	add	#1,r1
	cmp/hs	r12,r1
	bf.s	.L_txt_0926
	mov.l	r1,@r14
.L_txt_0954:
	mov.l	.L_pool_099C,r1
	jsr	@r1
	mov	r13,r4
	mov.l	.L_pool_098C,r1
	mov	r12,r6
	mov	r8,r5
	jsr	@r1
	mov	#7,r4
	add	#12,r14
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
.L_pool_097C:
	.short	0xFFFF
	.short	0x0000	! raw: .word 0x0000
.L_pool_0980:
	.long	_L_pmmem_dat_02B4
.L_pool_0984:
	.long	longway
.L_pool_0988:
	.long	DfPop
.L_pool_098C:
	.long	DfPush
.L_pool_0990:
	.long	_L_brbegin_bss_0AC4
.L_pool_0994:
	.long	BrResAllocate
.L_pool_0998:
	.long	DfStructReadArray
.L_pool_099C:
	.long	BrResFree
_L_datafile_txt_09A0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r12
	mov	r5,r8
	mov	r6,r11
	mov	r7,r10
	mov	r11,r5
	add	r5,r5
	mov.l	.L_pool_0A58,r1
	mov.l	@(32,r14),r9
	mov.l	.L_pool_0A5C,r0
	mov.l	@r1,r4
	jsr	@r0
	mov	#9,r6
	mov	#0,r6
	cmp/ge	r11,r6
	bt.s	.L_txt_0A08
	mov	r0,r13
	mov	#0,r5
	add	#16,r8
.L_txt_09D6:
	mov.w	r5,@r0
	mov.l	@r8,r1
	tst	r1,r1
	bt	.L_txt_09FE
	mov	#0,r3
	cmp/ge	r9,r3
	bt	.L_txt_09FE
	mov	r10,r7
.L_txt_09E6:
	mov.l	@r7,r2
	mov.l	@r8,r1
	cmp/eq	r1,r2
	bf.s	.L_txt_09F6
	mov	r3,r1
	add	#1,r1
	bra	.L_txt_09FE
	mov.w	r1,@r0
.L_txt_09F6:
	add	#1,r3
	cmp/ge	r9,r3
	bf.s	.L_txt_09E6
	add	#4,r7
.L_txt_09FE:
	add	#1,r6
	add	#36,r8
	cmp/ge	r11,r6
	bf.s	.L_txt_09D6
	add	#2,r0
.L_txt_0A08:
	mov	#2,r10
	mov	#1,r9
	mov	#0,r7
	mov	r11,r6
	mov.l	@(4,r12),r8
	mov	r13,r5
	mov.l	r10,@-r15
	mov.l	r9,@-r15
	mov.l	@(48,r8),r0
	jsr	@r0
	mov	r12,r4
	mov	r0,r1
	mov	r1,r6
	mov	#26,r5
	mov.l	@(8,r8),r0
	jsr	@r0
	mov	r12,r4
	mov	#0,r7
	mov	r11,r6
	mov.l	@(4,r12),r1
	mov	r13,r5
	mov.l	r10,@-r15
	mov.l	r9,@-r15
	mov.l	@(40,r1),r0
	jsr	@r0
	mov	r12,r4
	mov.l	.L_pool_0A60,r1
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
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0A58:
	.long	_L_brbegin_bss_0AC4
.L_pool_0A5C:
	.long	BrResAllocate
.L_pool_0A60:
	.long	BrResFree
_L_datafile_txt_0A64:
	.short	0x4661	! raw: .word 0x4661
	mov.w	@r6+,r3
	xtrct	r4,r0
	mov.b	@r7+,r1
	mov.l	@r7,r5
	mov.w	@r6,r9
	mov	r7,r12
	cmp/eq	r2,r10
	add	#111,r4
	mov.b	@r2,r15
	mov.w	@r6,r13
	swap.w	r7,r14
	mov.w	r6,@-r0
	mov.b	@r7+,r14
	add	#105,r2
	mov	r7,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_0A88:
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
	mov	r6,r8
	mov.l	.L_pool_0B40,r0
	mov	r14,r5
	jsr	@r0
	mov	#5,r4
	mov	r0,r11
	mov.l	.L_pool_0B44,r0
	mov	#0,r5
	jsr	@r0
	mov	#23,r4
	mov	r0,r12
	mov.l	.L_pool_0B48,r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r10
	mov	r12,r8
	add	#14,r8
	mov	r14,r6
	add	#4,r6
	mov	#2,r7
	mov.w	@r8,r1
	mov	r10,r5
	mov.l	@(4,r9),r2
	extu.w	r1,r1
	mov.l	r1,@(4,r14)
	mov	#0,r1
	mov.l	r1,@-r15
	mov.l	@(44,r2),r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r10
	mov.w	@r8,r1
	mov.l	@(4,r14),r2
	extu.w	r1,r1
	cmp/gt	r1,r2
	bf.s	.L_txt_0AEE
	add	#4,r15
	mov.l	.L_pool_0B4C,r4
	mov.l	.L_pool_0B50,r1
	jsr	@r1
	nop
.L_txt_0AEE:
	mov	#0,r2
	mov.l	@(4,r14),r1
	mov	r10,r3
	cmp/ge	r1,r2
	bt.s	.L_txt_0B1C
	mov.l	@(8,r12),r8
	mov.l	@r14,r6
	mov	r1,r7
.L_txt_0AFE:
	mov.w	@r3,r1
	extu.w	r1,r1
	cmp/ge	r6,r1
	bt.s	.L_txt_0B0E
	mov	r1,r0
	shll2	r0
	bra	.L_txt_0B10
	mov.l	@(r0,r11),r1
.L_txt_0B0E:
	mov	#0,r1
.L_txt_0B10:
	mov.l	r1,@(16,r8)
	add	#1,r2
	add	#36,r8
	cmp/ge	r7,r2
	bf.s	.L_txt_0AFE
	add	#2,r3
.L_txt_0B1C:
	mov.l	.L_pool_0B54,r1
	jsr	@r1
	mov	r10,r4
	mov.l	.L_pool_0B58,r1
	jsr	@r1
	mov	r11,r4
	add	#8,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0B40:
	.long	DfPop
.L_pool_0B44:
	.long	DfTop
.L_pool_0B48:
	.long	BrScratchAllocate
.L_pool_0B4C:
	.long	_L_datafile_txt_0A64
.L_pool_0B50:
	.long	BrFailure
.L_pool_0B54:
	.long	BrScratchFree
.L_pool_0B58:
	.long	BrResFree
_L_datafile_txt_0B5C:
	mov.b	@r6+,r9
	exts.b	r6,r5
	add	#105,r4
	swap.w	r6,r6
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0B68:
	mov.l	@r7,r2
	mov.l	@(52,r6),r15
	mov.b	@r6+,r15
	extu.b	r6,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_0B74:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0BC4,r0
	mov	#0,r6
	mov	#0,r5
	jsr	@r0
	mov	#0,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_0BC8,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov	r9,r3
	add	#28,r3
	mov.w	.L_pool_0BC2,r2
	mov	#1,r6
	mov	r9,r5
	mov.w	@r3,r1
	and	r2,r1
	mov.w	r1,@r3
	mov.l	.L_pool_0BCC,r1
	jsr	@r1
	mov	#23,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0BC2:
	.short	0xFFDF
.L_pool_0BC4:
	.long	BrModelAllocate
.L_pool_0BC8:
	.long	_L_pmmem_dat_02E4
.L_pool_0BCC:
	.long	DfPush
_L_datafile_txt_0BD0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_0C30,r3
	add	r3,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0C38,r1
	mov	r14,r4
	jsr	@r1
	mov	#29,r6
	mov	r14,r3
	add	#28,r3
	mov.w	.L_pool_0C32,r2
	mov.l	.L_pool_0C3C,r10
	mov.w	@r3,r1
	mov	r14,r6
	and	r2,r1
	mov.w	r1,@r3
	mov.l	@(4,r8),r9
	mov	r10,r5
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r1
	mov	r1,r6
	mov	#54,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov.w	.L_pool_0C34,r3
	add	r3,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0C30:
	.short	0xFF74
.L_pool_0C32:
	.short	0xFFDF
.L_pool_0C34:
	.short	0x008C
	.short	0x0000	! raw: .word 0x0000
.L_pool_0C38:
	.long	__movstr
.L_pool_0C3C:
	.long	_L_pmmem_dat_02E4
_L_datafile_txt_0C40:
	mov.l	@r7,r2
	mov.l	@(60,r6),r15
	mov.b	@r6+,r12
	mov.l	@(52,r6),r15
	mov.b	@r6+,r15
	extu.b	r6,r5
	mov.l	@(4,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0C50:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0C94,r0
	mov	#0,r6
	mov	#0,r5
	jsr	@r0
	mov	#0,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_0C98,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_0C9C,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0C94:
	.long	BrModelAllocate
.L_pool_0C98:
	.long	_L_pmmem_dat_0304
.L_pool_0C9C:
	.long	DfPush
_L_datafile_txt_0CA0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0D18,r0
	mov	#0,r6
	mov	#0,r5
	jsr	@r0
	mov	#0,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_0D1C,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_0D20,r8
	mov	r14,r5
	jsr	@r8
	mov	#7,r4
	mov.l	r0,@(8,r9)
	mov	r9,r2
	add	#14,r2
	mov	r14,r5
	mov.l	@r14,r1
	mov	#6,r4
	jsr	@r8
	mov.w	r1,@r2
	mov.l	r0,@(4,r9)
	mov	r9,r2
	add	#12,r2
	mov	r9,r3
	add	#28,r3
	mov	#1,r6
	mov	r9,r5
	mov.l	@r14,r1
	mov.w	r1,@r2
	mov.w	@r3,r1
	mov.w	.L_pool_0D14,r2
	and	r2,r1
	mov.w	r1,@r3
	mov.l	.L_pool_0D24,r1
	jsr	@r1
	mov	#8,r4
	add	#4,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0D14:
	.short	0xFFDF
	.short	0x0000	! raw: .word 0x0000
.L_pool_0D18:
	.long	BrModelAllocate
.L_pool_0D1C:
	.long	_L_pmmem_dat_02E4
.L_pool_0D20:
	.long	DfPop
.L_pool_0D24:
	.long	DfPush
_L_datafile_txt_0D28:
	add	#105,r0
	add	#111,r6
	add	#46,r4
	add	#91,r6
	mov.l	@(52,r5),r10
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0D34:
	add	#105,r0
	add	#111,r6
	add	#46,r4
	add	#91,r6
	mov.l	@(52,r5),r9
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0D40:
	add	#105,r0
	add	#111,r6
	add	#46,r4
	add	#91,r6
	mov.l	@(52,r5),r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0D4C:
	mov.l	@r7,r2
	mov.l	@(0,r7),r15
	mov.l	@r7+,r9
	mov.b	@r7+,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_0D58:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0D98,r0
	mov	#0,r5
	jsr	@r0
	mov	#23,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
.L_pool_0D70:
	.long	0xD50A5181
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_0DA0,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#23,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0D98:
	.long	DfPop
.L_pool_0D9C:
	.long	_L_pmmem_dat_0344
.L_pool_0DA0:
	.long	DfPush
_L_datafile_txt_0DA4:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	add	#97,r2
	not	r6,r14
	mov.b	@r0,r5
_L_datafile_txt_0DB0:
	exts.b	r6,r9
	mov.w	@r6+,r4
	add	#95,r8
	mov.w	@r6,r2
	add	#101,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0DBC:
	mov.w	@r6,r13
	add	#95,r0
	add	#114,r4
	exts.b	r6,r1
	add	#102,r3
	mov.l	@r7,r15
	exts.b	r2,r13
	neg	r5,r13
	dmuls.l	r5,r2
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0DD0:
	mov.w	@r6,r13
	add	#95,r0
	add	#114,r4
	exts.b	r6,r1
	add	#102,r3
	mov.l	@r7,r15
	exts.b	r2,r13
	neg	r5,r13
	dmuls.l	r5,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0DE4:
	mov.w	@r6,r13
	add	#95,r0
	add	#114,r4
	exts.b	r6,r1
	add	#102,r3
	mov.l	@r7,r15
	exts.b	r2,r13
	neg	r5,r13
	dmuls.l	r5,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0DF8:
	add	#111,r0
	add	#101,r7
	add	#0,r2
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0E00:
	mov	r7,r11
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0E04:
	mov.b	@r6+,r11
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0E08:
	mov.w	@r6,r11
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0E0C:
	mov.b	@r7,r15
	mov	r6,r1
	mov.b	@r7+,r9
	add	#0,r9
_L_datafile_txt_0E14:
	exts.w	r6,r3
	exts.w	r6,r12
	add	#114,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0E1C:
	mov.l	@r7,r2
	mov.l	@(52,r6),r15
	mov.b	@r7+,r1
	mov.l	@r7,r5
	mov.w	@r6,r9
	mov.b	@r0,r12
_L_datafile_txt_0E28:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0E68,r0
	jsr	@r0
	mov	#0,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_0E6C,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_0E70,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#3,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0E68:
	.long	BrMaterialAllocate
.L_pool_0E6C:
	.long	_L_pmmem_dat_0424
.L_pool_0E70:
	.long	DfPush
_L_datafile_txt_0E74:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_0EBC,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#4,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0EBC:
	.long	_L_pmmem_dat_0424
_L_datafile_txt_0EC0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_0F50,r3
	add	r3,r15
	mov	r15,r14
	mov	r4,r9
	mov	#0,r8
	mov	#3,r3
	mov.l	.L_pool_0F54,r10
	mov	r10,r2
.L_txt_0EDC:
	mov.l	@r2,r1
	cmp/eq	r1,r5
	bt	.L_txt_0EEA
	add	#1,r8
	cmp/hi	r3,r8
	bf.s	.L_txt_0EDC
	add	#12,r2
.L_txt_0EEA:
	mov.l	.L_pool_0F58,r0
	mov	#0,r5
	jsr	@r0
	mov	#3,r4
	mov	r8,r1
	add	r1,r1
	add	r8,r1
	shll2	r1
	add	r10,r1
	mov.l	@(8,r1),r1
	tst	r1,r1
	bt.s	.L_txt_0F16
	mov	r0,r11
	mov.l	@(4,r9),r1
	mov	r14,r5
	mov.l	@(56,r1),r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r1
	mov.l	.L_pool_0F5C,r0
	bra	.L_txt_0F24
	nop
.L_txt_0F16:
	mov.l	@(4,r9),r1
	mov	r14,r5
	mov.l	@(56,r1),r0
	jsr	@r0
	mov	r9,r4
	mov	r0,r1
	mov.l	.L_pool_0F60,r0
.L_txt_0F24:
	jsr	@r0
	mov	r1,r4
	mov	r0,r3
	mov	r8,r1
	add	r1,r1
	add	r8,r1
	shll2	r1
	mov.l	.L_pool_0F54,r2
	add	r2,r1
	mov.l	@(4,r1),r0
	mov.l	r3,@(r0,r11)
	mov.w	.L_pool_0F52,r3
	add	r3,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0F50:
	.short	0xFF00
.L_pool_0F52:
	.short	0x0100
.L_pool_0F54:
	.long	_L_pmmem_dat_0434
.L_pool_0F58:
	.long	DfTop
.L_pool_0F5C:
	.long	BrTableFind
.L_pool_0F60:
	.long	BrMapFind
_L_datafile_txt_0F64:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r8
	mov	r5,r11
	mov.l	@(4,r8),r9
	mov	r6,r10
	mov.l	@r10,r5
	mov.l	@(60,r9),r0
	jsr	@r0
	mov	r15,r14
	mov	r0,r1
	mov	r1,r6
	mov	r11,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov.l	@(4,r8),r1
	mov.l	@r10,r5
	mov.l	@(52,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
_L_datafile_txt_0FA8:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r4),r15
	sts.l	fpul,@-r7
	mov.l	@(32,r3),r15
	sub	r3,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0FB8:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r4),r15
	sts.l	fpul,@-r7
	mov.l	@(20,r3),r15
	dmulu.l	r3,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0FC8:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(56,r4),r15
	sts.l	fpul,@-r15
	.short	0x4D41	! raw: .word 0x4d41
	mac.w	@r5+,@r12+
	mov.l	@(36,r5),r8
	mov.l	@(0,r0),r10
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0FDC:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(56,r4),r15
	sts.l	fpul,@-r15
	.short	0x4D41	! raw: .word 0x4d41
	mac.w	@r5+,@r12+
	ldc	r9,spc
	.short	0x4445	! raw: .word 0x4445
	mov.l	@(60,r5),r8
	cmp/eq	r0,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_0FF4:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	mac.w	@r5+,@r1+
	sub	r3,r8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1008:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(4,r4),r15
	.short	0x4C50	! raw: .word 0x4c50
	.short	0x4841	! raw: .word 0x4841
	mov.l	@(32,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1018:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(16,r4),r15
	.short	0x4550	! raw: .word 0x4550
	mov.l	@(32,r4),r4
	mov.l	@(12,r3),r15
	cmp/eq	r0,r2
_L_datafile_txt_1028:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(16,r4),r15
	.short	0x4550	! raw: .word 0x4550
	mov.l	@(32,r4),r4
	mov.l	@(4,r3),r15
	cmp/eq	r0,r6
_L_datafile_txt_1038:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r5),r15
	mov.l	@(24,r5),r5
	mov.l	@(32,r3),r15
	sub	r3,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1048:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r5),r15
	mov.l	@(36,r5),r5
	mov.l	@(60,r5),r6
	sub	r3,r8
	sub	r3,r8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_105C:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r5),r15
	.short	0x4742	! raw: .word 0x4742
	mac.w	@r5+,@r1+
	sub	r3,r8
	sub	r3,r8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1070:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r5),r15
	.short	0x4742	! raw: .word 0x4742
	mov.l	@(60,r5),r8
	sub	r3,r8
	cmp/eq	r0,r8
_L_datafile_txt_1080:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r5),r15
	.short	0x4742	! raw: .word 0x4742
	mov.l	@(32,r3),r15
	sub	r3,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1090:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r5),r15
	.short	0x4742	! raw: .word 0x4742
	mov.l	@(20,r3),r15
	dmulu.l	r3,r6
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10A0:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(8,r5),r15
	.short	0x4742	! raw: .word 0x4742
	mov.l	@(20,r3),r15
	dmulu.l	r3,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10B0:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	mov.l	@(32,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10C0:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	mov.l	@(16,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10D0:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	mov.l	@(8,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10E0:
	sts.l	fpul,@-r2
	mov.l	@(0,r5),r15
	.short	0x4D54	! raw: .word 0x4d54
	mov.l	@(36,r4),r15
	.short	0x4E44	! raw: .word 0x4e44
	.short	0x4558	! raw: .word 0x4558
	mov.l	@(4,r3),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_10F0:
	mov.l	@r7,r15
	not	r6,r9
	exts.b	r6,r9
	mov.l	@(36,r7),r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_10FC:
	mov.l	@r7,r15
	not	r6,r9
	exts.b	r6,r9
	mov.l	@(32,r7),r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1108:
	mov.w	@r6+,r8
	not	r6,r9
	mov.b	@r7+,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1110:
	add	#105,r7
	mov.b	@r7+,r4
	mov.b	@r0,r8
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1118:
	add	#111,r2
	add	#95,r7
	swap.w	r7,r2
	add	#101,r4
	add	#0,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1124:
	mov.l	@r7,r2
	mov.l	@(0,r7),r15
	swap.b	r7,r9
	extu.b	r6,r5
	mov.w	@r6,r13
	add	#0,r0
_L_datafile_txt_1130:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_1178,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#3,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1178:
	.long	_L_pmmem_dat_0574
_L_datafile_txt_117C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_11C0,r1
	mov.l	.L_pool_11C4,r0
	mov	#2,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#36,r5
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_11C8,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_11CC,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#2,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_11C0:
	.long	_L_brbegin_bss_0AC4
.L_pool_11C4:
	.long	BrResAllocate
.L_pool_11C8:
	.long	_L_pmmem_dat_0574
.L_pool_11CC:
	.long	DfPush
_L_datafile_txt_11D0:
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
	mov	r4,r11
	mov	r5,r9
	mov.l	.L_pool_129C,r0
	jsr	@r0
	mov	r9,r4
	extu.w	r0,r12
	mov.l	.L_pool_12A0,r0
	jsr	@r0
	mov	r9,r4
	mov	r9,r1
	add	#24,r1
	mov.w	@r1,r1
	extu.w	r0,r6
	extu.w	r1,r1
	mul.l	r6,r1
	sts	macl,r4
	cmp/pz	r4
	bt	.L_txt_120A
	add	#7,r4
.L_txt_120A:
	shar	r4
	shar	r4
	shar	r4
	mov.l	.L_pool_12A4,r7
	jsr	@r7
	mov	r12,r5
	mov	r9,r1
	add	#22,r1
	mov	r9,r13
	mov.w	@r1,r1
	add	#16,r13
	mov.w	@r13,r7
	extu.w	r1,r1
	mul.l	r7,r1
	mov.l	@(4,r9),r1
	sts	macl,r2
	mov	r1,r10
	add	r2,r10
	mov	r9,r1
	add	#20,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	mul.l	r6,r1
	sts	macl,r1
	cmp/pz	r1
	bt.s	.L_txt_1242
	mov.l	r0,@r14
	add	#7,r1
.L_txt_1242:
	shar	r1
	shar	r1
	shar	r1
	add	r1,r10
	mov.l	@(4,r11),r8
	add	#26,r9
	mov.l	r12,@-r15
	mov.w	@r9,r1
	extu.w	r1,r1
	mov.l	r1,@-r15
	mov.l	@(48,r8),r0
	mov	r10,r5
	mov.l	@r14,r6
	jsr	@r0
	mov	r11,r4
	mov	r0,r1
	mov	r1,r6
	mov	#33,r5
	mov.l	@(8,r8),r0
	jsr	@r0
	mov	r11,r4
	mov.l	@(4,r11),r2
	mov.w	@r13,r7
	mov.l	r12,@-r15
	mov.w	@r9,r1
	extu.w	r1,r1
	mov.l	r1,@-r15
	mov.l	@(40,r2),r0
	mov	r10,r5
	mov.l	@r14,r6
	jsr	@r0
	mov	r11,r4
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
	.short	0x0000	! raw: .word 0x0000
.L_pool_129C:
	.long	BrPixelmapFileSize
.L_pool_12A0:
	.long	BrPixelmapPixelSize
.L_pool_12A4:
	.long	__sdivsi3
_L_datafile_txt_12A8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_12FC,r0
	mov	#0,r5
	jsr	@r0
	mov	#2,r4
	mov	r0,r9
	mov.l	.L_pool_1300,r0
	jsr	@r0
	mov	r9,r4
	extu.w	r0,r7
	mov.l	r9,@(8,r8)
	mov	#3,r1
	mov	r14,r6
	mov.l	@(4,r8),r2
	mov	#0,r5
	mov.l	r1,@-r15
	mov.l	@(44,r2),r0
	jsr	@r0
	mov	r8,r4
	mov.l	r0,@(4,r9)
	mov	r9,r1
	add	#19,r1
	add	#4,r14
	mov.b	@r1,r0
	mov	r14,r15
	or	#2,r0
	mov.b	r0,@r1
	mov	#0,r1
	mov.l	r1,@(8,r8)
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_12FC:
	.long	DfTop
.L_pool_1300:
	.long	BrPixelmapFileSize
_L_datafile_txt_1304:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#34,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1320:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_1348,r0
	mov	#0,r5
	jsr	@r0
	mov	#2,r4
	mov	r0,r8
	mov.l	.L_pool_134C,r0
	mov	#0,r5
	jsr	@r0
	mov	#2,r4
	mov.l	r8,@(12,r0)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1348:
	.long	DfPop
.L_pool_134C:
	.long	DfTop
_L_datafile_txt_1350:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(12,r4),r15
	.short	0x4C49	! raw: .word 0x4c49
	mov.l	@(60,r5),r0
	mov.l	@(48,r4),r0
	ldc	r1,spc
	shll	r5
_L_datafile_txt_1364:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(8,r4),r15
	.short	0x4F55	! raw: .word 0x4f55
	.short	0x4E44	! raw: .word 0x4e44
	mov.l	@(60,r5),r3
	mac.w	@r4+,@r3+
	mov.l	@(8,r5),r2
	stc.l	spc,@-r5
	mov.l	@(0,r0),r4
_L_datafile_txt_137C:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(8,r4),r15
	.short	0x4F55	! raw: .word 0x4f55
	.short	0x4E44	! raw: .word 0x4e44
	mov.l	@(0,r0),r3
_L_datafile_txt_138C:
	mov.l	@(8,r4),r15
	mov.l	@(60,r5),r2
	stc.l	spc,@-r1
	mov.l	@(60,r4),r4
	mov.l	@(60,r5),r2
	mov.l	@(20,r4),r2
	mov.l	@(20,r4),r3
	mov.l	@(24,r5),r2
	.short	0x4544	! raw: .word 0x4544
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_13A0:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(12,r4),r15
	.short	0x414D	! raw: shld	r4,r1
	sts.l	fpul,@-r5
	shll	r1
_L_datafile_txt_13B0:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_13C0:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(52,r4),r15
	.short	0x4F44	! raw: .word 0x4f44
	.short	0x454C	! raw: shad	r4,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_13D0:
	sts.l	fpul,@-r2
	mov.l	@(4,r4),r15
	.short	0x4354	! raw: .word 0x4354
	sts.l	fpul,@-r15
	mov.l	@(56,r4),r15
	ldc	r15,spc
	shll	r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_13E0:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r2+
	mov.l	@(56,r4),r5
	.short	0x4449	! raw: .word 0x4449
	ldc.l	@r14+,spc
	mov.l	@(24,r4),r15
	stc.l	spc,@-r1
	stc.l	r5_bank,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_13FC:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r2+
	mov.l	@(56,r4),r5
	.short	0x4449	! raw: .word 0x4449
	ldc.l	@r14+,spc
	mov.l	@(20,r4),r15
	ldc.l	@r4+,spc
	stc.l	r5_bank,@-r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1418:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r2+
	mov.l	@(56,r4),r5
	.short	0x4449	! raw: .word 0x4449
	ldc.l	@r14+,spc
	mov.l	@(0,r5),r15
	.short	0x4F49	! raw: .word 0x4f49
	.short	0x4E54	! raw: .word 0x4e54
	mov.l	@(0,r0),r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1434:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	.short	0x4641	! raw: .word 0x4641
	.short	0x4345	! raw: .word 0x4345
	mov.l	@(0,r0),r3
_L_datafile_txt_1444:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	.short	0x4544	! raw: .word 0x4544
	.short	0x4745	! raw: .word 0x4745
	mov.l	@(0,r0),r3
_L_datafile_txt_1454:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
.L_pool_145A:
	.short	0x594C
	mac.w	@r5+,@r5+
	mov.l	@(60,r4),r0
	ldc	r9,spc
	mov.l	@(12,r5),r4
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1468:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	mac.w	@r4+,@r14+
	.short	0x4E45	! raw: .word 0x4e45
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1478:
	sts.l	fpul,@-r2
	mov.l	@(8,r5),r15
	mov.l	@(16,r5),r3
	mov.l	@(48,r4),r9
	mac.w	@r5+,@r5+
	.short	0x4445	! raw: .word 0x4445
	.short	0x4641	! raw: .word 0x4641
	mov.l	@(48,r4),r5
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_148C:
	add	#101,r2
	mov.b	@r6+,r14
	mov.l	@r7,r5
	mov.l	@(12,r7),r15
	add	#121,r4
	mov.w	@r6+,r12
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_149C:
	mov.l	@r7,r2
.L_pool_149E:
	.short	0x5F61
	mov.b	@r7+,r3
	mov.l	@r7,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_14A8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_14F0,r10
	mov	r11,r6
.L_pool_14BE:
	.short	0x5981
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#35,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_14F0:
	.long	_L_pmmem_dat_0644
_L_datafile_txt_14F4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_153C,r0
	mov	#0,r5
	jsr	@r0
	mov	#0,r4
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_1540,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov	r9,r2
	add	#40,r2
	mov	#6,r1
	mov.w	r1,@r2
	mov.l	.L_pool_1544,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#4,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_153C:
	.long	BrActorAllocate
.L_pool_1540:
	.long	_L_pmmem_dat_0644
.L_pool_1544:
	.long	DfPush
_L_datafile_txt_1548:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r8
	mov.l	@(4,r8),r9
	mov	r5,r10
	mov.l	@r10,r5
	mov.l	@(60,r9),r0
	jsr	@r0
	mov	r15,r14
	mov	r0,r1
	mov	r1,r6
	mov	#36,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov.l	@(4,r8),r1
	mov.l	@r10,r5
	mov.l	@(52,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1588:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_15C8,r3
	add	r3,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_15CC,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r9
	mov.l	@(4,r8),r1
	mov	r14,r5
	mov.l	@(56,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r1
	mov.l	.L_pool_15D0,r0
	jsr	@r0
	mov	r1,r4
	mov.l	r0,@(24,r9)
	mov.w	.L_pool_15CA,r3
	add	r3,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_15C8:
	.short	0xFF00
.L_pool_15CA:
	.short	0x0100
.L_pool_15CC:
	.long	DfTop
.L_pool_15D0:
	.long	BrModelFind
_L_datafile_txt_15D4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r8
	mov.l	@(4,r8),r9
	mov	r5,r10
	mov.l	@r10,r5
	mov.l	@(60,r9),r0
	jsr	@r0
	mov	r15,r14
	mov	r0,r1
	mov	r1,r6
	mov	#38,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov.l	@(4,r8),r1
	mov.l	@r10,r5
	mov.l	@(52,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1614:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_1654,r3
	add	r3,r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_1658,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r9
	mov.l	@(4,r8),r1
	mov	r14,r5
	mov.l	@(56,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r1
	mov.l	.L_pool_165C,r0
	jsr	@r0
	mov	r1,r4
	mov.l	r0,@(28,r9)
	mov.w	.L_pool_1656,r3
	add	r3,r14
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1654:
	.short	0xFF00
.L_pool_1656:
	.short	0x0100
.L_pool_1658:
	.long	DfTop
.L_pool_165C:
	.long	BrMaterialFind
_L_datafile_txt_1660:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#37,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_167C:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_16FC,r0
	mov	#0,r5
	jsr	@r0
	mov	#16,r4
	mov	r0,r8
	mov.l	.L_pool_1700,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r3
	mov	r8,r0
	mov.l	@r0+,r1
	mov.l	r1,@(40,r3)
	mov.l	@r0+,r1
	mov.l	r1,@(44,r3)
	mov.l	@r0+,r1
	mov.l	r1,@(48,r3)
	mov.l	@r0+,r1
	mov.l	r1,@(52,r3)
	mov.l	@r0+,r1
	mov	r3,r2
	mov.l	r1,@(56,r3)
	mov.l	@r0+,r1
	add	#64,r2
	mov.l	r1,@(60,r3)
	mov.l	@r0+,r1
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0+,r1
	add	#68,r2
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0+,r1
	add	#72,r2
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0+,r1
	add	#76,r2
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0+,r1
	add	#80,r2
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0+,r1
	add	#84,r2
	mov.l	r1,@r2
	mov	r3,r2
	mov.l	@r0,r1
	add	#88,r2
	mov.l	r1,@r2
	mov.l	.L_pool_1704,r1
	jsr	@r1
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_16FC:
	.long	DfPop
.L_pool_1700:
	.long	DfTop
.L_pool_1704:
	.long	BrResFree
_L_datafile_txt_1708:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#39,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1724:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_1750,r0
	mov	#0,r5
	jsr	@r0
	mov	#17,r4
	mov	r0,r8
	mov.l	.L_pool_1754,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r1
	add	#92,r1
	mov.l	r8,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1750:
	.long	DfPop
.L_pool_1754:
	.long	DfTop
_L_datafile_txt_1758:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#40,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1774:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_17A0,r0
	mov	#0,r5
	jsr	@r0
	mov	#18,r4
	mov	r0,r8
	mov.l	.L_pool_17A4,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r1
	add	#92,r1
	mov.l	r8,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_17A0:
	.long	DfPop
.L_pool_17A4:
	.long	DfTop
_L_datafile_txt_17A8:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#41,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_17C4:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_17F0,r0
	mov	#0,r5
	jsr	@r0
	mov	#19,r4
	mov	r0,r8
	mov.l	.L_pool_17F4,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r1
	add	#92,r1
	mov.l	r8,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_17F0:
	.long	DfPop
.L_pool_17F4:
	.long	DfTop
_L_datafile_txt_17F8:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#55,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1814:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_1840,r0
	mov	#0,r5
	jsr	@r0
	mov	#20,r4
	mov	r0,r8
	mov.l	.L_pool_1844,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r1
	add	#92,r1
	mov.l	r8,@r1
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1840:
	.long	DfPop
.L_pool_1844:
	.long	DfTop
_L_datafile_txt_1848:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	@(4,r4),r1
	mov	#0,r6
	mov.l	@(8,r1),r0
	jsr	@r0
	mov	#42,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1864:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_1894,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r8
	mov.l	.L_pool_1898,r0
	mov	#0,r5
	jsr	@r0
	mov	#4,r4
	mov	r0,r1
	mov.l	.L_pool_189C,r0
	mov	r8,r5
	jsr	@r0
	mov	r1,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1894:
	.long	DfPop
.L_pool_1898:
	.long	DfTop
.L_pool_189C:
	.long	BrActorAdd
_L_datafile_txt_18A0:
	add	#46,r4
	mov.w	@r6,r13
	add	#46,r4
	neg	r5,r13
	dmuls.l	r5,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_18AC:
	add	#46,r4
	mov.w	@r6,r13
	add	#46,r4
	neg	r5,r13
	dmuls.l	r5,r2
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_18B8:
	add	#46,r4
	mov.w	@r6,r13
	add	#46,r4
	neg	r5,r13
	dmuls.l	r5,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_18C4:
	add	#46,r4
	mov.w	@r6,r13
	add	#46,r4
	neg	r5,r13
	dmuls.l	r5,r0
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_18D0:
	mov.l	@r7,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	exts.w	r6,r6
	add	#109,r2
	mov.l	@(52,r6),r15
	mov.b	@r7+,r1
	add	#105,r2
	add	#51,r8
	cmp/eq	r0,r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_18E8:
	add	#46,r4
	add	#117,r1
	mov.b	@r7+,r1
	mov.b	r7,@-r14
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_18F4:
	add	#46,r4
	add	#117,r1
	mov.b	@r7+,r1
	mov.w	r7,@r14
	div0s	r7,r14
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1900:
	add	#46,r4
	add	#117,r1
	mov.b	@r7+,r1
	mov.w	r7,@r14
	xor	r7,r14
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_190C:
	add	#46,r4
	add	#117,r1
	mov.b	@r7+,r1
	mov.w	r7,@r14
	and	r7,r14
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1918:
	add	#46,r4
	add	#117,r1
	mov.b	@r7+,r1
	mov.w	r7,@r14
	tst	r7,r14
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1924:
	mov.l	@r7,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	exts.w	r6,r6
	add	#109,r2
	mov.l	@(4,r7),r15
	add	#97,r5
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1938:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(40,r5),r9
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1948:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(40,r5),r9
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1958:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(40,r5),r8
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1968:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(40,r5),r8
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1978:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(36,r5),r8
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1988:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(36,r5),r8
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1998:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(36,r5),r10
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19A8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(36,r5),r10
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19B8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(32,r5),r10
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19C8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(32,r5),r10
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19D8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(32,r5),r9
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19E8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(32,r5),r9
	mov.l	@(8,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_19F8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(40,r5),r9
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A08:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(32,r5),r9
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A18:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(40,r5),r8
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A28:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(40,r5),r15
	mov.l	@(36,r5),r8
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A38:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(36,r5),r8
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A48:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(40,r5),r8
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A58:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(36,r5),r10
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A68:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(36,r5),r15
	mov.l	@(32,r5),r10
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A78:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(32,r5),r10
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A88:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(36,r5),r10
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1A98:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(32,r5),r9
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1AA8:
	sts.l	fpul,@-r2
	mov.l	@(20,r4),r15
	mov.l	@(48,r4),r5
	sts.l	fpul,@-r5
	mov.l	@(32,r5),r15
	mov.l	@(40,r5),r9
	mov.l	@(12,r5),r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1AB8:
	add	#46,r4
	mov.w	@r7+,r5
	mov.w	@r6+,r12
	add	#46,r2
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1AC4:
	add	#46,r4
	mov.w	@r7+,r5
	mov.w	@r6+,r12
	add	#46,r2
	exts.b	r2,r5
	mov.b	@r0,r3
_L_datafile_txt_1AD0:
	add	#46,r4
	mov.w	@r7+,r5
	mov.w	@r6+,r12
	add	#46,r2
	exts.b	r2,r5
	mov.b	@r0,r2
_L_datafile_txt_1ADC:
	add	#46,r4
	mov.w	@r7+,r5
	mov.w	@r6+,r12
	add	#46,r2
	exts.b	r2,r5
	mov.b	@r0,r1
_L_datafile_txt_1AE8:
	add	#46,r4
	mov.w	@r7+,r5
	mov.w	@r6+,r12
	add	#46,r2
	exts.b	r2,r5
	mov.l	@r7,r15
	mov.w	@r6+,r4
	add	#0,r2
_L_datafile_txt_1AF8:
	mov.l	@r7,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	exts.w	r6,r6
	add	#109,r2
	mov.l	@(20,r6),r15
	add	#108,r5
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1B0C:
	add	#46,r4
	exts.w	r6,r12
	neg	r6,r15
	mov.l	@(20,r7),r15
	add	#46,r0
	add	#0,r4
_L_datafile_txt_1B18:
	add	#46,r4
	exts.w	r6,r12
	neg	r6,r15
	mov.l	@(20,r7),r15
	add	#46,r0
	add	#112,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1B28:
	add	#46,r4
	exts.w	r6,r12
	neg	r6,r15
	mov.l	@(20,r7),r15
	add	#46,r0
	exts.w	r6,r12
	neg	r6,r15
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1B38:
	mov.l	@r7,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	exts.w	r6,r6
	add	#109,r2
	mov.l	@(48,r6),r15
	exts.w	r6,r15
	exts.w	r5,r11
	add	#112,r5
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1B50:
	add	#46,r4
	add	#114,r4
	exts.b	r6,r1
	add	#108,r3
	mov.b	@r7+,r1
	exts.b	r2,r5
	add	#0,r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1B60:
	mov.l	@r7,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	exts.w	r6,r6
	add	#109,r2
	mov.l	@(16,r7),r15
	add	#97,r2
	mov	r7,r14
	mov.w	@r6,r12
	add	#105,r4
	exts.b	r6,r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1B7C:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r11
	mov.w	@r11,r1
	mov.l	.L_pool_1BE0,r2
	extu.w	r1,r1
	shll2	r1
	add	r1,r1
	mov	r1,r10
	add	r2,r10
	mov.l	@(4,r10),r5
	tst	r5,r5
	bt.s	.L_txt_1BC0
	mov	r4,r9
	mov.l	@(4,r9),r8
	mov.l	@(36,r8),r0
	jsr	@r0
	mov	r11,r6
	mov	r0,r1
	mov.l	@r10,r5
	mov	r1,r6
	mov.l	@(8,r8),r0
	jsr	@r0
	mov	r9,r4
	mov.l	@(4,r9),r1
	mov.l	@(4,r10),r5
	mov	r11,r6
	bra	.L_txt_1BC8
	mov.l	@(28,r1),r0
.L_txt_1BC0:
	mov.l	@(4,r9),r1
	mov.l	@r10,r5
	mov	#0,r6
	mov.l	@(8,r1),r0
.L_txt_1BC8:
	jsr	@r0
	mov	r9,r4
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
.L_pool_1BE0:
	.long	_L_pmmem_dat_088C
_L_datafile_txt_1BE4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r10
	mov	#0,r8
	mov	#6,r3
	mov.l	.L_pool_1C54,r11
	mov	r11,r2
.L_txt_1BFC:
	mov.l	@r2,r1
	cmp/eq	r5,r1
	bt	.L_txt_1C0A
	add	#1,r8
	cmp/hi	r3,r8
	bf.s	.L_txt_1BFC
	add	#8,r2
.L_txt_1C0A:
	mov.l	.L_pool_1C58,r1
	mov.l	.L_pool_1C5C,r0
	mov	#19,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#52,r5
	mov	r0,r9
	mov.w	r8,@r9
	mov.l	r9,@(8,r10)
	mov	r8,r1
	shll2	r1
	add	r1,r1
	add	r11,r1
	mov.l	@(4,r1),r5
	tst	r5,r5
	bt	.L_txt_1C34
	mov.l	@(4,r10),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r10,r4
.L_txt_1C34:
	mov	#0,r1
	mov.l	r1,@(8,r10)
	mov.l	.L_pool_1C60,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#16,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1C54:
	.long	_L_pmmem_dat_088C
.L_pool_1C58:
	.long	_L_brbegin_bss_0AC4
.L_pool_1C5C:
	.long	BrResAllocate
.L_pool_1C60:
	.long	DfPush
_L_datafile_txt_1C64:
	mov.w	@r6,r13
	add	#0,r8
_L_datafile_txt_1C68:
	swap.w	r6,r13
	mov.b	@r0,r14
_L_datafile_txt_1C6C:
	mov.l	@r7,r2
	mov.l	@(8,r6),r15
	mov.w	@r7+,r15
	mov.b	@r6+,r14
	add	#51,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1C78:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_1CC0,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#50,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1CC0:
	.long	_L_pmmem_dat_08E4
FopRead_BOUNDS:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_1D08,r1
	mov.l	.L_pool_1D0C,r0
	mov	#15,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#24,r5
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_1D10,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_1D14,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#19,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1D08:
	.long	_L_brbegin_bss_0AC4
.L_pool_1D0C:
	.long	BrResAllocate
.L_pool_1D10:
	.long	_L_pmmem_dat_08E4
.L_pool_1D14:
	.long	DfPush
_L_datafile_txt_1D18:
	mov.w	@r7,r5
	mov.b	@r0,r14
_L_datafile_txt_1D1C:
	mov.l	@r7,r2
	mov.l	@(0,r7),r15
	mov.w	@r6,r12
	mov.w	@r6+,r14
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1D28:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_1D70,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#56,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1D70:
	.long	_L_pmmem_dat_0904
_L_datafile_txt_1D74:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_1DB8,r1
	mov.l	.L_pool_1DBC,r0
	mov	#16,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#16,r5
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_1DC0,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_1DC4,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#20,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1DB8:
	.long	_L_brbegin_bss_0AC4
.L_pool_1DBC:
	.long	BrResAllocate
.L_pool_1DC0:
	.long	_L_pmmem_dat_0904
.L_pool_1DC4:
	.long	DfPush
_L_datafile_txt_1DC8:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(24,r5),r15
	.short	0x4945	! raw: .word 0x4945
	mov.l	@(48,r7),r7
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(12,r5),r15
	mov.l	@(60,r4),r0
	mov.l	@(0,r0),r4
_L_datafile_txt_1DE4:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(24,r5),r15
	.short	0x4945	! raw: .word 0x4945
	mov.l	@(48,r7),r7
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(16,r4),r15
	sts.l	fpul,@-r9
	stc.l	spc,@-r5
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E04:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(24,r5),r15
	.short	0x4945	! raw: .word 0x4945
	mov.l	@(48,r7),r7
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(0,r5),r15
	.short	0x4F49	! raw: .word 0x4f49
	.short	0x4E54	! raw: .word 0x4e54
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1E24:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(12,r5),r15
	mov.l	@(60,r4),r0
	mov.l	@(0,r0),r4
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E34:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(16,r4),r15
	sts.l	fpul,@-r9
	stc.l	spc,@-r5
	mov.l	@(0,r0),r4
_L_datafile_txt_1E44:
	sts.l	fpul,@-r2
	mov.l	@(48,r4),r15
	ldc.l	@r9+,spc
	.short	0x4854	! raw: .word 0x4854
	mov.l	@(0,r5),r15
	.short	0x4F49	! raw: .word 0x4f49
	.short	0x4E54	! raw: .word 0x4e54
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E54:
	exts.w	r6,r3
	mov.w	@r6+,r14
	mov.l	@(60,r6),r15
	add	#116,r5
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E60:
	exts.w	r6,r3
	mov.w	@r6+,r14
	mov.l	@(36,r6),r15
	exts.b	r6,r14
	mov.l	@r7,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E6C:
	mov.b	@r7+,r1
	add	#101,r4
	mov.w	@r7+,r14
	mov.b	@r7+,r1
	exts.w	r6,r9
	exts.w	r5,r14
	add	#0,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E7C:
	mov.b	@r7+,r1
	add	#101,r4
	mov.w	@r7+,r14
	mov.b	@r7+,r1
	exts.w	r6,r9
	exts.w	r5,r14
	mov.b	@r0,r12
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E8C:
	mov.b	@r7+,r1
	add	#101,r4
	mov.w	@r7+,r14
	mov.b	@r7+,r1
	exts.w	r6,r9
	exts.w	r5,r14
	mov.b	@r0,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1E9C:
	mov.l	@r7,r2
	mov.l	@(48,r6),r15
	not	r6,r9
	mov.b	@r7+,r8
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1EA8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_1EF0,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#51,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1EF0:
	.long	_L_pmmem_dat_09CC
_L_datafile_txt_1EF4:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_1F38,r1
	mov.l	.L_pool_1F3C,r0
	mov	#13,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#28,r5
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_1F40,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_1F44,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#17,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1F38:
	.long	_L_brbegin_bss_0AC4
.L_pool_1F3C:
	.long	BrResAllocate
.L_pool_1F40:
	.long	_L_pmmem_dat_09CC
.L_pool_1F44:
	.long	DfPush
_L_datafile_txt_1F48:
	sts.l	fpul,@-r2
	mov.l	@(12,r4),r15
	.short	0x414D	! raw: shld	r4,r1
	sts.l	fpul,@-r5
	mac.w	@r5+,@r1+
	mov.l	@(20,r4),r0
	mov.l	@(12,r5),r2
	mov.l	@(20,r4),r0
	.short	0x4354	! raw: .word 0x4354
	lds.l	@r9+,fpul
	shll	r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1F60:
	sts.l	fpul,@-r2
	mov.l	@(12,r4),r15
	.short	0x414D	! raw: shld	r4,r1
	sts.l	fpul,@-r5
	mac.w	@r5+,@r1+
	mov.l	@(4,r4),r0
	mov.l	@(4,r4),r2
	.short	0x4C4C	! raw: shad	r4,r12
	.short	0x454C	! raw: shad	r4,r5
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1F74:
	mov	r7,r1
	add	#101,r0
	mov.b	@r7+,r3
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1F7C:
	add	#111,r9
	exts.w	r5,r14
	add	#0,r10
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1F84:
	swap.w	r6,r8
	add	#104,r4
	mov.l	@r7,r5
	mov.l	@(40,r7),r15
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
	.short	0x0000	! raw: sin entrada en .dis (datos embebidos)
_L_datafile_txt_1F90:
	swap.w	r6,r6
	extu.b	r6,r5
	exts.w	r5,r4
	mov.l	@r6+,r15
	mov.l	@(24,r7),r15
	mov.w	@r6+,r9
	add	#0,r7
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1FA0:
	mov.l	@r7,r2
	mov.l	@(12,r6),r15
	extu.w	r6,r1
	mov.l	@r7,r5
	mov.b	@r0,r1
	.short	0x0000	! raw: .word 0x0000
_L_datafile_txt_1FAC:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r11
	mov.l	.L_pool_1FF4,r10
	mov	r11,r6
	mov.l	@(4,r8),r9
	mov.l	@(36,r9),r0
	jsr	@r0
	mov	r10,r5
	mov	r0,r1
	mov	r1,r6
	mov	#52,r5
	mov.l	@(8,r9),r0
	jsr	@r0
	mov	r8,r4
	mov	r11,r6
	mov.l	@(4,r8),r1
	mov	r10,r5
	mov.l	@(28,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_1FF4:
	.long	_L_pmmem_dat_0A54
_L_datafile_txt_1FF8:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_203C,r1
	mov.l	.L_pool_2040,r0
	mov	#14,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#32,r5
	mov	r0,r9
	mov.l	r9,@(8,r8)
	mov.l	.L_pool_2044,r5
	mov.l	@(4,r8),r1
	mov	r9,r6
	mov.l	@(32,r1),r0
	jsr	@r0
	mov	r8,r4
	mov	#0,r1
	mov.l	r1,@(8,r8)
	mov.l	.L_pool_2048,r1
	mov	#1,r6
	mov	r9,r5
	jsr	@r1
	mov	#18,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_203C:
	.long	_L_brbegin_bss_0AC4
.L_pool_2040:
	.long	BrResAllocate
.L_pool_2044:
	.long	_L_pmmem_dat_0A54
.L_pool_2048:
	.long	DfPush

	.section .rodata
	.align 2
_L_datafile_rod_0000:
	.byte	0x00
	.byte	0x00
	.byte	0xF5
	.byte	0xFC
	.byte	0x00
	.byte	0x00
	.byte	0xF6
	.byte	0xBE
	.byte	0x00
	.byte	0x00
	.byte	0xF7
	.byte	0x80

	.section .data
	.align 2
BrNullFilesystem:
	.long	_L_brbegin_txt_0228
	.long	_L_brbegin_txt_01D4
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
	.long	_L_brbegin_txt_0204
_BrDefaultFilesystem:
	.long	BrNullFilesystem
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
	.byte	0x73
	.byte	0x68
	.byte	0x32
	.byte	0x2E
	.byte	0x73
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x31
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x39
	.byte	0x39
	.byte	0x35
	.byte	0x2F
	.byte	0x30
	.byte	0x39
	.byte	0x2F
	.byte	0x32
	.byte	0x38
	.byte	0x20
	.byte	0x31
	.byte	0x38
	.byte	0x3A
	.byte	0x30
	.byte	0x33
	.byte	0x3A
	.byte	0x30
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
	.byte	0x00
	.byte	0x00
_L_datafile_dat_0070:
	.byte	0x00
	.byte	0x00
	.byte	0x03
	.byte	0x24
	.byte	0x06
	.byte	0x47
	.byte	0x09
	.byte	0x6A
	.byte	0x0C
	.byte	0x8B
	.byte	0x0F
	.byte	0xAB
	.byte	0x12
	.byte	0xC7
	.byte	0x15
	.byte	0xE1
	.byte	0x18
	.byte	0xF8
	.byte	0x1C
	.byte	0x0B
	.byte	0x1F
	.byte	0x19
	.byte	0x22
	.byte	0x23
	.byte	0x25
	.byte	0x27
	.byte	0x28
	.byte	0x26
	.byte	0x2B
	.byte	0x1E
	.byte	0x2E
	.byte	0x10
	.byte	0x30
	.byte	0xFB
	.byte	0x33
	.byte	0xDE
	.byte	0x36
	.byte	0xB9
	.byte	0x39
	.byte	0x8C
	.byte	0x3C
	.byte	0x56
	.byte	0x3F
	.byte	0x16
	.byte	0x41
	.byte	0xCD
	.byte	0x44
	.byte	0x7A
	.byte	0x47
	.byte	0x1C
	.byte	0x49
	.byte	0xB3
	.byte	0x4C
	.byte	0x3F
	.byte	0x4E
	.byte	0xBF
	.byte	0x51
	.byte	0x33
	.byte	0x53
	.byte	0x9A
	.byte	0x55
	.byte	0xF4
	.byte	0x58
	.byte	0x42
	.byte	0x5A
	.byte	0x81
	.byte	0x5C
	.byte	0xB3
	.byte	0x5E
	.byte	0xD6
	.byte	0x60
	.byte	0xEB
	.byte	0x62
	.byte	0xF1
	.byte	0x64
	.byte	0xE7
	.byte	0x66
	.byte	0xCE
	.byte	0x68
	.byte	0xA5
	.byte	0x6A
	.byte	0x6C
	.byte	0x6C
	.byte	0x23
	.byte	0x6D
	.byte	0xC9
	.byte	0x6F
	.byte	0x5E
	.byte	0x70
	.byte	0xE1
	.byte	0x72
	.byte	0x54
	.byte	0x73
	.byte	0xB5
	.byte	0x75
	.byte	0x03
	.byte	0x76
	.byte	0x40
	.byte	0x77
	.byte	0x6B
	.byte	0x78
	.byte	0x83
	.byte	0x79
	.byte	0x89
	.byte	0x7A
	.byte	0x7C
	.byte	0x7B
	.byte	0x5C
	.byte	0x7C
	.byte	0x29
	.byte	0x7C
	.byte	0xE2
	.byte	0x7D
	.byte	0x89
	.byte	0x7E
	.byte	0x1C
	.byte	0x7E
	.byte	0x9C
	.byte	0x7F
	.byte	0x08
	.byte	0x7F
	.byte	0x61
	.byte	0x7F
	.byte	0xA6
	.byte	0x7F
	.byte	0xD7
	.byte	0x7F
	.byte	0xF5
_L_datafile_dat_00F0:
	.byte	0x7F
	.byte	0xFF
	.byte	0x7F
	.byte	0xF5
	.byte	0x7F
	.byte	0xD7
	.byte	0x7F
	.byte	0xA6
	.byte	0x7F
	.byte	0x61
	.byte	0x7F
	.byte	0x08
	.byte	0x7E
	.byte	0x9C
	.byte	0x7E
	.byte	0x1C
	.byte	0x7D
	.byte	0x89
	.byte	0x7C
	.byte	0xE2
	.byte	0x7C
	.byte	0x29
	.byte	0x7B
	.byte	0x5C
	.byte	0x7A
	.byte	0x7C
	.byte	0x79
	.byte	0x89
	.byte	0x78
	.byte	0x83
	.byte	0x77
	.byte	0x6B
	.byte	0x76
	.byte	0x40
	.byte	0x75
	.byte	0x03
	.byte	0x73
	.byte	0xB5
	.byte	0x72
	.byte	0x54
	.byte	0x70
	.byte	0xE1
	.byte	0x6F
	.byte	0x5E
	.byte	0x6D
	.byte	0xC9
	.byte	0x6C
	.byte	0x23
	.byte	0x6A
	.byte	0x6C
	.byte	0x68
	.byte	0xA5
	.byte	0x66
	.byte	0xCE
	.byte	0x64
	.byte	0xE7
	.byte	0x62
	.byte	0xF1
	.byte	0x60
	.byte	0xEB
	.byte	0x5E
	.byte	0xD6
	.byte	0x5C
	.byte	0xB3
	.byte	0x5A
	.byte	0x81
	.byte	0x58
	.byte	0x42
	.byte	0x55
	.byte	0xF4
	.byte	0x53
	.byte	0x9A
	.byte	0x51
	.byte	0x33
	.byte	0x4E
	.byte	0xBF
	.byte	0x4C
	.byte	0x3F
	.byte	0x49
	.byte	0xB3
	.byte	0x47
	.byte	0x1C
	.byte	0x44
	.byte	0x7A
	.byte	0x41
	.byte	0xCD
	.byte	0x3F
	.byte	0x16
	.byte	0x3C
	.byte	0x56
	.byte	0x39
	.byte	0x8C
	.byte	0x36
	.byte	0xB9
	.byte	0x33
	.byte	0xDE
	.byte	0x30
	.byte	0xFB
	.byte	0x2E
	.byte	0x10
	.byte	0x2B
	.byte	0x1E
	.byte	0x28
	.byte	0x26
	.byte	0x25
	.byte	0x27
	.byte	0x22
	.byte	0x23
	.byte	0x1F
	.byte	0x19
	.byte	0x1C
	.byte	0x0B
	.byte	0x18
	.byte	0xF8
	.byte	0x15
	.byte	0xE1
	.byte	0x12
	.byte	0xC7
	.byte	0x0F
	.byte	0xAB
	.byte	0x0C
	.byte	0x8B
	.byte	0x09
	.byte	0x6A
	.byte	0x06
	.byte	0x47
	.byte	0x03
	.byte	0x24
	.byte	0x00
	.byte	0x00
	.byte	0xFC
	.byte	0xDC
	.byte	0xF9
	.byte	0xB9
	.byte	0xF6
	.byte	0x96
	.byte	0xF3
	.byte	0x75
	.byte	0xF0
	.byte	0x55
	.byte	0xED
	.byte	0x39
	.byte	0xEA
	.byte	0x1F
	.byte	0xE7
	.byte	0x08
	.byte	0xE3
	.byte	0xF5
	.byte	0xE0
	.byte	0xE7
	.byte	0xDD
	.byte	0xDD
	.byte	0xDA
	.byte	0xD9
	.byte	0xD7
	.byte	0xDA
	.byte	0xD4
	.byte	0xE2
	.byte	0xD1
	.byte	0xF0
	.byte	0xCF
	.byte	0x05
	.byte	0xCC
	.byte	0x22
	.byte	0xC9
	.byte	0x47
	.byte	0xC6
	.byte	0x74
	.byte	0xC3
	.byte	0xAA
	.byte	0xC0
	.byte	0xEA
	.byte	0xBE
	.byte	0x33
	.byte	0xBB
	.byte	0x86
	.byte	0xB8
	.byte	0xE4
	.byte	0xB6
	.byte	0x4D
	.byte	0xB3
	.byte	0xC1
	.byte	0xB1
	.byte	0x41
	.byte	0xAE
	.byte	0xCD
	.byte	0xAC
	.byte	0x66
	.byte	0xAA
	.byte	0x0C
	.byte	0xA7
	.byte	0xBE
	.byte	0xA5
	.byte	0x7F
	.byte	0xA3
	.byte	0x4D
	.byte	0xA1
	.byte	0x2A
	.byte	0x9F
	.byte	0x15
	.byte	0x9D
	.byte	0x0F
	.byte	0x9B
	.byte	0x19
	.byte	0x99
	.byte	0x32
	.byte	0x97
	.byte	0x5B
	.byte	0x95
	.byte	0x94
	.byte	0x93
	.byte	0xDD
	.byte	0x92
	.byte	0x37
	.byte	0x90
	.byte	0xA2
	.byte	0x8F
	.byte	0x1F
	.byte	0x8D
	.byte	0xAC
	.byte	0x8C
	.byte	0x4B
	.byte	0x8A
	.byte	0xFD
	.byte	0x89
	.byte	0xC0
	.byte	0x88
	.byte	0x95
	.byte	0x87
	.byte	0x7D
	.byte	0x86
	.byte	0x77
	.byte	0x85
	.byte	0x84
	.byte	0x84
	.byte	0xA4
	.byte	0x83
	.byte	0xD7
	.byte	0x83
	.byte	0x1E
	.byte	0x82
	.byte	0x77
	.byte	0x81
	.byte	0xE4
	.byte	0x81
	.byte	0x64
	.byte	0x80
	.byte	0xF8
	.byte	0x80
	.byte	0x9F
	.byte	0x80
	.byte	0x5A
	.byte	0x80
	.byte	0x29
	.byte	0x80
	.byte	0x0B
	.byte	0x80
	.byte	0x01
	.byte	0x80
	.byte	0x0B
	.byte	0x80
	.byte	0x29
	.byte	0x80
	.byte	0x5A
	.byte	0x80
	.byte	0x9F
	.byte	0x80
	.byte	0xF8
	.byte	0x81
	.byte	0x64
	.byte	0x81
	.byte	0xE4
	.byte	0x82
	.byte	0x77
	.byte	0x83
	.byte	0x1E
	.byte	0x83
	.byte	0xD7
	.byte	0x84
	.byte	0xA4
	.byte	0x85
	.byte	0x84
	.byte	0x86
	.byte	0x77
	.byte	0x87
	.byte	0x7D
	.byte	0x88
	.byte	0x95
	.byte	0x89
	.byte	0xC0
	.byte	0x8A
	.byte	0xFD
	.byte	0x8C
	.byte	0x4B
	.byte	0x8D
	.byte	0xAC
	.byte	0x8F
	.byte	0x1F
	.byte	0x90
	.byte	0xA2
	.byte	0x92
	.byte	0x37
	.byte	0x93
	.byte	0xDD
	.byte	0x95
	.byte	0x94
	.byte	0x97
	.byte	0x5B
	.byte	0x99
	.byte	0x32
	.byte	0x9B
	.byte	0x19
	.byte	0x9D
	.byte	0x0F
	.byte	0x9F
	.byte	0x15
	.byte	0xA1
	.byte	0x2A
	.byte	0xA3
	.byte	0x4D
	.byte	0xA5
	.byte	0x7F
	.byte	0xA7
	.byte	0xBE
	.byte	0xAA
	.byte	0x0C
	.byte	0xAC
	.byte	0x66
	.byte	0xAE
	.byte	0xCD
	.byte	0xB1
	.byte	0x41
	.byte	0xB3
	.byte	0xC1
	.byte	0xB6
	.byte	0x4D
	.byte	0xB8
	.byte	0xE4
	.byte	0xBB
	.byte	0x86
	.byte	0xBE
	.byte	0x33
	.byte	0xC0
	.byte	0xEA
	.byte	0xC3
	.byte	0xAA
	.byte	0xC6
	.byte	0x74
	.byte	0xC9
	.byte	0x47
	.byte	0xCC
	.byte	0x22
	.byte	0xCF
	.byte	0x05
	.byte	0xD1
	.byte	0xF0
	.byte	0xD4
	.byte	0xE2
	.byte	0xD7
	.byte	0xDA
	.byte	0xDA
	.byte	0xD9
	.byte	0xDD
	.byte	0xDD
	.byte	0xE0
	.byte	0xE7
	.byte	0xE3
	.byte	0xF5
	.byte	0xE7
	.byte	0x08
	.byte	0xEA
	.byte	0x1F
	.byte	0xED
	.byte	0x39
	.byte	0xF0
	.byte	0x55
	.byte	0xF3
	.byte	0x75
	.byte	0xF6
	.byte	0x96
	.byte	0xF9
	.byte	0xB9
	.byte	0xFC
	.byte	0xDC
	.byte	0x00
	.byte	0x00
	.byte	0x03
	.byte	0x24
	.byte	0x06
	.byte	0x47
	.byte	0x09
	.byte	0x6A
	.byte	0x0C
	.byte	0x8B
	.byte	0x0F
	.byte	0xAB
	.byte	0x12
	.byte	0xC7
	.byte	0x15
	.byte	0xE1
	.byte	0x18
	.byte	0xF8
	.byte	0x1C
	.byte	0x0B
	.byte	0x1F
	.byte	0x19
	.byte	0x22
	.byte	0x23
	.byte	0x25
	.byte	0x27
	.byte	0x28
	.byte	0x26
	.byte	0x2B
	.byte	0x1E
	.byte	0x2E
	.byte	0x10
	.byte	0x30
	.byte	0xFB
	.byte	0x33
	.byte	0xDE
	.byte	0x36
	.byte	0xB9
	.byte	0x39
	.byte	0x8C
	.byte	0x3C
	.byte	0x56
	.byte	0x3F
	.byte	0x16
	.byte	0x41
	.byte	0xCD
	.byte	0x44
	.byte	0x7A
	.byte	0x47
	.byte	0x1C
	.byte	0x49
	.byte	0xB3
	.byte	0x4C
	.byte	0x3F
	.byte	0x4E
	.byte	0xBF
	.byte	0x51
	.byte	0x33
	.byte	0x53
	.byte	0x9A
	.byte	0x55
	.byte	0xF4
	.byte	0x58
	.byte	0x42
	.byte	0x5A
	.byte	0x81
	.byte	0x5C
	.byte	0xB3
	.byte	0x5E
	.byte	0xD6
	.byte	0x60
	.byte	0xEB
	.byte	0x62
	.byte	0xF1
	.byte	0x64
	.byte	0xE7
	.byte	0x66
	.byte	0xCE
	.byte	0x68
	.byte	0xA5
	.byte	0x6A
	.byte	0x6C
	.byte	0x6C
	.byte	0x23
	.byte	0x6D
	.byte	0xC9
	.byte	0x6F
	.byte	0x5E
	.byte	0x70
	.byte	0xE1
	.byte	0x72
	.byte	0x54
	.byte	0x73
	.byte	0xB5
	.byte	0x75
	.byte	0x03
	.byte	0x76
	.byte	0x40
	.byte	0x77
	.byte	0x6B
	.byte	0x78
	.byte	0x83
	.byte	0x79
	.byte	0x89
	.byte	0x7A
	.byte	0x7C
	.byte	0x7B
	.byte	0x5C
	.byte	0x7C
	.byte	0x29
	.byte	0x7C
	.byte	0xE2
	.byte	0x7D
	.byte	0x89
	.byte	0x7E
	.byte	0x1C
	.byte	0x7E
	.byte	0x9C
	.byte	0x7F
	.byte	0x08
	.byte	0x7F
	.byte	0x61
	.byte	0x7F
	.byte	0xA6
	.byte	0x7F
	.byte	0xD7
	.byte	0x7F
	.byte	0xF5
	.byte	0x7F
	.byte	0xFF
	.byte	0x7F
	.byte	0xFF
_L_datafile_dat_02F4:
	.byte	0xC0
	.byte	0x01
	.byte	0xC5
	.byte	0x19
	.byte	0xC7
	.byte	0x37
	.byte	0xC8
	.byte	0xD7
	.byte	0xCA
	.byte	0x37
	.byte	0xCB
	.byte	0x6D
	.byte	0xCC
	.byte	0x87
	.byte	0xCD
	.byte	0x8A
	.byte	0xCE
	.byte	0x7C
	.byte	0xCF
	.byte	0x5F
	.byte	0xD0
	.byte	0x37
	.byte	0xD1
	.byte	0x04
	.byte	0xD1
	.byte	0xC9
	.byte	0xD2
	.byte	0x86
	.byte	0xD3
	.byte	0x3C
	.byte	0xD3
	.byte	0xED
	.byte	0xD4
	.byte	0x98
	.byte	0xD5
	.byte	0x3E
	.byte	0xD5
	.byte	0xDF
	.byte	0xD6
	.byte	0x7C
	.byte	0xD7
	.byte	0x16
	.byte	0xD7
	.byte	0xAC
	.byte	0xD8
	.byte	0x3F
	.byte	0xD8
	.byte	0xCF
	.byte	0xD9
	.byte	0x5C
	.byte	0xD9
	.byte	0xE7
	.byte	0xDA
	.byte	0x6F
	.byte	0xDA
	.byte	0xF4
	.byte	0xDB
	.byte	0x78
	.byte	0xDB
	.byte	0xF9
	.byte	0xDC
	.byte	0x79
	.byte	0xDC
	.byte	0xF7
	.byte	0xDD
	.byte	0x73
	.byte	0xDD
	.byte	0xED
	.byte	0xDE
	.byte	0x66
	.byte	0xDE
	.byte	0xDD
	.byte	0xDF
	.byte	0x53
	.byte	0xDF
	.byte	0xC8
	.byte	0xE0
	.byte	0x3B
	.byte	0xE0
	.byte	0xAD
	.byte	0xE1
	.byte	0x1E
	.byte	0xE1
	.byte	0x8D
	.byte	0xE1
	.byte	0xFC
	.byte	0xE2
	.byte	0x6A
	.byte	0xE2
	.byte	0xD6
	.byte	0xE3
	.byte	0x42
	.byte	0xE3
	.byte	0xAC
	.byte	0xE4
	.byte	0x16
	.byte	0xE4
	.byte	0x7F
	.byte	0xE4
	.byte	0xE7
	.byte	0xE5
	.byte	0x4E
	.byte	0xE5
	.byte	0xB4
	.byte	0xE6
	.byte	0x1A
	.byte	0xE6
	.byte	0x7F
	.byte	0xE6
	.byte	0xE3
	.byte	0xE7
	.byte	0x46
	.byte	0xE7
	.byte	0xA9
	.byte	0xE8
	.byte	0x0C
	.byte	0xE8
	.byte	0x6D
	.byte	0xE8
	.byte	0xCE
	.byte	0xE9
	.byte	0x2F
	.byte	0xE9
	.byte	0x8F
	.byte	0xE9
	.byte	0xEE
	.byte	0xEA
	.byte	0x4D
	.byte	0xEA
	.byte	0xAB
	.byte	0xEB
	.byte	0x09
	.byte	0xEB
	.byte	0x66
	.byte	0xEB
	.byte	0xC3
	.byte	0xEC
	.byte	0x20
	.byte	0xEC
	.byte	0x7C
	.byte	0xEC
	.byte	0xD7
	.byte	0xED
	.byte	0x33
	.byte	0xED
	.byte	0x8D
	.byte	0xED
	.byte	0xE8
	.byte	0xEE
	.byte	0x42
	.byte	0xEE
	.byte	0x9C
	.byte	0xEE
	.byte	0xF5
	.byte	0xEF
	.byte	0x4E
	.byte	0xEF
	.byte	0xA7
	.byte	0xEF
	.byte	0xFF
	.byte	0xF0
	.byte	0x57
	.byte	0xF0
	.byte	0xAF
	.byte	0xF1
	.byte	0x06
	.byte	0xF1
	.byte	0x5D
	.byte	0xF1
	.byte	0xB4
	.byte	0xF2
	.byte	0x0B
	.byte	0xF2
	.byte	0x61
	.byte	0xF2
	.byte	0xB8
	.byte	0xF3
	.byte	0x0D
	.byte	0xF3
	.byte	0x63
	.byte	0xF3
	.byte	0xB9
	.byte	0xF4
	.byte	0x0E
	.byte	0xF4
	.byte	0x63
	.byte	0xF4
	.byte	0xB8
	.byte	0xF5
	.byte	0x0C
	.byte	0xF5
	.byte	0x61
	.byte	0xF5
	.byte	0xB5
	.byte	0xF6
	.byte	0x09
	.byte	0xF6
	.byte	0x5D
	.byte	0xF6
	.byte	0xB1
	.byte	0xF7
	.byte	0x04
	.byte	0xF7
	.byte	0x58
	.byte	0xF7
	.byte	0xAB
	.byte	0xF7
	.byte	0xFE
	.byte	0xF8
	.byte	0x51
	.byte	0xF8
	.byte	0xA4
	.byte	0xF8
	.byte	0xF7
	.byte	0xF9
	.byte	0x49
	.byte	0xF9
	.byte	0x9C
	.byte	0xF9
	.byte	0xEE
	.byte	0xFA
	.byte	0x41
	.byte	0xFA
	.byte	0x93
	.byte	0xFA
	.byte	0xE5
	.byte	0xFB
	.byte	0x37
	.byte	0xFB
	.byte	0x89
	.byte	0xFB
	.byte	0xDB
	.byte	0xFC
	.byte	0x2D
	.byte	0xFC
	.byte	0x7F
	.byte	0xFC
	.byte	0xD1
	.byte	0xFD
	.byte	0x23
	.byte	0xFD
	.byte	0x74
	.byte	0xFD
	.byte	0xC6
	.byte	0xFE
	.byte	0x17
	.byte	0xFE
	.byte	0x69
	.byte	0xFE
	.byte	0xBA
	.byte	0xFF
	.byte	0x0C
	.byte	0xFF
	.byte	0x5E
	.byte	0xFF
	.byte	0xAF
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x51
	.byte	0x00
	.byte	0xA2
	.byte	0x00
	.byte	0xF4
	.byte	0x01
	.byte	0x46
	.byte	0x01
	.byte	0x97
	.byte	0x01
	.byte	0xE9
	.byte	0x02
	.byte	0x3A
	.byte	0x02
	.byte	0x8C
	.byte	0x02
	.byte	0xDD
	.byte	0x03
	.byte	0x2F
	.byte	0x03
	.byte	0x81
	.byte	0x03
	.byte	0xD3
	.byte	0x04
	.byte	0x25
	.byte	0x04
	.byte	0x77
	.byte	0x04
	.byte	0xC9
	.byte	0x05
	.byte	0x1B
	.byte	0x05
	.byte	0x6D
	.byte	0x05
	.byte	0xBF
	.byte	0x06
	.byte	0x12
	.byte	0x06
	.byte	0x64
	.byte	0x06
	.byte	0xB7
	.byte	0x07
	.byte	0x09
	.byte	0x07
	.byte	0x5C
	.byte	0x07
	.byte	0xAF
	.byte	0x08
	.byte	0x02
	.byte	0x08
	.byte	0x55
	.byte	0x08
	.byte	0xA8
	.byte	0x08
	.byte	0xFC
	.byte	0x09
	.byte	0x4F
	.byte	0x09
	.byte	0xA3
	.byte	0x09
	.byte	0xF7
	.byte	0x0A
	.byte	0x4B
	.byte	0x0A
	.byte	0x9F
	.byte	0x0A
	.byte	0xF4
	.byte	0x0B
	.byte	0x48
	.byte	0x0B
	.byte	0x9D
	.byte	0x0B
	.byte	0xF2
	.byte	0x0C
	.byte	0x47
	.byte	0x0C
	.byte	0x9D
	.byte	0x0C
	.byte	0xF3
	.byte	0x0D
	.byte	0x48
	.byte	0x0D
	.byte	0x9F
	.byte	0x0D
	.byte	0xF5
	.byte	0x0E
	.byte	0x4C
	.byte	0x0E
	.byte	0xA3
	.byte	0x0E
	.byte	0xFA
	.byte	0x0F
	.byte	0x51
	.byte	0x0F
	.byte	0xA9
	.byte	0x10
	.byte	0x01
	.byte	0x10
	.byte	0x59
	.byte	0x10
	.byte	0xB2
	.byte	0x11
	.byte	0x0B
	.byte	0x11
	.byte	0x64
	.byte	0x11
	.byte	0xBE
	.byte	0x12
	.byte	0x18
	.byte	0x12
	.byte	0x73
	.byte	0x12
	.byte	0xCD
	.byte	0x13
	.byte	0x29
	.byte	0x13
	.byte	0x84
	.byte	0x13
	.byte	0xE0
	.byte	0x14
	.byte	0x3D
	.byte	0x14
	.byte	0x9A
	.byte	0x14
	.byte	0xF7
	.byte	0x15
	.byte	0x55
	.byte	0x15
	.byte	0xB3
	.byte	0x16
	.byte	0x12
	.byte	0x16
	.byte	0x71
	.byte	0x16
	.byte	0xD1
	.byte	0x17
	.byte	0x32
	.byte	0x17
	.byte	0x93
	.byte	0x17
	.byte	0xF4
	.byte	0x18
	.byte	0x57
	.byte	0x18
	.byte	0xBA
	.byte	0x19
	.byte	0x1D
	.byte	0x19
	.byte	0x81
	.byte	0x19
	.byte	0xE6
	.byte	0x1A
	.byte	0x4C
	.byte	0x1A
	.byte	0xB2
	.byte	0x1B
	.byte	0x19
	.byte	0x1B
	.byte	0x81
	.byte	0x1B
	.byte	0xEA
	.byte	0x1C
	.byte	0x54
	.byte	0x1C
	.byte	0xBE
	.byte	0x1D
	.byte	0x2A
	.byte	0x1D
	.byte	0x96
	.byte	0x1E
	.byte	0x04
	.byte	0x1E
	.byte	0x73
	.byte	0x1E
	.byte	0xE2
	.byte	0x1F
	.byte	0x53
	.byte	0x1F
	.byte	0xC5
	.byte	0x20
	.byte	0x38
	.byte	0x20
	.byte	0xAD
	.byte	0x21
	.byte	0x23
	.byte	0x21
	.byte	0x9A
	.byte	0x22
	.byte	0x13
	.byte	0x22
	.byte	0x8D
	.byte	0x23
	.byte	0x09
	.byte	0x23
	.byte	0x87
	.byte	0x24
	.byte	0x07
	.byte	0x24
	.byte	0x88
	.byte	0x25
	.byte	0x0C
	.byte	0x25
	.byte	0x91
	.byte	0x26
	.byte	0x19
	.byte	0x26
	.byte	0xA4
	.byte	0x27
	.byte	0x31
	.byte	0x27
	.byte	0xC1
	.byte	0x28
	.byte	0x54
	.byte	0x28
	.byte	0xEA
	.byte	0x29
	.byte	0x84
	.byte	0x2A
	.byte	0x21
	.byte	0x2A
	.byte	0xC2
	.byte	0x2B
	.byte	0x68
	.byte	0x2C
	.byte	0x13
	.byte	0x2C
	.byte	0xC4
	.byte	0x2D
	.byte	0x7A
	.byte	0x2E
	.byte	0x37
	.byte	0x2E
	.byte	0xFC
	.byte	0x2F
	.byte	0xC9
	.byte	0x30
	.byte	0xA1
	.byte	0x31
	.byte	0x84
	.byte	0x32
	.byte	0x76
	.byte	0x33
	.byte	0x79
	.byte	0x34
	.byte	0x93
	.byte	0x35
	.byte	0xC9
	.byte	0x37
	.byte	0x29
	.byte	0x38
	.byte	0xC9
	.byte	0x3A
	.byte	0xE7
	.byte	0x40
	.byte	0x00
_L_datafile_dat_04F6:
	.byte	0x7F
	.byte	0xFF
	.byte	0x7A
	.byte	0xE7
	.byte	0x78
	.byte	0xC9
	.byte	0x77
	.byte	0x29
	.byte	0x75
	.byte	0xC9
	.byte	0x74
	.byte	0x93
	.byte	0x73
	.byte	0x79
	.byte	0x72
	.byte	0x76
	.byte	0x71
	.byte	0x84
	.byte	0x70
	.byte	0xA1
	.byte	0x6F
	.byte	0xC9
	.byte	0x6E
	.byte	0xFC
	.byte	0x6E
	.byte	0x37
	.byte	0x6D
	.byte	0x7A
	.byte	0x6C
	.byte	0xC4
	.byte	0x6C
	.byte	0x13
	.byte	0x6B
	.byte	0x68
	.byte	0x6A
	.byte	0xC2
	.byte	0x6A
	.byte	0x21
	.byte	0x69
	.byte	0x84
	.byte	0x68
	.byte	0xEA
	.byte	0x68
	.byte	0x54
	.byte	0x67
	.byte	0xC1
	.byte	0x67
	.byte	0x31
	.byte	0x66
	.byte	0xA4
	.byte	0x66
	.byte	0x19
	.byte	0x65
	.byte	0x91
	.byte	0x65
	.byte	0x0C
	.byte	0x64
	.byte	0x88
	.byte	0x64
	.byte	0x07
	.byte	0x63
	.byte	0x87
	.byte	0x63
	.byte	0x09
	.byte	0x62
	.byte	0x8D
	.byte	0x62
	.byte	0x13
	.byte	0x61
	.byte	0x9A
	.byte	0x61
	.byte	0x23
	.byte	0x60
	.byte	0xAD
	.byte	0x60
	.byte	0x38
	.byte	0x5F
	.byte	0xC5
	.byte	0x5F
	.byte	0x53
	.byte	0x5E
	.byte	0xE2
	.byte	0x5E
	.byte	0x73
	.byte	0x5E
	.byte	0x04
	.byte	0x5D
	.byte	0x96
	.byte	0x5D
	.byte	0x2A
	.byte	0x5C
	.byte	0xBE
	.byte	0x5C
	.byte	0x54
	.byte	0x5B
	.byte	0xEA
	.byte	0x5B
	.byte	0x81
	.byte	0x5B
	.byte	0x19
	.byte	0x5A
	.byte	0xB2
	.byte	0x5A
	.byte	0x4C
	.byte	0x59
	.byte	0xE6
	.byte	0x59
	.byte	0x81
	.byte	0x59
	.byte	0x1D
	.byte	0x58
	.byte	0xBA
	.byte	0x58
	.byte	0x57
	.byte	0x57
	.byte	0xF4
	.byte	0x57
	.byte	0x93
	.byte	0x57
	.byte	0x32
	.byte	0x56
	.byte	0xD1
	.byte	0x56
	.byte	0x71
	.byte	0x56
	.byte	0x12
	.byte	0x55
	.byte	0xB3
	.byte	0x55
	.byte	0x55
	.byte	0x54
	.byte	0xF7
	.byte	0x54
	.byte	0x9A
	.byte	0x54
	.byte	0x3D
	.byte	0x53
	.byte	0xE0
	.byte	0x53
	.byte	0x84
	.byte	0x53
	.byte	0x29
	.byte	0x52
	.byte	0xCD
	.byte	0x52
	.byte	0x73
	.byte	0x52
	.byte	0x18
	.byte	0x51
	.byte	0xBE
	.byte	0x51
	.byte	0x64
	.byte	0x51
	.byte	0x0B
	.byte	0x50
	.byte	0xB2
	.byte	0x50
	.byte	0x59
	.byte	0x50
	.byte	0x01
	.byte	0x4F
	.byte	0xA9
	.byte	0x4F
	.byte	0x51
	.byte	0x4E
	.byte	0xFA
	.byte	0x4E
	.byte	0xA3
	.byte	0x4E
	.byte	0x4C
	.byte	0x4D
	.byte	0xF5
	.byte	0x4D
	.byte	0x9F
	.byte	0x4D
	.byte	0x48
	.byte	0x4C
	.byte	0xF3
	.byte	0x4C
	.byte	0x9D
	.byte	0x4C
	.byte	0x47
	.byte	0x4B
	.byte	0xF2
	.byte	0x4B
	.byte	0x9D
	.byte	0x4B
	.byte	0x48
	.byte	0x4A
	.byte	0xF4
	.byte	0x4A
	.byte	0x9F
	.byte	0x4A
	.byte	0x4B
	.byte	0x49
	.byte	0xF7
	.byte	0x49
	.byte	0xA3
	.byte	0x49
	.byte	0x4F
	.byte	0x48
	.byte	0xFC
	.byte	0x48
	.byte	0xA8
	.byte	0x48
	.byte	0x55
	.byte	0x48
	.byte	0x02
	.byte	0x47
	.byte	0xAF
	.byte	0x47
	.byte	0x5C
	.byte	0x47
	.byte	0x09
	.byte	0x46
	.byte	0xB7
	.byte	0x46
	.byte	0x64
	.byte	0x46
	.byte	0x12
	.byte	0x45
	.byte	0xBF
	.byte	0x45
	.byte	0x6D
	.byte	0x45
	.byte	0x1B
	.byte	0x44
	.byte	0xC9
	.byte	0x44
	.byte	0x77
	.byte	0x44
	.byte	0x25
	.byte	0x43
	.byte	0xD3
	.byte	0x43
	.byte	0x81
	.byte	0x43
	.byte	0x2F
	.byte	0x42
	.byte	0xDD
	.byte	0x42
	.byte	0x8C
	.byte	0x42
	.byte	0x3A
	.byte	0x41
	.byte	0xE9
	.byte	0x41
	.byte	0x97
	.byte	0x41
	.byte	0x46
	.byte	0x40
	.byte	0xF4
	.byte	0x40
	.byte	0xA2
	.byte	0x40
	.byte	0x51
	.byte	0x3F
	.byte	0xFF
	.byte	0x3F
	.byte	0xAE
	.byte	0x3F
	.byte	0x5D
	.byte	0x3F
	.byte	0x0B
	.byte	0x3E
	.byte	0xB9
	.byte	0x3E
	.byte	0x68
	.byte	0x3E
	.byte	0x16
	.byte	0x3D
	.byte	0xC5
	.byte	0x3D
	.byte	0x73
	.byte	0x3D
	.byte	0x22
	.byte	0x3C
	.byte	0xD0
	.byte	0x3C
	.byte	0x7E
	.byte	0x3C
	.byte	0x2C
	.byte	0x3B
	.byte	0xDA
	.byte	0x3B
	.byte	0x88
	.byte	0x3B
	.byte	0x36
	.byte	0x3A
	.byte	0xE4
	.byte	0x3A
	.byte	0x92
	.byte	0x3A
	.byte	0x40
	.byte	0x39
	.byte	0xED
	.byte	0x39
	.byte	0x9B
	.byte	0x39
	.byte	0x48
	.byte	0x38
	.byte	0xF6
	.byte	0x38
	.byte	0xA3
	.byte	0x38
	.byte	0x50
	.byte	0x37
	.byte	0xFD
	.byte	0x37
	.byte	0xAA
	.byte	0x37
	.byte	0x57
	.byte	0x37
	.byte	0x03
	.byte	0x36
	.byte	0xB0
	.byte	0x36
	.byte	0x5C
	.byte	0x36
	.byte	0x08
	.byte	0x35
	.byte	0xB4
	.byte	0x35
	.byte	0x60
	.byte	0x35
	.byte	0x0B
	.byte	0x34
	.byte	0xB7
	.byte	0x34
	.byte	0x62
	.byte	0x34
	.byte	0x0D
	.byte	0x33
	.byte	0xB8
	.byte	0x33
	.byte	0x62
	.byte	0x33
	.byte	0x0C
	.byte	0x32
	.byte	0xB7
	.byte	0x32
	.byte	0x60
	.byte	0x32
	.byte	0x0A
	.byte	0x31
	.byte	0xB3
	.byte	0x31
	.byte	0x5C
	.byte	0x31
	.byte	0x05
	.byte	0x30
	.byte	0xAE
	.byte	0x30
	.byte	0x56
	.byte	0x2F
	.byte	0xFE
	.byte	0x2F
	.byte	0xA6
	.byte	0x2F
	.byte	0x4D
	.byte	0x2E
	.byte	0xF4
	.byte	0x2E
	.byte	0x9B
	.byte	0x2E
	.byte	0x41
	.byte	0x2D
	.byte	0xE7
	.byte	0x2D
	.byte	0x8C
	.byte	0x2D
	.byte	0x32
	.byte	0x2C
	.byte	0xD6
	.byte	0x2C
	.byte	0x7B
	.byte	0x2C
	.byte	0x1F
	.byte	0x2B
	.byte	0xC2
	.byte	0x2B
	.byte	0x65
	.byte	0x2B
	.byte	0x08
	.byte	0x2A
	.byte	0xAA
	.byte	0x2A
	.byte	0x4C
	.byte	0x29
	.byte	0xED
	.byte	0x29
	.byte	0x8E
	.byte	0x29
	.byte	0x2E
	.byte	0x28
	.byte	0xCD
	.byte	0x28
	.byte	0x6C
	.byte	0x28
	.byte	0x0B
	.byte	0x27
	.byte	0xA8
	.byte	0x27
	.byte	0x45
	.byte	0x26
	.byte	0xE2
	.byte	0x26
	.byte	0x7E
	.byte	0x26
	.byte	0x19
	.byte	0x25
	.byte	0xB3
	.byte	0x25
	.byte	0x4D
	.byte	0x24
	.byte	0xE6
	.byte	0x24
	.byte	0x7E
	.byte	0x24
	.byte	0x15
	.byte	0x23
	.byte	0xAB
	.byte	0x23
	.byte	0x41
	.byte	0x22
	.byte	0xD5
	.byte	0x22
	.byte	0x69
	.byte	0x21
	.byte	0xFB
	.byte	0x21
	.byte	0x8C
	.byte	0x21
	.byte	0x1D
	.byte	0x20
	.byte	0xAC
	.byte	0x20
	.byte	0x3A
	.byte	0x1F
	.byte	0xC7
	.byte	0x1F
	.byte	0x52
	.byte	0x1E
	.byte	0xDC
	.byte	0x1E
	.byte	0x65
	.byte	0x1D
	.byte	0xEC
	.byte	0x1D
	.byte	0x72
	.byte	0x1C
	.byte	0xF6
	.byte	0x1C
	.byte	0x78
	.byte	0x1B
	.byte	0xF8
	.byte	0x1B
	.byte	0x77
	.byte	0x1A
	.byte	0xF3
	.byte	0x1A
	.byte	0x6E
	.byte	0x19
	.byte	0xE6
	.byte	0x19
	.byte	0x5B
	.byte	0x18
	.byte	0xCE
	.byte	0x18
	.byte	0x3E
	.byte	0x17
	.byte	0xAB
	.byte	0x17
	.byte	0x15
	.byte	0x16
	.byte	0x7B
	.byte	0x15
	.byte	0xDE
	.byte	0x15
	.byte	0x3D
	.byte	0x14
	.byte	0x97
	.byte	0x13
	.byte	0xEC
	.byte	0x13
	.byte	0x3B
	.byte	0x12
	.byte	0x85
	.byte	0x11
	.byte	0xC8
	.byte	0x11
	.byte	0x03
	.byte	0x10
	.byte	0x36
	.byte	0x0F
	.byte	0x5E
	.byte	0x0E
	.byte	0x7B
	.byte	0x0D
	.byte	0x89
	.byte	0x0C
	.byte	0x86
	.byte	0x0B
	.byte	0x6C
	.byte	0x0A
	.byte	0x36
	.byte	0x08
	.byte	0xD6
	.byte	0x07
	.byte	0x36
	.byte	0x05
	.byte	0x18
	.byte	0x00
	.byte	0x00
_L_datafile_dat_06F8:
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x28
	.byte	0x00
	.byte	0x51
	.byte	0x00
	.byte	0x7A
	.byte	0x00
	.byte	0xA2
	.byte	0x00
	.byte	0xCB
	.byte	0x00
	.byte	0xF4
	.byte	0x01
	.byte	0x1D
	.byte	0x01
	.byte	0x45
	.byte	0x01
	.byte	0x6E
	.byte	0x01
	.byte	0x97
	.byte	0x01
	.byte	0xBF
	.byte	0x01
	.byte	0xE8
	.byte	0x02
	.byte	0x11
	.byte	0x02
	.byte	0x39
	.byte	0x02
	.byte	0x62
	.byte	0x02
	.byte	0x8B
	.byte	0x02
	.byte	0xB3
	.byte	0x02
	.byte	0xDC
	.byte	0x03
	.byte	0x04
	.byte	0x03
	.byte	0x2D
	.byte	0x03
	.byte	0x55
	.byte	0x03
	.byte	0x7E
	.byte	0x03
	.byte	0xA6
	.byte	0x03
	.byte	0xCE
	.byte	0x03
	.byte	0xF7
	.byte	0x04
	.byte	0x1F
	.byte	0x04
	.byte	0x48
	.byte	0x04
	.byte	0x70
	.byte	0x04
	.byte	0x98
	.byte	0x04
	.byte	0xC0
	.byte	0x04
	.byte	0xE8
	.byte	0x05
	.byte	0x11
	.byte	0x05
	.byte	0x39
	.byte	0x05
	.byte	0x61
	.byte	0x05
	.byte	0x89
	.byte	0x05
	.byte	0xB1
	.byte	0x05
	.byte	0xD9
	.long	_L_datafile_rod_0000
	.byte	0x06
	.byte	0x50
	.byte	0x06
	.byte	0x78
	.byte	0x06
	.byte	0xA0
	.byte	0x06
	.byte	0xC7
	.byte	0x06
	.byte	0xEF
	.byte	0x07
	.byte	0x16
	.byte	0x07
	.byte	0x3E
	.byte	0x07
	.byte	0x65
	.byte	0x07
	.byte	0x8D
	.byte	0x07
	.byte	0xB4
	.byte	0x07
	.byte	0xDB
	.byte	0x08
	.byte	0x03
	.byte	0x08
	.byte	0x2A
	.byte	0x08
	.byte	0x51
	.byte	0x08
	.byte	0x78
	.byte	0x08
	.byte	0x9F
	.byte	0x08
	.byte	0xC6
	.byte	0x08
	.byte	0xED
	.byte	0x09
	.byte	0x13
	.byte	0x09
	.byte	0x3A
	.byte	0x09
	.byte	0x61
	.byte	0x09
	.byte	0x87
	.byte	0x09
	.byte	0xAE
	.byte	0x09
	.byte	0xD4
	.byte	0x09
	.byte	0xFB
	.byte	0x0A
	.byte	0x21
	.byte	0x0A
	.byte	0x47
	.byte	0x0A
	.byte	0x6D
	.byte	0x0A
	.byte	0x94
	.byte	0x0A
	.byte	0xBA
	.byte	0x0A
	.byte	0xE0
	.byte	0x0B
	.byte	0x05
	.byte	0x0B
	.byte	0x2B
	.byte	0x0B
	.byte	0x51
	.byte	0x0B
	.byte	0x77
	.byte	0x0B
	.byte	0x9C
	.byte	0x0B
	.byte	0xC2
	.byte	0x0B
	.byte	0xE7
	.byte	0x0C
	.byte	0x0C
	.byte	0x0C
	.byte	0x32
	.byte	0x0C
	.byte	0x57
	.byte	0x0C
	.byte	0x7C
	.byte	0x0C
	.byte	0xA1
	.byte	0x0C
	.byte	0xC6
	.byte	0x0C
	.byte	0xEB
	.byte	0x0D
	.byte	0x0F
	.byte	0x0D
	.byte	0x34
	.byte	0x0D
	.byte	0x58
	.byte	0x0D
	.byte	0x7D
	.byte	0x0D
	.byte	0xA1
	.byte	0x0D
	.byte	0xC6
	.byte	0x0D
	.byte	0xEA
	.byte	0x0E
	.byte	0x0E
	.byte	0x0E
	.byte	0x32
	.byte	0x0E
	.byte	0x56
	.byte	0x0E
	.byte	0x7A
	.byte	0x0E
	.byte	0x9E
	.byte	0x0E
	.byte	0xC1
	.byte	0x0E
	.byte	0xE5
	.byte	0x0F
	.byte	0x08
	.byte	0x0F
	.byte	0x2C
	.byte	0x0F
	.byte	0x4F
	.byte	0x0F
	.byte	0x72
	.byte	0x0F
	.byte	0x95
	.byte	0x0F
	.byte	0xB8
	.byte	0x0F
	.byte	0xDB
	.byte	0x0F
	.byte	0xFE
	.byte	0x10
	.byte	0x21
	.byte	0x10
	.byte	0x44
	.byte	0x10
	.byte	0x66
	.byte	0x10
	.byte	0x89
	.byte	0x10
	.byte	0xAB
	.byte	0x10
	.byte	0xCD
	.byte	0x10
	.byte	0xEF
	.byte	0x11
	.byte	0x11
	.byte	0x11
	.byte	0x33
	.byte	0x11
	.byte	0x55
	.byte	0x11
	.byte	0x77
	.byte	0x11
	.byte	0x99
	.byte	0x11
	.byte	0xBA
	.byte	0x11
	.byte	0xDC
	.byte	0x11
	.byte	0xFD
	.byte	0x12
	.byte	0x1E
	.byte	0x12
	.byte	0x3F
	.byte	0x12
	.byte	0x60
	.byte	0x12
	.byte	0x81
	.byte	0x12
	.byte	0xA2
	.byte	0x12
	.byte	0xC3
	.byte	0x12
	.byte	0xE4
	.byte	0x13
	.byte	0x04
	.byte	0x13
	.byte	0x25
	.byte	0x13
	.byte	0x45
	.byte	0x13
	.byte	0x65
	.byte	0x13
	.byte	0x85
	.byte	0x13
	.byte	0xA5
	.byte	0x13
	.byte	0xC5
	.byte	0x13
	.byte	0xE5
	.byte	0x14
	.byte	0x05
	.byte	0x14
	.byte	0x24
	.byte	0x14
	.byte	0x44
	.byte	0x14
	.byte	0x63
	.byte	0x14
	.byte	0x83
	.byte	0x14
	.byte	0xA2
	.byte	0x14
	.byte	0xC1
	.byte	0x14
	.byte	0xE0
	.byte	0x14
	.byte	0xFF
	.byte	0x15
	.byte	0x1E
	.byte	0x15
	.byte	0x3C
	.byte	0x15
	.byte	0x5B
	.byte	0x15
	.byte	0x79
	.byte	0x15
	.byte	0x98
	.byte	0x15
	.byte	0xB6
	.byte	0x15
	.byte	0xD4
	.byte	0x15
	.byte	0xF2
	.byte	0x16
	.byte	0x10
	.byte	0x16
	.byte	0x2E
	.byte	0x16
	.byte	0x4C
	.byte	0x16
	.byte	0x6A
	.byte	0x16
	.byte	0x87
	.byte	0x16
	.byte	0xA5
	.byte	0x16
	.byte	0xC2
	.byte	0x16
	.byte	0xDF
	.byte	0x16
	.byte	0xFC
	.byte	0x17
	.byte	0x19
	.byte	0x17
	.byte	0x36
	.byte	0x17
	.byte	0x53
	.byte	0x17
	.byte	0x70
	.byte	0x17
	.byte	0x8C
	.byte	0x17
	.byte	0xA9
	.byte	0x17
	.byte	0xC5
	.byte	0x17
	.byte	0xE2
	.byte	0x17
	.byte	0xFE
	.byte	0x18
	.byte	0x1A
	.byte	0x18
	.byte	0x36
	.byte	0x18
	.byte	0x52
	.byte	0x18
	.byte	0x6E
	.byte	0x18
	.byte	0x8A
	.byte	0x18
	.byte	0xA5
	.byte	0x18
	.byte	0xC1
	.byte	0x18
	.byte	0xDC
	.byte	0x18
	.byte	0xF7
	.byte	0x19
	.byte	0x13
	.byte	0x19
	.byte	0x2E
	.byte	0x19
	.byte	0x49
	.byte	0x19
	.byte	0x64
	.byte	0x19
	.byte	0x7F
	.byte	0x19
	.byte	0x99
	.byte	0x19
	.byte	0xB4
	.byte	0x19
	.byte	0xCE
	.byte	0x19
	.byte	0xE9
	.byte	0x1A
	.byte	0x03
	.byte	0x1A
	.byte	0x1D
	.byte	0x1A
	.byte	0x37
	.byte	0x1A
	.byte	0x51
	.byte	0x1A
	.byte	0x6B
	.byte	0x1A
	.byte	0x85
	.byte	0x1A
	.byte	0x9F
	.byte	0x1A
	.byte	0xB9
	.byte	0x1A
	.byte	0xD2
	.byte	0x1A
	.byte	0xEC
	.byte	0x1B
	.byte	0x05
	.byte	0x1B
	.byte	0x1E
	.byte	0x1B
	.byte	0x37
	.byte	0x1B
	.byte	0x50
	.byte	0x1B
	.byte	0x69
	.byte	0x1B
	.byte	0x82
	.byte	0x1B
	.byte	0x9B
	.byte	0x1B
	.byte	0xB4
	.byte	0x1B
	.byte	0xCC
	.byte	0x1B
	.byte	0xE5
	.byte	0x1B
	.byte	0xFD
	.byte	0x1C
	.byte	0x16
	.byte	0x1C
	.byte	0x2E
	.byte	0x1C
	.byte	0x46
	.byte	0x1C
	.byte	0x5E
	.byte	0x1C
	.byte	0x76
	.byte	0x1C
	.byte	0x8E
	.byte	0x1C
	.byte	0xA5
	.byte	0x1C
	.byte	0xBD
	.byte	0x1C
	.byte	0xD5
	.byte	0x1C
	.byte	0xEC
	.byte	0x1D
	.byte	0x04
	.byte	0x1D
	.byte	0x1B
	.byte	0x1D
	.byte	0x32
	.byte	0x1D
	.byte	0x49
	.byte	0x1D
	.byte	0x60
	.byte	0x1D
	.byte	0x77
	.byte	0x1D
	.byte	0x8E
	.byte	0x1D
	.byte	0xA5
	.byte	0x1D
	.byte	0xBB
	.byte	0x1D
	.byte	0xD2
	.byte	0x1D
	.byte	0xE9
	.byte	0x1D
	.byte	0xFF
	.byte	0x1E
	.byte	0x15
	.byte	0x1E
	.byte	0x2C
	.byte	0x1E
	.byte	0x42
	.byte	0x1E
	.byte	0x58
	.byte	0x1E
	.byte	0x6E
	.byte	0x1E
	.byte	0x84
	.byte	0x1E
	.byte	0x99
	.byte	0x1E
	.byte	0xAF
	.byte	0x1E
	.byte	0xC5
	.byte	0x1E
	.byte	0xDA
	.byte	0x1E
	.byte	0xF0
	.byte	0x1F
	.byte	0x05
	.byte	0x1F
	.byte	0x1B
	.byte	0x1F
	.byte	0x30
	.byte	0x1F
	.byte	0x45
	.byte	0x1F
	.byte	0x5A
	.byte	0x1F
	.byte	0x6F
	.byte	0x1F
	.byte	0x84
	.byte	0x1F
	.byte	0x99
	.byte	0x1F
	.byte	0xAD
	.byte	0x1F
	.byte	0xC2
	.byte	0x1F
	.byte	0xD7
	.byte	0x1F
	.byte	0xEB
	.byte	0x20
	.byte	0x00
	.byte	0x00
	.byte	0x00

	.section .bss
	.align 2
DatafileStack:
	.space	12288

