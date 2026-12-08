! ==========================================================
! Modulo: register.s (Libreria: brfw)
! ==========================================================

	.global	BrFixedATan2
	.global	BrFixedLength2
	.global	BrMapAdd
	.global	BrMapAddMany
	.global	BrMapCount
	.global	BrMapEnum
	.global	BrMapFind
	.global	BrMapFindHook
	.global	BrMapFindMany
	.global	BrMapRemove
	.global	BrMapRemoveMany
	.global	BrMaterialAdd
	.global	BrMaterialAddMany
	.global	BrMaterialCount
	.global	BrMaterialEnum
	.global	BrMaterialFind
	.global	BrMaterialFindHook
	.global	BrMaterialFindMany
	.global	BrMaterialRemove
	.global	BrMaterialRemoveMany
	.global	BrMaterialUpdate
	.global	BrMatrix34ApplyP
	.global	BrMatrix34Identity
	.global	BrModelAdd
	.global	BrModelAddMany
	.global	BrModelApplyMap
	.global	BrModelCount
	.global	BrModelEnum
	.global	BrModelFind
	.global	BrModelFindHook
	.global	BrModelFindMany
	.global	BrModelRemove
	.global	BrModelRemoveMany
	.global	BrModelUpdate
	.global	BrResClassAdd
	.global	BrResClassAddMany
	.global	BrResClassCount
	.global	BrResClassEnum
	.global	BrResClassFind
	.global	BrResClassFindHook
	.global	BrResClassFindMany
	.global	BrResClassRemove
	.global	BrResClassRemoveMany
	.global	BrTableAdd
	.global	BrTableAddMany
	.global	BrTableCount
	.global	BrTableEnum
	.global	BrTableFind
	.global	BrTableFindHook
	.global	BrTableFindMany
	.global	BrTableRemove
	.global	BrTableRemoveMany
	.global	RegistryAdd
	.global	RegistryAddMany
	.global	RegistryCount
	.global	RegistryEnum
	.global	RegistryFind
	.global	RegistryFindMany
	.global	RegistryRemove
	.global	RegistryRemoveMany
	.global	_L_brbegin_bss_0640
	.global	_L_brbegin_bss_0650
	.global	_L_brbegin_bss_0654
	.global	_L_brbegin_bss_0664
	.global	_L_brbegin_bss_0668
	.global	_L_brbegin_bss_0678
	.global	_L_brbegin_bss_067C
	.global	_L_brbegin_bss_068C
	.global	_L_brbegin_bss_0690
	.global	_L_brbegin_bss_06A0
	.global	_L_brbegin_bss_0ACC

	.section .text
	.align 1
BrModelAdd:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_003C,r4
	mov.l	.L_pool_0040,r0
	jsr	@r0
	mov	r8,r5
	mov.w	.L_pool_0036,r7
	mov.l	.L_pool_0044,r1
	mov	#0,r6
	mov.l	@r1,r5
	mov.l	.L_pool_0048,r1
	jsr	@r1
	mov	r8,r4
	mov.w	.L_pool_0038,r1
	add	r8,r1
	mov.l	@r1,r0
	mov	r14,r15
	or	#4,r0
	mov.l	r0,@r1
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r8,r0
	rts
	mov.l	@r15+,r8
.L_pool_0036:
	.short	0x7FFF
.L_pool_0038:
	.short	0x0080
	.short	0x0000	! raw: .word 0x0000
.L_pool_003C:
	.long	_L_brbegin_bss_0640
.L_pool_0040:
	.long	RegistryAdd
.L_pool_0044:
	.long	_L_brbegin_bss_0ACC
.L_pool_0048:
	.long	BrModelUpdate
BrModelRemove:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r5
	mov.w	.L_pool_0070,r1
	mov	r5,r3
	add	r1,r3
	mov	#-5,r2
	mov.l	.L_pool_0074,r4
	mov.l	@r3,r1
	mov.l	.L_pool_0078,r0
	and	r2,r1
	jsr	@r0
.L_pool_0066:
	.short	0x2312
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0070:
	.short	0x0080
	.short	0x0000	! raw: .word 0x0000
.L_pool_0074:
	.long	_L_brbegin_bss_0640
.L_pool_0078:
	.long	RegistryRemove
BrModelFind:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0094,r4
	mov.l	.L_pool_0098,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0094:
	.long	_L_brbegin_bss_0640
.L_pool_0098:
	.long	RegistryFind
BrModelFindHook:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_00AC,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_00AC:
	.long	_L_brbegin_bss_0650
BrModelAddMany:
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
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_00DE
	mov	#0,r9
	mov.l	.L_pool_00F4,r12
.L_txt_00CE:
	jsr	@r12
	mov.l	@r8+,r4
	tst	r0,r0
	bt	.L_txt_00D8
	add	#1,r10
.L_txt_00D8:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_00CE
.L_txt_00DE:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_00F4:
	.long	BrModelAdd
BrModelRemoveMany:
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
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_0126
	mov	#0,r9
	mov.l	.L_pool_013C,r12
.L_txt_0116:
	jsr	@r12
	mov.l	@r8+,r4
	tst	r0,r0
	bt	.L_txt_0120
	add	#1,r10
.L_txt_0120:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_0116
.L_txt_0126:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_013C:
	.long	BrModelRemove
BrModelFindMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_015C,r4
	mov.l	.L_pool_0160,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_015C:
	.long	_L_brbegin_bss_0640
.L_pool_0160:
	.long	RegistryFindMany
BrModelCount:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_017C,r4
	mov.l	.L_pool_0180,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_017C:
	.long	_L_brbegin_bss_0640
.L_pool_0180:
	.long	RegistryCount
BrModelEnum:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_01A0,r4
	mov.l	.L_pool_01A4,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_01A0:
	.long	_L_brbegin_bss_0640
.L_pool_01A4:
	.long	RegistryEnum
BrMaterialAdd:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.w	.L_pool_01D4,r5
	mov.l	.L_pool_01D8,r1
	jsr	@r1
	mov	r4,r8
	mov	r8,r1
	add	#80,r1
	mov.l	.L_pool_01DC,r4
	mov.b	@r1,r0
	or	#4,r0
	mov.b	r0,@r1
	mov.l	.L_pool_01E0,r0
	jsr	@r0
	mov	r8,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov.l	@r15+,r8
.L_pool_01D4:
	.short	0x7FFF
	.short	0x0000	! raw: .word 0x0000
.L_pool_01D8:
	.long	BrMaterialUpdate
.L_pool_01DC:
	.long	_L_brbegin_bss_0654
.L_pool_01E0:
	.long	RegistryAdd
BrMaterialRemove:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov	r5,r1
	add	#80,r1
	mov.b	@r1,r0
	mov.l	.L_pool_0204,r4
	and	#-5,r0
	mov.b	r0,@r1
	mov.l	.L_pool_0208,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0204:
	.long	_L_brbegin_bss_0654
.L_pool_0208:
	.long	RegistryRemove
BrMaterialFind:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0224,r4
	mov.l	.L_pool_0228,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0224:
	.long	_L_brbegin_bss_0654
.L_pool_0228:
	.long	RegistryFind
BrMaterialFindHook:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_023C,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_023C:
	.long	_L_brbegin_bss_0664
BrMaterialAddMany:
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
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_026E
	mov	#0,r9
	mov.l	.L_pool_0284,r12
.L_txt_025E:
	jsr	@r12
	mov.l	@r8+,r4
	tst	r0,r0
	bt	.L_txt_0268
	add	#1,r10
.L_txt_0268:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_025E
.L_txt_026E:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0284:
	.long	BrMaterialAdd
BrMaterialRemoveMany:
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
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_02B6
	mov	#0,r9
	mov.l	.L_pool_02CC,r12
.L_txt_02A6:
	jsr	@r12
	mov.l	@r8+,r4
	tst	r0,r0
	bt	.L_txt_02B0
	add	#1,r10
.L_txt_02B0:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_02A6
.L_txt_02B6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_02CC:
	.long	BrMaterialRemove
BrMaterialFindMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_02EC,r4
	mov.l	.L_pool_02F0,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_02EC:
	.long	_L_brbegin_bss_0654
.L_pool_02F0:
	.long	RegistryFindMany
BrMaterialCount:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_030C,r4
	mov.l	.L_pool_0310,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_030C:
	.long	_L_brbegin_bss_0654
.L_pool_0310:
	.long	RegistryCount
BrMaterialEnum:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0330,r4
	mov.l	.L_pool_0334,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0330:
	.long	_L_brbegin_bss_0654
.L_pool_0334:
	.long	RegistryEnum
BrMapAdd:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0350,r4
	mov.l	.L_pool_0354,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0350:
	.long	_L_brbegin_bss_0668
.L_pool_0354:
	.long	RegistryAdd
BrMapRemove:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0370,r4
	mov.l	.L_pool_0374,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0370:
	.long	_L_brbegin_bss_0668
.L_pool_0374:
	.long	RegistryRemove
BrMapFind:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0390,r4
	mov.l	.L_pool_0394,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0390:
	.long	_L_brbegin_bss_0668
.L_pool_0394:
	.long	RegistryFind
BrMapFindHook:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_03A8,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_03A8:
	.long	_L_brbegin_bss_0678
BrMapAddMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r5,r6
	mov.l	.L_pool_03C8,r4
	mov.l	.L_pool_03CC,r0
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_03C8:
	.long	_L_brbegin_bss_0668
.L_pool_03CC:
	.long	RegistryAddMany
BrMapRemoveMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r5,r6
	mov.l	.L_pool_03EC,r4
	mov.l	.L_pool_03F0,r0
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_03EC:
	.long	_L_brbegin_bss_0668
.L_pool_03F0:
	.long	RegistryRemoveMany
BrMapFindMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0410,r4
	mov.l	.L_pool_0414,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0410:
	.long	_L_brbegin_bss_0668
.L_pool_0414:
	.long	RegistryFindMany
BrMapCount:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0430,r4
	mov.l	.L_pool_0434,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0430:
	.long	_L_brbegin_bss_0668
.L_pool_0434:
	.long	RegistryCount
BrMapEnum:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0454,r4
	mov.l	.L_pool_0458,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0454:
	.long	_L_brbegin_bss_0668
.L_pool_0458:
	.long	RegistryEnum
BrTableAdd:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0474,r4
	mov.l	.L_pool_0478,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0474:
	.long	_L_brbegin_bss_067C
.L_pool_0478:
	.long	RegistryAdd
BrTableRemove:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0494,r4
	mov.l	.L_pool_0498,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0494:
	.long	_L_brbegin_bss_067C
.L_pool_0498:
	.long	RegistryRemove
BrTableFind:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_04B4,r4
	mov.l	.L_pool_04B8,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_04B4:
	.long	_L_brbegin_bss_067C
.L_pool_04B8:
	.long	RegistryFind
BrTableFindHook:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_04CC,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_04CC:
	.long	_L_brbegin_bss_068C
BrTableAddMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r5,r6
	mov.l	.L_pool_04EC,r4
	mov.l	.L_pool_04F0,r0
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_04EC:
	.long	_L_brbegin_bss_067C
.L_pool_04F0:
	.long	RegistryAddMany
BrTableRemoveMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r5,r6
	mov.l	.L_pool_0510,r4
	mov.l	.L_pool_0514,r0
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0510:
	.long	_L_brbegin_bss_067C
.L_pool_0514:
	.long	RegistryRemoveMany
BrTableFindMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0534,r4
	mov.l	.L_pool_0538,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0534:
	.long	_L_brbegin_bss_067C
.L_pool_0538:
	.long	RegistryFindMany
BrTableCount:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0554,r4
	mov.l	.L_pool_0558,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0554:
	.long	_L_brbegin_bss_067C
.L_pool_0558:
	.long	RegistryCount
BrTableEnum:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0578,r4
	mov.l	.L_pool_057C,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0578:
	.long	_L_brbegin_bss_067C
.L_pool_057C:
	.long	RegistryEnum
BrResClassAdd:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_05C0,r9
	mov.l	.L_pool_05C4,r0
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov	r0,r3
	tst	r3,r3
	bt.s	.L_txt_05B0
	mov	r8,r1
	add	#4,r1
	mov.b	@r1,r1
	extu.b	r1,r1
	mov	r1,r2
	shll2	r2
	mov	r9,r1
	add	#20,r1
	mov	r2,r0
	mov.l	r3,@(r0,r1)
.L_txt_05B0:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	r3,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_05C0:
	.long	_L_brbegin_bss_0690
.L_pool_05C4:
	.long	RegistryAdd
BrResClassRemove:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov.l	.L_pool_0608,r9
	mov.l	.L_pool_060C,r0
	mov	r8,r5
	jsr	@r0
	mov	r9,r4
	mov	r0,r3
	tst	r3,r3
	bt.s	.L_txt_05F8
	mov	r8,r1
	add	#4,r1
	mov.b	@r1,r1
	mov	r9,r2
	add	#20,r2
	extu.b	r1,r1
	mov	r1,r0
	shll2	r0
	mov	#0,r1
	mov.l	r1,@(r0,r2)
.L_txt_05F8:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	r3,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0608:
	.long	_L_brbegin_bss_0690
.L_pool_060C:
	.long	RegistryRemove
BrResClassFind:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0628,r4
	mov.l	.L_pool_062C,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0628:
	.long	_L_brbegin_bss_0690
.L_pool_062C:
	.long	RegistryFind
BrResClassFindHook:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_0640,r1
	mov.l	@r1,r0
	mov.l	r4,@r1
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0640:
	.long	_L_brbegin_bss_06A0
BrResClassAddMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r10
	mov	#0,r8
	cmp/ge	r10,r8
	bt.s	.L_txt_0668
	mov	r4,r9
	mov.l	.L_pool_067C,r11
.L_txt_065E:
	jsr	@r11
	mov.l	@r9+,r4
	add	#1,r8
	cmp/ge	r10,r8
	bf	.L_txt_065E
.L_txt_0668:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_067C:
	.long	BrResClassAdd
BrResClassRemoveMany:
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
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_06AE
	mov	#0,r9
	mov.l	.L_pool_06C4,r12
.L_txt_069E:
	jsr	@r12
	mov.l	@r8+,r4
	tst	r0,r0
	bt	.L_txt_06A8
	add	#1,r10
.L_txt_06A8:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_069E
.L_txt_06AE:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_06C4:
	.long	BrResClassRemove
BrResClassFindMany:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_06E4,r4
	mov.l	.L_pool_06E8,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_06E4:
	.long	_L_brbegin_bss_0690
.L_pool_06E8:
	.long	RegistryFindMany
BrResClassCount:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r5
	mov.l	.L_pool_0704,r4
	mov.l	.L_pool_0708,r0
	jsr	@r0
	mov	r15,r14
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
	.short	0x0000	! raw: .word 0x0000
.L_pool_0704:
	.long	_L_brbegin_bss_0690
.L_pool_0708:
	.long	RegistryCount
BrResClassEnum:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r1
	mov	r6,r7
	mov.l	.L_pool_0728,r4
	mov.l	.L_pool_072C,r0
	mov	r5,r6
	jsr	@r0
	mov	r1,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0728:
	.long	_L_brbegin_bss_0690
.L_pool_072C:
	.long	RegistryEnum
BrModelApplyMap:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.w	.L_pool_08AA,r3
	add	r3,r15
	mov	r15,r14
	mov	#64,r2
	add	r14,r2
	mov.l	r4,@r2
	mov	#68,r3
	add	r14,r3
	mov.l	r5,@r3
	mov	#72,r7
	add	r14,r7
	mov.l	r6,@r7
	mov	#72,r11
	add	r14,r11
	mov.l	@r11,r11
	tst	r11,r11
	bf.s	.L_txt_0776
	mov	#0,r7
	mov	r14,r8
	add	#12,r8
	mov.l	.L_pool_08B0,r1
	jsr	@r1
	mov	r8,r4
	mov	#72,r2
	add	r14,r2
	mov.l	r8,@r2
	mov	#0,r7
.L_txt_0776:
	mov.w	.L_pool_08AC,r3
	add	r14,r3
	mov.l	r7,@r3
	mov	#64,r11
	add	r14,r11
	mov	#64,r3
	add	r14,r3
	mov.l	@r11,r2
	mov.w	.L_pool_08AC,r7
	mov.l	@r3,r1
	add	r14,r7
	mov.l	@r7,r7
	add	#12,r1
	mov.w	@r1,r1
	extu.w	r1,r1
	cmp/ge	r1,r7
	bf.s	.L_txt_079E
	mov.l	@(4,r2),r10
	bra	.L_txt_099A
	nop
.L_txt_079E:
	mov.l	.L_pool_08B4,r13
	mov.l	.L_pool_08B8,r12
	mov	r10,r9
	add	#16,r9
	mov	r10,r8
	add	#12,r8
.L_txt_07AA:
	mov.l	.L_pool_08BC,r1
	mov	#72,r11
	add	r14,r11
	mov	r10,r5
	mov.l	@r11,r6
	jsr	@r1
	mov	r14,r4
	mov	#68,r2
	add	r14,r2
	mov.l	@r2,r2
	mov	#4,r1
	cmp/hi	r1,r2
	bf.s	.L_txt_07CA
	mov	#68,r3
	bra	.L_txt_0970
	nop
.L_txt_07CA:
	add	r14,r3
	mov.l	@r3,r1
	mova	.L_pool_07DC,r0
	add	r1,r1
	mov.w	@(r0,r1),r1
	add	r1,r0
	jmp	@r0
	nop
	.short	0x0000	! raw: .word 0x0000
.L_pool_07DC:
	stc	gbr,r0
	stc	spc,r0
	mov.b	r15,@(r0,r0)
	mov.b	@(r0,r4),r1
	sts	mach,r0
	mov	#0,r1
	mov.l	r1,@r8
	bra	.L_txt_0970
	mov.l	r1,@r9
	mov.l	.L_pool_08C0,r11
	mov	#76,r7
	add	r14,r7
	mov.l	@r14,r1
	mov	#80,r2
	add	r13,r1
	mov.l	r1,@(60,r14)
	mov.l	@r7,r7
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r7
	xtrct	r7,r1
	mov.l	r1,@r8
	mov.l	@(4,r14),r1
	add	r14,r2
	add	r13,r1
	mov.l	r1,@(60,r14)
	mov.l	@r2,r2
	dmuls.l	r1,r11
	sts	macl,r1
	sts	mach,r2
	xtrct	r2,r1
	bra	.L_txt_0970
	mov.l	r1,@r9
	mov.l	@(8,r14),r4
	mov.l	@r14,r5
	jsr	@r12
	neg	r4,r4
	extu.w	r0,r1
	mov.l	r1,@(60,r14)
	mov.l	.L_pool_08C4,r7
	mov	#92,r3
	add	r14,r3
	mov.l	@r3,r3
	dmuls.l	r1,r7
	sts	macl,r1
	sts	mach,r3
	xtrct	r3,r1
	mov	#84,r11
	add	r14,r11
	mov.l	r1,@(60,r14)
	mov.l	@r11,r2
	mov	#88,r11
	add	r14,r11
	mov.l	@r11,r11
	mov	#-1,r11
	shll8	r11
	mov.l	r7,@r11
	swap.w	r1,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r11)
	shll16	r1
	mov.l	r1,@(20,r11)
	mov.l	@(20,r11),r1
	mov.l	r1,@r8
	mov.l	@(8,r14),r5
	mov.l	.L_pool_08C8,r2
	jsr	@r2
	mov.l	@r14,r4
	mov.l	@(4,r14),r5
	jsr	@r12
	mov	r0,r4
	extu.w	r0,r1
	mov.l	r1,@(60,r14)
	mov.l	.L_pool_08C4,r7
	mov	#104,r3
	add	r14,r3
	mov.l	@r3,r3
	dmuls.l	r1,r7
	sts	macl,r1
	sts	mach,r3
	xtrct	r3,r1
	mov	#96,r7
	add	r14,r7
	mov.l	r1,@(60,r14)
	mov.l	@r7,r2
	mov.l	.L_pool_08CC,r11
	mov	#100,r7
	add	r14,r7
	mov.l	@r7,r7
	mov	#-1,r7
	shll8	r7
	mov.l	r11,@r7
	swap.w	r1,r2
	exts.w	r2,r2
	mov.l	r2,@(16,r7)
	shll16	r1
	mov.l	r1,@(20,r7)
	mov.l	@(20,r7),r1
	mov	r13,r11
	sub	r1,r11
	mov	r11,r1
	bra	.L_txt_0970
	mov.l	r1,@r9
.L_pool_08AA:
	.short	0xFF74
.L_pool_08AC:
	.short	0x0088
	.short	0x0000	! raw: .word 0x0000
.L_pool_08B0:
	.long	BrMatrix34Identity
.L_pool_08B4:
	.long	0x00010000
.L_pool_08B8:
	.long	BrFixedATan2
.L_pool_08BC:
	.long	BrMatrix34ApplyP
.L_pool_08C0:
	.long	0x00008000
.L_pool_08C4:
	.long	0x01680000
.L_pool_08C8:
	.long	BrFixedLength2
.L_pool_08CC:
	.long	0x00B40000
	mov.l	@(8,r14),r4
	mov.l	@r14,r5
	jsr	@r12
	neg	r4,r4
	extu.w	r0,r1
	mov.l	r1,@(60,r14)
	mov.l	.L_pool_09BC,r3
	mov	#116,r2
	add	r14,r2
	mov.l	@r2,r2
	dmuls.l	r1,r3
	sts	macl,r1
	sts	mach,r2
	xtrct	r2,r1
	mov	#108,r7
	add	r14,r7
	mov.l	r1,@(60,r14)
	mov.l	@r7,r11
	mov.l	.L_pool_09C0,r2
	mov	#112,r7
	add	r14,r7
	mov.l	@r7,r7
	mov	#-1,r7
	shll8	r7
	mov.l	r3,@r7
	swap.w	r1,r11
	exts.w	r11,r11
	mov.l	r11,@(16,r7)
	shll16	r1
	mov.l	r1,@(20,r7)
	mov.l	@(20,r7),r1
	mov	#120,r11
	mov.l	r1,@r8
	mov.l	@(4,r14),r1
	add	r14,r11
	add	r13,r1
	mov.l	r1,@(60,r14)
	mov.l	@r11,r11
	dmuls.l	r1,r2
	sts	macl,r1
	sts	mach,r11
	xtrct	r11,r1
	bra	.L_txt_0970
	mov.l	r1,@r9
	mov.l	@(4,r14),r4
	mov.l	@r14,r5
	jsr	@r12
	neg	r4,r4
	extu.w	r0,r1
	mov.l	r1,@(60,r14)
	mov.l	.L_pool_09BC,r3
	mov.w	.L_pool_09B2,r2
	add	r14,r2
	mov.l	@r2,r2
	dmuls.l	r1,r3
	sts	macl,r1
	sts	mach,r2
	xtrct	r2,r1
	mov	#124,r7
	add	r14,r7
	mov.l	r1,@(60,r14)
	mov.l	@r7,r11
	mov.w	.L_pool_09B4,r7
	add	r14,r7
	mov.l	@r7,r7
	mov	#-1,r7
	shll8	r7
	mov.l	r3,@r7
	swap.w	r1,r11
	exts.w	r11,r11
	mov.l	r11,@(16,r7)
	shll16	r1
	mov.l	r1,@(20,r7)
	mov.l	@(20,r7),r1
	mov.l	r1,@r8
	mov.l	@(4,r14),r5
	mov.l	.L_pool_09C4,r11
	jsr	@r11
	mov.l	@r14,r4
	mov.l	r0,@r9
.L_txt_0970:
	mov.w	.L_pool_09B6,r2
	add	r14,r2
	add	#32,r9
	add	#32,r8
	mov	#64,r7
	mov.l	@r2,r3
	add	r14,r7
	add	#1,r3
	mov.l	r3,@r2
	mov.l	@r7,r1
	mov.w	.L_pool_09B6,r11
	add	#12,r1
	mov.w	@r1,r1
	add	r14,r11
	mov.l	@r11,r11
	extu.w	r1,r1
	cmp/ge	r1,r11
	bt.s	.L_txt_099A
	add	#32,r10
	bra	.L_txt_07AA
	nop
.L_txt_099A:
	mov.w	.L_pool_09B8,r3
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
.L_pool_09B2:
	.short	0x0084
.L_pool_09B4:
	.short	0x0080
.L_pool_09B6:
	.short	0x0088
.L_pool_09B8:
	.short	0x008C
	.short	0x0000	! raw: .word 0x0000
.L_pool_09BC:
	.long	0x01680000
.L_pool_09C0:
	.long	0x00008000
.L_pool_09C4:
	.long	BrFixedLength2

