; =====================================================================
; ARCHIVO: ip_boot.s (A very basic AIP)
; =====================================================================


        section SEGA_P		;Function called by sys_sec or bios IDK

        mov.l   =$060020F0,r0	;1rst read ofset
        mov.l   @r0,r0
        jmp     @r0
        nop
        littab			;here goes $060020F0
        end
