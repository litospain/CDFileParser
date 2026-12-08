! ==========================================================
! Modulo: regsupt.s (Libreria: brfw)
! ==========================================================

	.global	BrAddHead
	.global	BrNewList
	.global	BrRemove
	.global	BrResAllocate
	.global	BrResFree
	.global	NamePatternMatch
	.global	RegistryAdd
	.global	RegistryAddMany
	.global	RegistryClear
	.global	RegistryCount
	.global	RegistryEnum
	.global	RegistryFind
	.global	RegistryFindMany
	.global	RegistryNew
	.global	RegistryRemove
	.global	RegistryRemoveMany
	.global	_L_brbegin_bss_0AC4

	.section .text
	.align 1
NamePatternMatch:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r9
	tst	r9,r9
	bt.s	.L_txt_0098
	mov	r15,r14
	tst	r5,r5
	bt.s	.L_txt_009A
	mov	#0,r0
.L_txt_0018:
	mov.b	@r9,r0
	cmp/eq	#47,r0
	bt.s	.L_txt_003C
	mov	#47,r1
	cmp/gt	r1,r0
	bt.s	.L_txt_0032
	tst	r0,r0
	bt.s	.L_txt_003C
	cmp/eq	#42,r0
	bt.s	.L_txt_0044
	mov	r5,r8
	bra	.L_txt_006A
	mov.b	@r5,r1
.L_txt_0032:
	cmp/eq	#63,r0
	bt	.L_txt_005E
	mov.b	@r5,r1
	bra	.L_txt_006A
	nop
.L_txt_003C:
	mov.b	@r5,r1
	tst	r1,r1
	bra	.L_txt_009A
	movt	r0
.L_txt_0044:
	mov.l	.L_pool_00A8,r10
	mov	r8,r5
.L_txt_0048:
	mov	r9,r4
	jsr	@r10
	add	#1,r4
	tst	r0,r0
	bf	.L_txt_0098
	mov.b	@r8+,r1
	tst	r1,r1
	bf.s	.L_txt_0048
	mov	r8,r5
	bra	.L_txt_009A
	mov	#0,r0
.L_txt_005E:
	mov.b	@r5,r1
	tst	r1,r1
	bt.s	.L_txt_009A
	mov	#0,r0
	bra	.L_txt_0094
	add	#1,r9
.L_txt_006A:
	mov	#25,r7
	exts.b	r1,r3
	add	#-97,r1
	extu.b	r1,r1
	cmp/hi	r7,r1
	bt	.L_txt_0078
	add	#-32,r3
.L_txt_0078:
	mov.b	@r9,r2
	mov	r2,r1
	add	#-97,r1
	extu.b	r1,r1
	cmp/hi	r7,r1
	bt.s	.L_txt_008A
	mov	r2,r1
	bra	.L_txt_008C
	add	#-32,r1
.L_txt_008A:
	exts.b	r2,r1
.L_txt_008C:
	cmp/eq	r1,r3
	bf.s	.L_txt_009A
	mov	#0,r0
	add	#1,r9
.L_txt_0094:
	bra	.L_txt_0018
	add	#1,r5
.L_txt_0098:
	mov	#1,r0
.L_txt_009A:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_00A8:
	.long	NamePatternMatch
RegistryNew:
	mov.l	r8,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_00CC,r1
	jsr	@r1
	mov	r4,r8
	mov	#0,r1
	mov.l	r1,@(12,r8)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r8,r0
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_00CC:
	.long	BrNewList
RegistryClear:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r9
	mov.l	@r9,r8
	mov.l	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_00FC
	mov	r15,r14
	mov.l	.L_pool_0114,r11
	mov.l	.L_pool_0118,r10
.L_txt_00EC:
	jsr	@r11
	mov	r8,r4
	jsr	@r10
	mov	r8,r4
	mov.l	@r9,r8
	mov.l	@r8,r1
	tst	r1,r1
	bf	.L_txt_00EC
.L_txt_00FC:
	mov	#0,r1
	mov.l	r1,@(12,r9)
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0114:
	.long	BrRemove
.L_pool_0118:
	.long	BrResFree
RegistryAdd:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r8
	mov	r5,r9
	mov.l	.L_pool_0154,r1
	mov.l	.L_pool_0158,r0
	mov	#18,r6
	mov.l	@r1,r4
	jsr	@r0
	mov	#12,r5
	mov.l	r9,@(8,r0)
	mov.l	.L_pool_015C,r1
	mov	r0,r5
	jsr	@r1
	mov	r8,r4
	mov.l	@(12,r8),r1
	mov	r14,r15
	add	#1,r1
	mov.l	r1,@(12,r8)
	lds.l	@r15+,pr
.L_pool_014A:
	.short	0x6EF6
	mov	r9,r0
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0154:
	.long	_L_brbegin_bss_0AC4
.L_pool_0158:
	.long	BrResAllocate
.L_pool_015C:
	.long	BrAddHead
RegistryAddMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r11
	mov	r6,r10
	mov	#0,r8
	cmp/ge	r10,r8
	bt.s	.L_txt_018A
	mov	r5,r9
	mov.l	.L_pool_01A0,r12
.L_txt_017E:
	mov.l	@r9+,r5
	jsr	@r12
	mov	r11,r4
	add	#1,r8
	cmp/ge	r10,r8
	bf	.L_txt_017E
.L_txt_018A:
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
.L_pool_01A0:
	.long	RegistryAdd
RegistryRemove:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r9
	mov.l	@r9,r8
	mov.l	@r8,r2
	tst	r2,r2
	bt.s	.L_txt_01C8
	mov	r15,r14
.L_txt_01BA:
	mov.l	@(8,r8),r1
	cmp/eq	r5,r1
	bt	.L_txt_01C8
	mov	r2,r8
	mov.l	@r8,r2
	tst	r2,r2
	bf	.L_txt_01BA
.L_txt_01C8:
	mov.l	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_01E6
	mov	#0,r0
	mov.l	.L_pool_01F4,r0
	jsr	@r0
	mov	r8,r4
	mov.l	.L_pool_01F8,r1
	mov.l	@(8,r8),r10
	jsr	@r1
	mov	r8,r4
	mov.l	@(12,r9),r1
	mov	r10,r0
	add	#-1,r1
	mov.l	r1,@(12,r9)
.L_txt_01E6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_01F4:
	.long	BrRemove
.L_pool_01F8:
	.long	BrResFree
RegistryRemoveMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
.L_pool_0202:
	.short	0x2FB6
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r12
	mov	r5,r8
	mov	r6,r11
	mov	#0,r10
	cmp/ge	r11,r10
	bt.s	.L_txt_0230
	mov	#0,r9
	mov.l	.L_pool_0248,r13
.L_txt_021E:
	mov.l	@r8+,r5
	jsr	@r13
	mov	r12,r4
	tst	r0,r0
	bt	.L_txt_022A
	add	#1,r10
.L_txt_022A:
	add	#1,r9
	cmp/ge	r11,r9
	bf	.L_txt_021E
.L_txt_0230:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov	r10,r0
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0248:
	.long	RegistryRemove
RegistryFind:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r10
	mov.l	@r10,r8
	mov	r15,r14
	mov.l	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_027C
	mov	r5,r9
	mov.l	.L_pool_02A0,r11
.L_txt_0268:
	mov.l	@(8,r8),r1
	mov.l	@r1,r5
	jsr	@r11
	mov	r9,r4
	tst	r0,r0
	bf	.L_txt_0288
	mov.l	@r8,r8
	mov.l	@r8,r1
	tst	r1,r1
	bf	.L_txt_0268
.L_txt_027C:
	mov.l	@(16,r10),r1
	tst	r1,r1
	bf.s	.L_txt_028C
	mov	#0,r0
	bra	.L_txt_0292
	mov	r14,r15
.L_txt_0288:
	bra	.L_txt_0290
	mov.l	@(8,r8),r0
.L_txt_028C:
	jsr	@r1
	mov	r9,r4
.L_txt_0290:
	mov	r14,r15
.L_txt_0292:
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_02A0:
	.long	NamePatternMatch
RegistryFindMany:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r12
	mov	r6,r10
	mov.l	@r4,r8
	mov	r7,r11
	mov.l	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_02EA
	mov	#0,r9
	mov.l	.L_pool_0300,r13
	cmp/ge	r11,r9
.L_txt_02CA:
	bt	.L_txt_02EA
	mov.l	@(8,r8),r1
	mov.l	@r1,r5
	jsr	@r13
	mov	r12,r4
	tst	r0,r0
	bt	.L_txt_02E0
	mov.l	@(8,r8),r1
	add	#1,r9
	mov.l	r1,@r10
	add	#4,r10
.L_txt_02E0:
	mov.l	@r8,r8
	mov.l	@r8,r1
	tst	r1,r1
	bf.s	.L_txt_02CA
	cmp/ge	r11,r9
.L_txt_02EA:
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
.L_pool_0300:
	.long	NamePatternMatch
RegistryCount:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r5,r10
	tst	r10,r10
	bf.s	.L_txt_031C
	mov	r15,r14
	bra	.L_txt_0340
	mov.l	@(12,r4),r0
.L_txt_031C:
	mov.l	@r4,r8
	mov.l	@r8,r1
	tst	r1,r1
	bt.s	.L_txt_033E
	mov	#0,r9
	mov.l	.L_pool_0350,r11
.L_txt_0328:
	mov.l	@(8,r8),r1
	mov.l	@r1,r5
	jsr	@r11
	mov	r10,r4
	tst	r0,r0
	bt	.L_txt_0336
	add	#1,r9
.L_txt_0336:
	mov.l	@r8,r8
	mov.l	@r8,r1
	tst	r1,r1
	bf	.L_txt_0328
.L_txt_033E:
	mov	r9,r0
.L_txt_0340:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0350:
	.long	NamePatternMatch
RegistryEnum:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r9
	mov	r6,r11
	tst	r9,r9
	bf.s	.L_txt_0390
	mov	r7,r10
	mov.l	@(8,r4),r8
	mov.l	@(4,r8),r1
	tst	r1,r1
	bt.s	.L_txt_03BC
	mov	#0,r0
.L_txt_0378:
	mov.l	@(8,r8),r4
	jsr	@r11
	mov	r10,r5
	tst	r0,r0
	bf	.L_txt_03BC
.L_pool_0382:
	.short	0x5881
	mov.l	@(4,r8),r1
	tst	r1,r1
	bf.s	.L_txt_0378
	mov	#0,r0
	bra	.L_txt_03BC
	nop
.L_txt_0390:
	mov.l	@(8,r4),r8
	mov.l	@(4,r8),r1
	tst	r1,r1
	bt.s	.L_txt_03BC
	mov	#0,r0
	mov.l	.L_pool_03D0,r12
.L_txt_039C:
	mov.l	@(8,r8),r1
	mov.l	@r1,r5
	jsr	@r12
	mov	r9,r4
	tst	r0,r0
	bt	.L_txt_03B2
	mov.l	@(8,r8),r4
	jsr	@r11
	mov	r10,r5
	tst	r0,r0
	bf	.L_txt_03BC
.L_txt_03B2:
	mov.l	@(4,r8),r8
	mov.l	@(4,r8),r1
	tst	r1,r1
	bf.s	.L_txt_039C
	mov	#0,r0
.L_txt_03BC:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_03D0:
	.long	NamePatternMatch

