; =====================================================================
;  SEGA SATURN SYSTEM ID (IP.BIN HEADER - 256 BYTES EXACTOS)
;  Sintaxis PsyQ ASMSH: asmsh SYS_ID.ASM -o SYS_ID.OBJ
; =====================================================================

        section SEGA_ID

        ; 0x0000: Hardware ID (16 bytes)
        dc.b    "SEGA SEGASATURN "

        ; 0x0010: Maker ID (16 bytes)
        dc.b    "SEGA ENTERPRISES"

        ; 0x0020: Product Number & Version (16 bytes)
        dc.b    "T-00000G  V1.000"

        ; 0x0030: Release Date & Device Info (16 bytes)
        dc.b    "19960101CD-1/1  "

        ; 0x0040: Compatible Area Symbols - Region Free (16 bytes)
        dc.b    "JTUE            "

        ; 0x0050: Compatible Peripherals (16 bytes)
        dc.b    "J               "

        ; 0x0060: Game Title (112 bytes = 7 bloques de 16 caracteres)
        dc.b    "ALLEY           "
        dc.b    "                "
        dc.b    "                "
        dc.b    "                "
        dc.b    "                "
        dc.b    "                "
        dc.b    "                "

        ; 0x00D0: Reserved (16 bytes en cero)
        dc.l    $00000000
        dc.l    $00000000
        dc.l    $00000000
        dc.l    $00000000

        ; 0x00E0: IP Size
        dc.l    $00001000

        ; 0x00E4: Reserved
        dc.l    $00000000

        ; 0x00E8: Master SH-2 Stack Pointer (0 = BIOS default $06002000)
        dc.l    $00000000

        ; 0x00EC: Slave SH-2 Stack Pointer (0 = BIOS default)
        dc.l    $00000000

        ; 0x00F0: First Read Address (donde la BIOS carga 0.BIN)
        dc.l    $06075018

        ; 0x00F4: First Read Size (64 KB fijos = $00010000)
        dc.l    $00010000

        ; 0x00F8 - 0x00FF: Reserved
        dc.l    $00000000
        dc.l    $00000000

        end
