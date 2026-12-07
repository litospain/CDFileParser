        section SEGA_P

        mov.l   =$060020F0,r0
        mov.l   @r0,r0
        jmp     @r0
        nop
        littab
        end
