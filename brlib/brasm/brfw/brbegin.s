! ==========================================================
! Modulo: brbegin.s (Libreria: brfw)
! ==========================================================

	.global	BrAllocatorSet
	.global	BrBegin
	.global	BrDiagHandlerSet
	.global	BrEnd
	.global	BrFatal
	.global	BrFilesystemSet
	.global	BrResAllocate
	.global	BrResClassAdd
	.global	BrResFree
	.global	RegistryNew
	.global	_BrDefaultAllocator
	.global	_BrDefaultDiagHandler
	.global	_BrDefaultFilesystem
	.global	_BrDefaultMaterial
	.global	_BrDefaultModel
	.global	_L_brbegin_bss_0030
	.global	_L_brbegin_bss_0034
	.global	_L_brbegin_bss_0068
	.global	_L_brbegin_bss_00EC
	.global	_L_brbegin_bss_011C
	.global	_L_brbegin_bss_04BC
	.global	_L_brbegin_bss_0608
	.global	_L_brbegin_bss_063C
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
	.global	_L_brbegin_bss_06A4
	.global	_L_brbegin_bss_06EC
	.global	_L_brbegin_bss_06FC
	.global	_L_brbegin_bss_0AA8
	.global	_L_brbegin_bss_0AB4
	.global	_L_brbegin_bss_0AB8
	.global	_L_brbegin_bss_0ABC
	.global	_L_brbegin_bss_0AC0
	.global	_L_brbegin_bss_0AC4
	.global	_L_brbegin_bss_0AC8
	.global	_L_brbegin_bss_0ACC
	.global	_L_brbegin_bss_0B20
	.global	_L_brbegin_bss_0B24
	.global	_L_brbegin_bss_0B28
	.global	_L_brbegin_bss_0B2C
	.global	_L_brbegin_bss_0B30
	.global	_L_brbegin_rod2_0000
	.global	_L_brbegin_rod2_000C
	.global	_L_brbegin_rod2_0018
	.global	_L_brbegin_rod2_0028
	.global	_L_brbegin_rod2_0030
	.global	_L_brbegin_rod2_0038
	.global	_L_brbegin_rod2_0044
	.global	_L_brbegin_rod2_004C
	.global	_L_brbegin_rod2_0058
	.global	_L_brbegin_rod2_0060
	.global	_L_brbegin_rod2_0068
	.global	_L_brbegin_rod2_0070
	.global	_L_brbegin_rod2_0080
	.global	_L_brbegin_rod2_0094
	.global	_L_brbegin_rod2_009C
	.global	_L_brbegin_rod2_00AC
	.global	_L_brbegin_rod2_00B8
	.global	_L_brbegin_rod2_00C0
	.global	_L_brbegin_rod2_00C8
	.global	_L_brbegin_rod2_00D0
	.global	_L_brbegin_rod2_00DC
	.global	_L_brbegin_rod2_00E4
	.global	_L_brbegin_rod2_00F0
	.global	_L_brbegin_rod2_00FC
	.global	_L_brbegin_rod2_010C
	.global	_L_brbegin_rod2_0114
	.global	_L_brbegin_rod_0000
	.global	_L_brbegin_txt_01D4
	.global	_L_brbegin_txt_01E0
	.global	_L_brbegin_txt_01F8
	.global	_L_brbegin_txt_0204
	.global	_L_brbegin_txt_0228
	.global	__movstr
	.global	fw
	.global	memset

	.section .text
	.align 1
BrBegin:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_00D8,r2
	mov.l	@r2,r1
	tst	r1,r1
	bf.s	.L_txt_001E
	mov	r4,r11
	mov.l	.L_pool_00DC,r1
	mov.l	@r1,r1
	mov.l	r1,@r2
.L_txt_001E:
	mov	r2,r3
	add	#-8,r3
	mov.l	@r3,r1
	tst	r1,r1
	bf	.L_txt_002E
	mov.l	.L_pool_00E0,r1
	mov.l	@r1,r1
	mov.l	r1,@r3
.L_txt_002E:
	add	#-4,r2
	mov.l	@r2,r1
	tst	r1,r1
	bf	.L_txt_003C
	mov.l	.L_pool_00E4,r1
	mov.l	@r1,r1
	mov.l	r1,@r2
.L_txt_003C:
	mov.l	.L_pool_00E8,r2
	mov	#0,r1
	mov.l	.L_pool_00EC,r4
	mov.l	.L_pool_00F0,r8
	jsr	@r8
	mov.l	r1,@r2
	mov.l	.L_pool_00F4,r4
	jsr	@r8
	mov	#0,r9
	mov.l	.L_pool_00F8,r4
	jsr	@r8
	nop
	mov.l	.L_pool_00FC,r4
	jsr	@r8
	nop
	mov.l	.L_pool_0100,r4
	jsr	@r8
	nop
	mov.l	.L_pool_0104,r1
	mov.l	.L_pool_0108,r8
	mov.l	r8,@r1
	mov.l	.L_pool_010C,r2
	mov	r8,r1
	add	#12,r1
	mov.l	r1,@r2
	mov.l	.L_pool_0110,r0
	mov	#22,r6
	mov	#0,r5
	jsr	@r0
	mov	#0,r4
	mov.l	.L_pool_0114,r1
	mov.l	r0,@r1
	mov.l	.L_pool_0118,r10
.L_txt_007E:
	jsr	@r10
	mov	r8,r4
	add	#1,r9
	mov	#25,r1
	cmp/hi	r1,r9
	bf.s	.L_txt_007E
	add	#12,r8
	mov.w	.L_pool_00D4,r5
	mov.l	.L_pool_0114,r1
	mov.l	.L_pool_0110,r0
	mov.l	@r1,r4
	jsr	@r0
	mov	#7,r6
	mov.l	.L_pool_011C,r2
	mov.l	r0,@r2
	mov.l	.L_pool_0120,r5
	mov.l	.L_pool_0124,r1
	mov	r0,r4
	jsr	@r1
	mov	#29,r6
	mov.l	@r2,r1
	mov.w	.L_pool_00D6,r2
	add	r2,r1
	mov.l	@r1,r0
	mov.l	.L_pool_0128,r2
	or	#4,r0
	mov.l	r0,@r1
	mov.l	.L_pool_012C,r1
	mov.l	r1,@r2
	add	#80,r1
	mov.b	@r1,r0
	mov	r14,r15
	or	#4,r0
	mov.b	r0,@r1
	mov.l	.L_pool_0130,r1
	mov.l	r11,@r1
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts
	mov.l	@r15+,r8
.L_pool_00D4:
	.short	0x008C
.L_pool_00D6:
	.short	0x0080
.L_pool_00D8:
	.long	_L_brbegin_bss_0ABC
.L_pool_00DC:
	.long	_BrDefaultDiagHandler
.L_pool_00E0:
	.long	_BrDefaultFilesystem
.L_pool_00E4:
	.long	_BrDefaultAllocator
.L_pool_00E8:
	.long	_L_brbegin_bss_0AC0
.L_pool_00EC:
	.long	_L_brbegin_bss_0640
.L_pool_00F0:
	.long	RegistryNew
.L_pool_00F4:
	.long	_L_brbegin_bss_0654
.L_pool_00F8:
	.long	_L_brbegin_bss_0668
.L_pool_00FC:
	.long	_L_brbegin_bss_067C
.L_pool_0100:
	.long	_L_brbegin_bss_0690
.L_pool_0104:
	.long	_L_brbegin_bss_06EC
.L_pool_0108:
	.long	_L_brbegin_rod_0000
.L_pool_010C:
	.long	_L_brbegin_bss_06FC
.L_pool_0110:
	.long	BrResAllocate
.L_pool_0114:
	.long	_L_brbegin_bss_0AC4
.L_pool_0118:
	.long	BrResClassAdd
.L_pool_011C:
	.long	_L_brbegin_bss_0AC8
.L_pool_0120:
	.long	_BrDefaultModel
.L_pool_0124:
	.long	__movstr
.L_pool_0128:
	.long	_L_brbegin_bss_0ACC
.L_pool_012C:
	.long	_BrDefaultMaterial
.L_pool_0130:
	.long	_L_brbegin_bss_0B30
BrEnd:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov.l	.L_pool_0158,r1
	mov.l	@r1,r4
	mov.l	.L_pool_015C,r1
	jsr	@r1
	mov	r15,r14
	mov.w	.L_pool_0154,r6
	mov.l	.L_pool_0160,r4
	mov.l	.L_pool_0164,r0
	jsr	@r0
	mov	#0,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_0154:
	.short	0x0B34
	.short	0x0000	! raw: .word 0x0000
.L_pool_0158:
	.long	_L_brbegin_bss_0AC4
.L_pool_015C:
	.long	BrResFree
.L_pool_0160:
	.long	fw
.L_pool_0164:
	.long	memset
BrDiagHandlerSet:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_0184,r2
	tst	r4,r4
	bf.s	.L_txt_017C
	mov.l	@r2,r0
	mov.l	.L_pool_0188,r1
	mov.l	@r1,r1
	bra	.L_txt_017E
	mov.l	r1,@r2
.L_txt_017C:
	mov.l	r4,@r2
.L_txt_017E:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
.L_pool_0184:
	.long	_L_brbegin_bss_0ABC
.L_pool_0188:
	.long	_BrDefaultDiagHandler
BrFilesystemSet:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_01A8,r2
	tst	r4,r4
	bf.s	.L_txt_01A0
	mov.l	@r2,r0
	mov.l	.L_pool_01AC,r1
	mov.l	@r1,r1
	bra	.L_txt_01A2
	mov.l	r1,@r2
.L_txt_01A0:
	mov.l	r4,@r2
.L_txt_01A2:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
.L_pool_01A8:
	.long	_L_brbegin_bss_0AB4
.L_pool_01AC:
	.long	_BrDefaultFilesystem
BrAllocatorSet:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	.L_pool_01CC,r2
	tst	r4,r4
	bf.s	.L_txt_01C4
	mov.l	@r2,r0
	mov.l	.L_pool_01D0,r1
	mov.l	@r1,r1
	bra	.L_txt_01C6
	mov.l	r1,@r2
.L_txt_01C4:
	mov.l	r4,@r2
.L_txt_01C6:
	mov	r14,r15
	rts
	mov.l	@r15+,r14
.L_pool_01CC:
	.long	_L_brbegin_bss_0AB8
.L_pool_01D0:
	.long	_BrDefaultAllocator
_L_brbegin_txt_01D4:
	mov.l	r14,@-r15
	mov	r15,r14
	mov.l	@r15+,r14
	rts
	mov	#0,r0
	.short	0x0000	! raw: .word 0x0000
_L_brbegin_txt_01E0:
	ldc	r9,r6_bank
	add	#97,r6
	mov.b	@r6+,r12
	mov.l	r6,@-r0
	extu.b	r6,r9
	mov.b	@r2,r5
	add	#121,r3
	add	#116,r3
	extu.w	r6,r5
	.short	0x2063	! raw: .word 0x2063
	extu.b	r6,r1
	mov.b	@r0,r12
_L_brbegin_txt_01F8:
	mov.w	@r6+,r4
	mov.l	@r6+,r6
	extu.b	r6,r9
	exts.b	r2,r5
	mov.b	@r0,r3
	.short	0x0000	! raw: .word 0x0000
_L_brbegin_txt_0204:
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	mov	r15,r14
	mov.l	.L_pool_021C,r6
	mov.l	.L_pool_0220,r4
	mov.l	.L_pool_0224,r1
	jsr	@r1
	mov	#20,r5
	mov	r14,r15
	lds.l	@r15+,pr
	rts
	mov.l	@r15+,r14
.L_pool_021C:
	.long	_L_brbegin_txt_01E0
.L_pool_0220:
	.long	_L_brbegin_txt_01F8
.L_pool_0224:
	.long	BrFatal
_L_brbegin_txt_0228:
	.short	0x4E75	! raw: .word 0x4e75
	extu.b	r6,r12
	mov.l	r4,@-r0
	extu.b	r6,r9
	mov	r7,r5
	add	#115,r9
	add	#101,r4
	mov.b	@r0,r13

	.section .rodata
	.align 2
_L_brbegin_rod_0000:
	.long	_L_brbegin_rod2_0114
	.byte	0x12
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_010C
	.byte	0x16
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00FC
	.byte	0x14
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00F0
	.byte	0x01
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00E4
	.byte	0x02
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00DC
	.byte	0x03
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00D0
	.byte	0x04
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00C8
	.byte	0x05
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00C0
	.byte	0x06
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00B8
	.byte	0x07
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_00AC
	.byte	0x08
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_009C
	.byte	0x09
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0094
	.byte	0x0A
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0080
	.byte	0x0B
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0070
	.byte	0x0C
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0068
	.byte	0x0D
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0060
	.byte	0x0E
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0058
	.byte	0x0F
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_004C
	.byte	0x10
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0044
	.byte	0x11
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0038
	.byte	0x13
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0030
	.byte	0x15
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0028
	.byte	0x17
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0018
	.byte	0x18
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_000C
	.byte	0x19
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.long	_L_brbegin_rod2_0000
	.byte	0x80
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00

	.section .rodata
	.align 2
_L_brbegin_rod2_0000:
	.byte	0x41
	.byte	0x50
	.byte	0x50
	.byte	0x4C
	.byte	0x49
	.byte	0x43
	.byte	0x41
	.byte	0x54
	.byte	0x49
	.byte	0x4F
	.byte	0x4E
	.byte	0x00
_L_brbegin_rod2_000C:
	.byte	0x44
	.byte	0x41
	.byte	0x54
	.byte	0x41
	.byte	0x46
	.byte	0x49
	.byte	0x4C
	.byte	0x45
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0018:
	.byte	0x52
	.byte	0x45
	.byte	0x4E
	.byte	0x44
	.byte	0x45
	.byte	0x52
	.byte	0x5F
	.byte	0x4D
	.byte	0x41
	.byte	0x54
	.byte	0x45
	.byte	0x52
	.byte	0x49
	.byte	0x41
	.byte	0x4C
	.byte	0x00
_L_brbegin_rod2_0028:
	.byte	0x50
	.byte	0x4F
	.byte	0x4F
	.byte	0x4C
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0030:
	.byte	0x46
	.byte	0x49
	.byte	0x4C
	.byte	0x45
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0038:
	.byte	0x54
	.byte	0x52
	.byte	0x41
	.byte	0x4E
	.byte	0x53
	.byte	0x46
	.byte	0x4F
	.byte	0x52
	.byte	0x4D
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0044:
	.byte	0x53
	.byte	0x54
	.byte	0x52
	.byte	0x49
	.byte	0x4E
	.byte	0x47
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_004C:
	.byte	0x43
	.byte	0x4C
	.byte	0x49
	.byte	0x50
	.byte	0x5F
	.byte	0x50
	.byte	0x4C
	.byte	0x41
	.byte	0x4E
	.byte	0x45
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0058:
	.byte	0x42
	.byte	0x4F
	.byte	0x55
	.byte	0x4E
	.byte	0x44
	.byte	0x53
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0060:
	.byte	0x43
	.byte	0x41
	.byte	0x4D
	.byte	0x45
	.byte	0x52
	.byte	0x41
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0068:
	.byte	0x4C
	.byte	0x49
	.byte	0x47
	.byte	0x48
	.byte	0x54
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0070:
	.byte	0x50
	.byte	0x52
	.byte	0x45
	.byte	0x50
	.byte	0x41
	.byte	0x52
	.byte	0x45
	.byte	0x44
	.byte	0x5F
	.byte	0x46
	.byte	0x41
	.byte	0x43
	.byte	0x45
	.byte	0x53
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0080:
	.byte	0x50
	.byte	0x52
	.byte	0x45
	.byte	0x50
	.byte	0x41
	.byte	0x52
	.byte	0x45
	.byte	0x44
	.byte	0x5F
	.byte	0x56
	.byte	0x45
	.byte	0x52
	.byte	0x54
	.byte	0x49
	.byte	0x43
	.byte	0x45
	.byte	0x53
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0094:
	.byte	0x41
	.byte	0x43
	.byte	0x54
	.byte	0x4F
	.byte	0x52
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_009C:
	.byte	0x4D
	.byte	0x41
	.byte	0x54
	.byte	0x45
	.byte	0x52
	.byte	0x49
	.byte	0x41
	.byte	0x4C
	.byte	0x5F
	.byte	0x49
	.byte	0x4E
	.byte	0x44
	.byte	0x45
	.byte	0x58
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00AC:
	.byte	0x4D
	.byte	0x41
	.byte	0x54
	.byte	0x45
	.byte	0x52
	.byte	0x49
	.byte	0x41
	.byte	0x4C
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00B8:
	.byte	0x4D
	.byte	0x4F
	.byte	0x44
	.byte	0x45
	.byte	0x4C
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00C0:
	.byte	0x47
	.byte	0x52
	.byte	0x4F
	.byte	0x55
	.byte	0x50
	.byte	0x53
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00C8:
	.byte	0x46
	.byte	0x41
	.byte	0x43
	.byte	0x45
	.byte	0x53
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00D0:
	.byte	0x56
	.byte	0x45
	.byte	0x52
	.byte	0x54
	.byte	0x49
	.byte	0x43
	.byte	0x45
	.byte	0x53
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00DC:
	.byte	0x50
	.byte	0x49
	.byte	0x58
	.byte	0x45
	.byte	0x4C
	.byte	0x53
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00E4:
	.byte	0x50
	.byte	0x49
	.byte	0x58
	.byte	0x45
	.byte	0x4C
	.byte	0x4D
	.byte	0x41
	.byte	0x50
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00F0:
	.byte	0x53
	.byte	0x43
	.byte	0x52
	.byte	0x41
	.byte	0x54
	.byte	0x43
	.byte	0x48
	.byte	0x2C
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_00FC:
	.byte	0x52
	.byte	0x45
	.byte	0x53
	.byte	0x4F
	.byte	0x55
	.byte	0x52
	.byte	0x43
	.byte	0x45
	.byte	0x5F
	.byte	0x43
	.byte	0x4C
	.byte	0x41
	.byte	0x53
	.byte	0x53
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_010C:
	.byte	0x41
	.byte	0x4E
	.byte	0x43
	.byte	0x48
	.byte	0x4F
	.byte	0x52
	.byte	0x00
	.byte	0x00
_L_brbegin_rod2_0114:
	.byte	0x52
	.byte	0x45
	.byte	0x47
	.byte	0x49
	.byte	0x53
	.byte	0x54
	.byte	0x52
	.byte	0x59
	.byte	0x00
	.byte	0x00
	.byte	0x00
	.byte	0x00

	.section .data
	.align 2
	.byte	0x24
	.byte	0x49
	.byte	0x64
	.byte	0x3A
	.byte	0x20
	.byte	0x64
	.byte	0x65
	.byte	0x66
	.byte	0x66
	.byte	0x69
	.byte	0x6C
	.byte	0x65
	.byte	0x2E
	.byte	0x63
	.byte	0x20
	.byte	0x31
	.byte	0x2E
	.byte	0x33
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
	.byte	0x37
	.byte	0x3A
	.byte	0x35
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

	.section .bss
	.align 2
fw:
	.space	48
_L_brbegin_bss_0030:
	.space	4
_L_brbegin_bss_0034:
	.space	52
_L_brbegin_bss_0068:
	.space	132
_L_brbegin_bss_00EC:
	.space	48
_L_brbegin_bss_011C:
	.space	928
_L_brbegin_bss_04BC:
	.space	332
_L_brbegin_bss_0608:
	.space	52
_L_brbegin_bss_063C:
	.space	4
_L_brbegin_bss_0640:
	.space	16
_L_brbegin_bss_0650:
	.space	4
_L_brbegin_bss_0654:
	.space	16
_L_brbegin_bss_0664:
	.space	4
_L_brbegin_bss_0668:
	.space	16
_L_brbegin_bss_0678:
	.space	4
_L_brbegin_bss_067C:
	.space	16
_L_brbegin_bss_068C:
	.space	4
_L_brbegin_bss_0690:
	.space	16
_L_brbegin_bss_06A0:
	.space	4
_L_brbegin_bss_06A4:
	.space	72
_L_brbegin_bss_06EC:
	.space	16
_L_brbegin_bss_06FC:
	.space	940
_L_brbegin_bss_0AA8:
	.space	12
_L_brbegin_bss_0AB4:
	.space	4
_L_brbegin_bss_0AB8:
	.space	4
_L_brbegin_bss_0ABC:
	.space	4
_L_brbegin_bss_0AC0:
	.space	4
_L_brbegin_bss_0AC4:
	.space	4
_L_brbegin_bss_0AC8:
	.space	4
_L_brbegin_bss_0ACC:
	.space	84
_L_brbegin_bss_0B20:
	.space	4
_L_brbegin_bss_0B24:
	.space	4
_L_brbegin_bss_0B28:
	.space	4
_L_brbegin_bss_0B2C:
	.space	4
_L_brbegin_bss_0B30:
	.space	4

