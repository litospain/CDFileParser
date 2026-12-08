! ==========================================================
! Modulo: resource.s (Libreria: brfw)
! ==========================================================

	.global	BrMemAllocate
	.global	BrMemFree
	.global	BrResAdd
	.global	BrResAllocate
	.global	BrResCheck
	.global	BrResChildEnum
	.global	BrResClass
	.global	BrResFree
	.global	BrResRemove
	.global	BrResSize
	.global	BrResSizeTotal
	.global	BrResStrDup
	.global	BrSimpleAddHead
	.global	BrSimpleNewList
	.global	BrSimpleRemove
	.global	_L_brbegin_bss_06A4
	.global	_L_resource_txt_0000
	.global	_L_resource_txt_0010
	.global	_L_resource_txt_00D0
	.global	_L_resource_txt_0254
	.global	__ashiftrt_r4_8
	.global	strcpy
	.global	strlen

	.section .text
	.align 1
_L_resource_txt_0000:
	mov.l	r14,@-r15
	mov	r15,r14
	add	#39,r4
	mov	#-16,r1
	mov	r4,r0
	mov.l	@r15+,r14
	rts
	and	r1,r0
_L_resource_txt_0010:
	mov.l	r14,@-r15
	mov	r4,r2
	add	#-4,r2
	mov.l	@r2,r1
	tst	r1,r1
	bf.s	.L_txt_0028
	mov	r15,r14
.L_txt_001E:
	mov	r2,r4
	add	#-4,r2
	mov.l	@r2,r1
	tst	r1,r1
	bt	.L_txt_001E
.L_txt_0028:
	mov	r4,r0
	mov	r14,r15
	mov.l	@r15+,r14
	rts
	add	#-24,r0
	.short	0x0000	! raw: .word 0x0000
BrResAllocate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r11
	mov	r5,r10
	mov	r6,r8
	mov	r10,r1
	add	#31,r1
	mov	r1,r10
	shlr2	r10
	shlr	r10
	extu.b	r8,r5
	mov	r10,r4
	shll2	r4
	add	r4,r4
	mov.l	.L_pool_00B0,r0
	jsr	@r0
	add	#15,r4
	mov	r0,r9
	mov	r9,r3
	add	#12,r3
	mov.b	r8,@r3
	mov.l	.L_pool_00B4,r1
	mov	r10,r7
	and	r1,r7
	mov.l	@r3,r1
	mov.l	.L_pool_00B8,r2
	mov	r9,r4
	and	r2,r1
	or	r7,r1
	mov.l	r1,@r3
	mov.l	.L_pool_00BC,r1
	jsr	@r1
	add	#8,r4
	mov.l	.L_pool_00C0,r1
	mov.l	r1,@(20,r9)
	tst	r11,r11
	bt.s	.L_txt_009A
	mov.l	r9,@(16,r9)
	mov.l	.L_pool_00C4,r0
	jsr	@r0
	mov	r11,r4
	mov	r0,r4
	add	#8,r4
	mov.l	.L_pool_00C8,r1
	jsr	@r1
	mov	r9,r5
.L_txt_009A:
	mov.l	.L_pool_00CC,r0
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_00B0:
	.long	BrMemAllocate
.L_pool_00B4:
	.long	0x00FFFFFF
.L_pool_00B8:
	.long	0xFF000000
.L_pool_00BC:
	.long	BrSimpleNewList
.L_pool_00C0:
	.long	0xDEADBEEF
.L_pool_00C4:
	.long	_L_resource_txt_0010
.L_pool_00C8:
	.long	BrSimpleAddHead
.L_pool_00CC:
	.long	_L_resource_txt_0000
_L_resource_txt_00D0:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r4,r9
	mov.l	@(8,r9),r4
	tst	r4,r4
	bt.s	.L_txt_00F8
	mov	r15,r14
	mov.l	.L_pool_0154,r10
	mov.l	.L_pool_0158,r8
.L_txt_00EA:
	jsr	@r10
	nop
	jsr	@r8
	mov	r0,r4
	mov.l	@(8,r9),r4
	tst	r4,r4
	bf	.L_txt_00EA
.L_txt_00F8:
	mov.l	@(4,r9),r1
	tst	r1,r1
	bt.s	.L_txt_0108
	mov	r9,r4
	mov.l	.L_pool_0154,r0
	jsr	@r0
	mov	r9,r4
	mov	r9,r4
.L_txt_0108:
	add	#12,r4
	mov.b	@r4,r1
	extu.b	r1,r11
	mov	r11,r0
.L_txt_0110:
	shll2	r0
	mov.l	.L_pool_015C,r1
	mov.l	@(r0,r1),r10
	mov.l	@(8,r10),r1
	tst	r1,r1
	bt	.L_txt_0136
	mov.l	@r4,r4
	mov.l	.L_pool_0160,r1
	mov.l	.L_pool_0164,r0
	jsr	@r1
	shll8	r4
	mov	r4,r8
	jsr	@r0
	mov	r9,r4
	mov	r8,r6
	mov	r11,r5
	mov.l	@(8,r10),r1
	jsr	@r1
	mov	r0,r4
.L_txt_0136:
	mov	#1,r1
	mov.l	r1,@(20,r9)
	mov	#0,r1
	mov.l	r1,@(16,r9)
	mov.l	.L_pool_0168,r1
	jsr	@r1
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_0154:
	.long	BrSimpleRemove
.L_pool_0158:
	.long	_L_resource_txt_00D0
.L_pool_015C:
	.long	_L_brbegin_bss_06A4
.L_pool_0160:
	.long	__ashiftrt_r4_8
.L_pool_0164:
	.long	_L_resource_txt_0000
.L_pool_0168:
	.long	BrMemFree
BrResFree:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0184,r0
	jsr	@r0
	mov	r15,r14
	mov.l	.L_pool_0188,r1
	jsr	@r1
	mov	r0,r4
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0184:
	.long	_L_resource_txt_0010
.L_pool_0188:
	.long	_L_resource_txt_00D0
BrResAdd:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r11
	mov.l	.L_pool_01D4,r8
	jsr	@r8
	mov	r11,r4
	mov	r0,r10
	jsr	@r8
	mov	r9,r4
	mov.l	@(4,r10),r1
	tst	r1,r1
	bt.s	.L_txt_01B8
	mov	r0,r8
	mov.l	.L_pool_01D8,r0
	jsr	@r0
	mov	r10,r4
.L_txt_01B8:
	mov	r8,r4
	add	#8,r4
	mov.l	.L_pool_01DC,r1
	jsr	@r1
	mov	r10,r5
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r11,r0
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_01D4:
	.long	_L_resource_txt_0010
.L_pool_01D8:
	.long	BrSimpleRemove
.L_pool_01DC:
	.long	BrSimpleAddHead
BrResRemove:
	mov.l	r8,@-r15
.L_pool_01E2:
	.short	0x2FE6
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_0204,r0
	jsr	@r0
	mov	r4,r8
	mov	r0,r1
	mov.l	.L_pool_0208,r0
	jsr	@r0
	mov	r1,r4
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov	r8,r0
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_0204:
	.long	_L_resource_txt_0010
.L_pool_0208:
	.long	BrSimpleRemove
BrResClass:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0228,r0
	jsr	@r0
	mov	r15,r14
	mov	r0,r1
	mov	r14,r15
	lds.l	@r15+,pr
	add	#12,r1
	mov.b	@r1,r1
	mov.l	@r15+,r14
	rts
	extu.b	r1,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0228:
	.long	_L_resource_txt_0010
BrResSize:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_024C,r0
	jsr	@r0
	mov	r15,r14
	mov.l	.L_pool_0250,r1
	mov.l	@(12,r0),r4
	mov	r14,r15
	jsr	@r1
	shll8	r4
	lds.l	@r15+,pr
	mov	r4,r0
	mov.l	@r15+,r14
	shll2	r0
	rts
	add	r0,r0
.L_pool_024C:
	.long	_L_resource_txt_0010
.L_pool_0250:
	.long	__ashiftrt_r4_8
_L_resource_txt_0254:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov.l	.L_pool_0284,r0
	jsr	@r0
	mov	r5,r8
.L_pool_0266:
	.short	0x6103
	shll2	r1
	add	r1,r8
	mov.l	.L_pool_0288,r5
	mov.l	.L_pool_028C,r0
	mov	r8,r6
	jsr	@r0
	mov	r9,r4
	mov	r14,r15
	lds.l	@r15+,pr
.L_pool_027A:
	.short	0x6EF6
	mov.l	@r15+,r9
	mov.l	@r15+,r8
	rts
	mov	#0,r0
.L_pool_0284:
	.long	BrResSize
.L_pool_0288:
	.long	_L_resource_txt_0254
.L_pool_028C:
	.long	BrResChildEnum
BrResSizeTotal:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-4,r15
.L_pool_0296:
	.short	0x6EF3
	mov	#0,r1
	mov.l	r1,@r14
	mov.l	.L_pool_02AC,r0
.L_pool_029E:
	.short	0x400B
	mov	r14,r5
	mov.l	@r14+,r0
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_02AC:
	.long	_L_resource_txt_0254
BrResChildEnum:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r5,r10
	mov.l	.L_pool_02F8,r0
	jsr	@r0
	mov	r6,r9
	mov.l	@(8,r0),r8
	tst	r8,r8
	bt.s	.L_txt_02E6
	mov	#0,r0
	mov.l	.L_pool_02FC,r11
.L_txt_02D0:
	jsr	@r11
	mov	r8,r4
	mov	r9,r5
	jsr	@r10
	mov	r0,r4
	tst	r0,r0
	bf	.L_txt_02E6
	mov.l	@r8,r8
	tst	r8,r8
	bf.s	.L_txt_02D0
	mov	#0,r0
.L_txt_02E6:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
	.short	0x0000	! raw: .word 0x0000
.L_pool_02F8:
	.long	_L_resource_txt_0010
.L_pool_02FC:
	.long	_L_resource_txt_0000
BrResCheck:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0328,r0
	jsr	@r0
	mov	r15,r14
	mov.l	@(16,r0),r1
	cmp/eq	r0,r1
	bf.s	.L_txt_031C
	mov	#0,r3
	mov.l	@(20,r0),r2
	mov.l	.L_pool_032C,r1
	cmp/eq	r1,r2
	bf	.L_txt_031C
	movt	r3
.L_txt_031C:
	mov	r14,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	rts
	mov	r3,r0
	.short	0x0000	! raw: .word 0x0000
.L_pool_0328:
	.long	_L_resource_txt_0010
.L_pool_032C:
	.long	0xDEADBEEF
BrResStrDup:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov	r4,r9
	mov	r5,r8
	mov.l	.L_pool_0368,r0
	jsr	@r0
	mov	r8,r4
	mov	r0,r5
	add	#1,r5
	mov.l	.L_pool_036C,r0
	mov	#17,r6
	jsr	@r0
	mov	r9,r4
	mov	r0,r9
	mov.l	.L_pool_0370,r0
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
.L_pool_0368:
	.long	strlen
.L_pool_036C:
	.long	BrResAllocate
.L_pool_0370:
	.long	strcpy

