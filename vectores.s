; =====================================================================
; ARCHIVO: vectores.s (Ubicado en Codigo_Proyecto)
; =====================================================================
    xdef _tabla_funciones
    
    xref mi_funcion_inicializar
    xref mi_funcion_cdc_leer_directorio
    xref mi_funcion_cdc_cargar_archivo

    xdef instalar_trapa23
    xdef handler_trapa23
    xref trapa23_dispatcher

    section .bss
    section .txt

_tabla_funciones:
    ; Función 1 ($06043708): Entrada al bucle de depuración (4 bytes)
    MOV.L   dir_init, R0
    JMP     @R0
    NOP
    NOP

    ; Función 2 ($0604370C): Mapeada para compatibilidad futura (4 bytes)
    MOV.L   dir_leer, R0
    JMP     @R0
    NOP
    NOP

    ; Función 3 ($06043710): Mapeada para compatibilidad futura (4 bytes)
    MOV.L   dir_cargar, R0
    JMP     @R0

    NOP             ; Delay slot del último JMP (2 bytes)
    NOP             ; Relleno de alineación a 4 bytes (2 bytes)

; ---------------------------------------------------------------------
; Instala _handler_trapa23 en el vector 0x23 usando la BIOS (0x06000300)
; ---------------------------------------------------------------------
instalar_trapa23:
    STS.L   PR, @-R15

    MOV.L   bios_setuint, R0
    MOV.L   @R0, R0             ; Leer puntero real de la rutina en ROM de BIOS
    MOV     #$23, R4            ; Vector 0x23 (TRAPA #$23)
    MOV.L   dir_handler, R5     ; Dirección de nuestro manejador
    JSR     @R0
    NOP

    LDS.L   @R15+, PR
    RTS
    NOP

; ---------------------------------------------------------------------
; Manejador de excepción TRAPA #$23
; Entrada: R0 = código de función, R4..R6 = argumentos
; Salida:  R0 = resultado, R1..R14 intactos
; ---------------------------------------------------------------------
handler_trapa23:
    ; Salvar registros volátiles y de sistema (R0 no se salva porque lleva el retorno)
    MOV.L   R1, @-R15
    MOV.L   R2, @-R15
    MOV.L   R3, @-R15
    MOV.L   R4, @-R15
    MOV.L   R5, @-R15
    MOV.L   R6, @-R15
    MOV.L   R7, @-R15
    STS.L   PR, @-R15
    STS.L   MACH, @-R15
    STS.L   MACL, @-R15

    ; Pasar el código de función (R0) como 4º argumento en R7
    MOV     R0, R7

    ; Llamar a Sint32 trapa23_dispatcher(Sint32 r4, Sint32 r5, Sint32 r6, Sint32 func_id)
    MOV.L   dir_disp, R0
    JSR     @R0
    NOP

    ; Restaurar registros (R0 conserva el valor devuelto por trapa23_dispatcher)
    LDS.L   @R15+, MACL
    LDS.L   @R15+, MACH
    LDS.L   @R15+, PR
    MOV.L   @R15+, R7
    MOV.L   @R15+, R6
    MOV.L   @R15+, R5
    MOV.L   @R15+, R4
    MOV.L   @R15+, R3
    MOV.L   @R15+, R2
    MOV.L   @R15+, R1

    RTE
    NOP

    NOP
    NOP
bios_setuint:
    DC.L    $06000310	;Set System int, not user int $06000300
dir_handler:
    DC.L    handler_trapa23
dir_disp:
    DC.L    trapa23_dispatcher

dir_init:
    DC.L    mi_funcion_inicializar
dir_leer:
    DC.L    mi_funcion_cdc_leer_directorio
dir_cargar:
    DC.L    mi_funcion_cdc_cargar_archivo
