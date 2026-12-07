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
IPOBJS = sys_id.obj ip_boot.obj
LIBS = C:\PSY_Q\LIBCONV\LIB\SEGA_CDC.LIB

# Generación del ejecutable del parche (1st Read File -> 0.BIN en $06075018)
patch: patch.lnk $(OBJS) $(LIBS)
	$(LD) $(LDFLAGS) @patch.lnk,patch,patch,patch
	$(LD) /p $(LDFLAGS) @patch.lnk,patch.bin

# Generación del sector de arranque IP.BIN (32 KB en $06002000)
ip.bin: ip.lnk $(IPOBJS)
	$(LD) /p $(LDFLAGS) @ip.lnk,ip.bin

vectores.obj: vectores.s
	$(AS) $(ASFLAGS) vectores.s,vectores.obj

sys_id.obj: sys_id.s
	$(AS) $(ASFLAGS) sys_id.s,sys_id.obj

ip_boot.obj: ip_boot.s
	$(AS) $(ASFLAGS) ip_boot.s,ip_boot.obj

.c.obj:
	$(ECHO) $(CFLAGS) > incs.tmp
	$(ECHO) $(INCLUDES) >> incs.tmp
	$(CC) @incs.tmp $&.c
