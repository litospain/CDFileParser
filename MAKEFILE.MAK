## =====================================================================
## ARCHIVO: makefile.mak (Ubicado en Codigo_Proyecto)
## =====================================================================
ECHO = z:\command.com /c echo
CC = ..\psy_q\ccsh
AS = ..\psy_q\asmsh
LD = ..\psy_q\psylink

INCLUDES = -IC:\SEGALIB\INCLUDE

# Banderas con el path de inclusión relativo a las cabeceras oficiales
CFLAGS = -g -O0 -m2 -c
ASFLAGS = /l /o c+
LDFLAGS = /c /d /m

OBJS = vectores.obj funcdc.obj
LIBS = C:\PSY_Q\LIBCONV\LIB\SEGA_CDC.LIB

# Generación del archivo ejecutable intermedio de PsyQ
patch: patch.lnk $(OBJS) $(LIBS)
	$(LD) $(LDFLAGS) @patch.lnk,patch,patch,patch
	$(LD) /p $(LDFLAGS) @patch.lnk,patch.bin


vectores.obj: vectores.s
	$(AS) $(ASFLAGS) vectores.s,vectores.obj

.c.obj:
	$(ECHO) $(CFLAGS) > incs.tmp
	$(ECHO) $(INCLUDES) >> incs.tmp
	$(CC) @incs.tmp $&.c