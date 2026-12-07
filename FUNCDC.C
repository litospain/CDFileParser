/* =====================================================================
   ARCHIVO: funciones_cdc.c (Controlado 100% por variables en RAM)
   ===================================================================== */
#include "sega_cdc.h"

// Macro para forzar lectura fÃ­sica directa ignorando la cachÃ© de 4KB del SH-2
#define SIN_CACHE(addr) ((volatile Uint32 *)((Uint32)(addr) | 0x20000000))
#define READBUFF(dest, size) ReadBuff( (dest), (size), &PosR, &PosW, Buffer, puerto_fifo)
#define SEEKBUFF(size) ReadBuff( NULL, (size), &PosR, &PosW, Buffer, puerto_fifo)
#define STRINGSEARCH(FileName,Len) StringSearch((Uint8 *)Buffer, NameLen, PosR, (FileName), (Len))

// 1. VARIABLES DE ENTRADA (ModifÃ­calas a mano en el visor de RAM de Yabause)
volatile Uint32 depurador_comando = 99;
volatile Sint32 param_1           = -1; // Sustituye a R4 (por defecto -1 / CDC_NUL_FID)
volatile Sint32 param_2           = 0;  // Sustituye a R5

// 2. VARIABLES DE SALIDA (Resultados devueltos por el CD Block)
volatile Sint32 resultado_err         = 0;
volatile Sint32 resultado_scope_fid   = 0;
volatile Sint32 resultado_scope_num   = 0;
volatile Bool   resultado_scope_drend = 0;
volatile Sint32 num_sectores = 0;
volatile char FileName[64]= "C:\\DATA\\GRAPHICS\\COMMBUNK\\ROOMDATA\\R43B.DAT";
volatile Uint8 SearchLen = 12;
volatile Bool IsDir= 1;
volatile Sint32 ReturnFID = 0;
volatile Sint32 ReturnHND = 0;
volatile Sint32 BytesRead = 0;
volatile Uint16 IRQState = 0;

volatile Sint32 failed_opens = 0;
volatile char   last_failed_path[64] = "";

extern void instalar_trapa23(void);
void arrancar_juego_cd(void);

CdcFile         archivo_resultado;

void ReadBuff(void *dest, Sint32 size, Sint32 *PosR, Sint32 *PosW, Uint32 *Buffer,volatile Uint32 *puerto_fifo)
{
              Sint32 Feed=0;
              Sint32 i;
              Feed = (((size-1) + *PosR - *PosW) >> 2) + 1;
              for (i = 0; i < Feed; i++) {
                  Buffer[((*PosW + (i * 4)) & 0x1F) >> 2] = *puerto_fifo;
              }
              *PosW += i * 4;
              if(dest){ //dest not NULL, if dest null acts like a seek
                        for (i = 0; i < size; i++) {
                            ((Uint8 *)dest)[i] = ((Uint8 *)Buffer)[(*PosR + i) & 0x1F];
                        }
              }
              *PosR += size;
}

/*
  NameLen es lo que ocupa el nombre en el buffer circular, viene del CD
  PosR es la posicion de lectura en el bufer circular, el nombre ya esta en el buffer, y la PosR por delante del nombre
  FileName es el nombre que buscamos
  Len es la longitud del nombre que estamos buscando
*/
Bool StringSearch(Uint8 *Buffer, Uint8 NameLen, Sint32 PosR,const char *FileName, Uint8 Len){
      Uint8 i;
      char TmpChar;
      
      if (NameLen < Len) {
         return 0;
         } 
      else {
      for (i = 0; i < Len; i++) {
          TmpChar = FileName[i];

          if (TmpChar >= 'a' && TmpChar <= 'z') {
             TmpChar -= 32; /* Mayúsculas */
             }
          if (TmpChar != (char)Buffer[(PosR - NameLen + i) & 0x1F]) {
            return 0;
            }
          }
          }

    /* Si las 'token_len' letras coinciden, validamos que en la ISO termine ahí o siga un ';1' */
    if (NameLen == Len || Buffer[(PosR - NameLen + Len) & 0x1F] == ';') return 1; /* ¡COINCIDENCIA EXACTA! */
    return 0;
}

/* =====================================================================
   CONSTANTES Y ESTRUCTURAS DEL SISTEMA DE ARCHIVOS (POOL DE 24 HANDLES)
   ===================================================================== */
#define MAX_OPEN_FILES 24

#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2

typedef struct {
    Sint32 start_fad;     /* FAD del archivo en CD (-1 = ranura libre) */
    Sint32 size;          /* Tamaño total del archivo en bytes */
    Sint32 cursor;        /* Posición lógica actual en bytes (seek/read) */
    Sint32 buf_start_sct; /* Índice del primer sector cargado actualmente en este búfer */
    Bool   is_reading;    /* TRUE (1) si hay un CDC_ReadFile activo o pausado por BFUL */
} SatFile;

/* Pool estático de 24 archivos (cada índice 0..23 corresponde a su filtro y partición) */
SatFile open_files[MAX_OPEN_FILES];
Bool    fs_initialized = 0;

/* Inicializa el pool de descriptores la primera vez que se abre un archivo */
static void InitFilePool(void)
{
    Sint32 i;
    if (!fs_initialized) {
        for (i = 0; i < MAX_OPEN_FILES; i++) {
            open_files[i].start_fad = -1;
            open_files[i].size = 0;
            open_files[i].cursor = 0;
            open_files[i].buf_start_sct = 0;
            open_files[i].is_reading = 0;
        }
        fs_initialized = 1;
    }
}

/* =====================================================================
   NAVEGACIÓN EN DIRECTORIO ISO 9660 MEDIANTE ANILLO CIRCULAR DE 32B
   ===================================================================== */
Sint32 PointToPath(Sint32 bufno, const char *FileName, Uint8 SearchLen, Bool IsDir, Sint32 *out_size, Sint32 *out_fad)
{
    Uint32 Buffer[8];      /* 32 bytes circulares en pila (máscara de byte 0x1F) */
    Sint32 PosR = 0;
    Sint32 PosW = 0;
    Uint8  EntryLen;
    Uint8  Flags;
    Uint8  IsoNameLen;
    Uint8  EsDirIso;
    Uint32 FileSizeBE = 0;
    Uint32 DirSize = 0;
    //Uint8 *destino_ram = (Uint8 *)0x06050000;
    volatile Uint32 *puerto_fifo;
    Sint32 cdwid = 0;
    Sint32 FileFID = 0;
    Uint32 FileLbaBE = 0;

    /* 1. Vaciar sectores residuales de la partición asignada */
    CDC_ClrHirqReq( CDC_HIRQ_EHST);
    if ( CDC_DelSctData( bufno, 0, CDC_SNUM_END) == CDC_ERR_OK) {
       while (( CDC_GetHirqReq() & CDC_HIRQ_EHST) == 0) {
              __asm__("nop");
    }
}

    /* 2. Leer los sectores crudos del directorio activo (FID 0) hacia la partición bufno */
    CDC_ClrHirqReq(CDC_HIRQ_EFLS);
    resultado_err = CDC_ReadFile(bufno, 0, 0);
    if (resultado_err != CDC_ERR_OK) return -1;
    while ((CDC_GetHirqReq() & CDC_HIRQ_EFLS) == 0) {
        __asm__("nop");
    }

    resultado_err = CDC_GetSctNum(bufno, (Sint32 *)&num_sectores);
    if (resultado_err != CDC_ERR_OK || num_sectores <= 0) return -1;

    /* 3. Preparar extracción y borrado de todos los sectores del directorio */
    resultado_err = CDC_GetdelSctData(bufno, 0, num_sectores);
    if (resultado_err != CDC_ERR_OK) return -1;
    while (CDC_DataReady(CDC_DRDY_GET) != CDC_ERR_OK) {
        __asm__("nop");
    }

    DirSize = (Uint32)num_sectores << 11; /* num_sectores * 2048 */
    puerto_fifo = CDC_GetDataPtr();

    /* 4. Recorrer entradas ISO 9660 */
    while (PosR < (Sint32)DirSize)
    {
        Sint32 EntryStart = PosR;

        /* Offset 0x00: Longitud del registro (0 = relleno hasta final de sector) */
        READBUFF(&EntryLen, 1);
        if (EntryLen == 0) {
            SEEKBUFF(0x800 - (PosR & 0x7FF));
            continue;
        }
        
        /* Offset 0x01..0x05 (5 bytes) -> Leer LBA Big-Endian en offset 0x06..0x09 (4 bytes) */
        SEEKBUFF(0x05);
        READBUFF(&FileLbaBE, 4);

        /* Offset 0x0A..0x0D (4 bytes) -> Leer tamaño Big-Endian en offset 0x0E..0x11 (4 bytes) */
        SEEKBUFF(0x04);
        READBUFF(&FileSizeBE, 4);

        /* Offset 0x12..0x18 (7 bytes) -> Leer Flags en offset 0x19 (1 byte) */
        SEEKBUFF(0x07);
        READBUFF(&Flags, 1);

        /* Offset 0x1A..0x1F (6 bytes) -> Leer IsoNameLen en offset 0x20 (1 byte) */
        SEEKBUFF(0x06);
        READBUFF(&IsoNameLen, 1);

        /* Offset 0x21...: Extraer nombre y comprobar coincidencia */
        //READBUFF(destino_ram, IsoNameLen);
        SEEKBUFF(IsoNameLen);   /*El nombre se queda en el buffer circular, string search lo busca ahí*/
        EsDirIso = (Flags & CDC_ATR_DIRFG) ? 1 : 0;

        if (StringSearch((Uint8 *)Buffer, IsoNameLen, PosR, FileName, SearchLen)) {
            //destino_ram[IsoNameLen] = 0;
            //destino_ram[IsoNameLen + 1] = (Uint8)FileFID;
            resultado_err = CDC_DataEnd(&cdwid); /* Obligatorio cerrar FIFO antes de salir */

            if (EsDirIso != (IsDir ? 1 : 0)) {
                return -1; /* Coincide el nombre, pero no el tipo (archivo vs carpeta) */
            }
            if (IsDir) {
                CDC_ClrHirqReq(CDC_HIRQ_EFLS);
                resultado_err = CDC_ChgDir(bufno, FileFID);
                if (resultado_err != CDC_ERR_OK) return -1;
                while ((CDC_GetHirqReq() & CDC_HIRQ_EFLS) == 0) {
                    __asm__("nop");
                }
            } else if (out_size) {
                *out_size = (Sint32)FileSizeBE;   /*Es el tamaño del archivo que hemos encontrado*/
                *out_fad  = (Sint32)FileLbaBE + 150;
            }
            return FileFID;
        }

        /* Saltar padding o extensiones al final del registro hasta completar EntryLen exacto */
        if ((PosR - EntryStart) < (Sint32)EntryLen) {
            SEEKBUFF((Sint32)EntryLen - (PosR - EntryStart));
        }

        FileFID++;
    }

    CDC_DataEnd(&cdwid);
    return -1; /* No encontrado */
}

/* =====================================================================
   RESETFILESTREAM: DESCONECTA FILTRO Y VACÍA PARTICIÓN DE BÚFER
   ===================================================================== */
static void ResetFileStream(Sint32 handle)
{
    SatFile *fp = &open_files[handle];

    if (fp->is_reading) {
                        
        /* Desconectar entrada del lector CD*/
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_CdSetCon(CDC_NUL_SEL);                              //desconecta cd
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }                
                        
                        
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_SetFiltCon(handle, 0x03, CDC_NUL_SEL, CDC_NUL_SEL);
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }
        fp->is_reading = 0;
    }

    /* Borrar sectores residuales de la partición */ 
    CDC_ClrHirqReq( CDC_HIRQ_EHST);
    if ( CDC_DelSctData( handle, 0, CDC_SNUM_END) == CDC_ERR_OK) {
       while (( CDC_GetHirqReq() & CDC_HIRQ_EHST) == 0) {
              __asm__("nop");
       }
    }
}

/* Libera los sectores de read-ahead de cualquier otro handle activo */
static void ReleaseOtherBuffers(Sint32 keep_handle)
{
    Sint32 i;
    for (i = 0; i < MAX_OPEN_FILES; i++) {
        if (i != keep_handle && open_files[i].start_fad >= 0 && open_files[i].is_reading) {
            ResetFileStream(i);
        }
    }
}

/* =====================================================================
   FILEOPEN: ASIGNA UN HANDLE (0..23) Y RESUELVE LA RUTA COMPLETA
   ===================================================================== */
Sint32 FileOpen(const char *path)
{
    Uint8   len;
    Bool    is_dir;
    Sint32  fid = -1;
    Sint32  file_size = 0;
    Sint32  file_fad = -1;
    Sint32  handle = -1;
    Sint32  i;
    
    const char *orig_path = path;

    InitFilePool();
    ReleaseOtherBuffers(-1);

    if (!path || path[0] == '\0') {
        return -1;
    }

    /* 1. Buscar un filtro/partición libre en el pool (0..23) */
    for (i = 0; i < MAX_OPEN_FILES; i++) {
        if (open_files[i].start_fad == -1) {
            handle = i;
            break;
        }
    }
    if (handle < 0) {
        return -1; /* No quedan handles libres */
    }

    /* 2. Inicializar filtro sin restricciones (bit 7 = 0x80) y conectar a partición */
    CDC_ClrHirqReq(CDC_HIRQ_ESEL);
    CDC_SetFiltMode(handle, 0x80);
    if (CDC_SetFiltCon(handle, 0x01, handle, CDC_NUL_SEL) != CDC_ERR_OK) {
        return -1;
    }
    while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
        __asm__("nop");
    }

    /* 3. Posicionar el filtro en el directorio raíz del CD */
    CDC_ClrHirqReq(CDC_HIRQ_EFLS);
    if (CDC_ChgDir(handle, CDC_NUL_FID) != CDC_ERR_OK) {
        return -1;
    }
    while ((CDC_GetHirqReq() & CDC_HIRQ_EFLS) == 0) {
        __asm__("nop");
    }

    /* 4. Saltar prefijo de unidad tipo "C:" si existe */
    if (path[0] != '\0' && path[1] == ':') {
        path += 2;
    }

    /* Saltar barras iniciales ('\' o '/') */
    while (*path == '\\' || *path == '/') {
        path++;
    }

    /* 5. Recorrer la ruta tramo a tramo */
    while (*path != '\0') {
        len = 0;

        /* Medir longitud del tramo actual hasta la siguiente barra o fin de cadena */
        while (path[len] != '\0' && path[len] != '\\' && path[len] != '/') {
            len++;
        }

        /* Si tras el tramo viene una barra, es carpeta; si viene '\0', es el archivo final */
        if (path[len] == '\\' || path[len] == '/') {
            is_dir = 1;
        } else {
            is_dir = 0;
        }

        fid = PointToPath(handle, path, len, is_dir, &file_size, &file_fad);
        if (fid < 0) {
            Sint32 k = 0;
            failed_opens++;
            while (orig_path[k] != '\0' && k < 63) {
                last_failed_path[k] = orig_path[k];
                k++;
            }
            last_failed_path[k] = '\0';
            return -1; /* Carpeta o archivo no encontrado */
        }

        /* Si era el archivo final, registramos la ranura y devolvemos el handle */
        if (!is_dir) {
            open_files[handle].start_fad = file_fad;
            open_files[handle].size = file_size;
            open_files[handle].cursor = 0;
            open_files[handle].buf_start_sct = 0;
            open_files[handle].is_reading = 0;
            return handle;
        }

        /* Avanzar puntero al siguiente tramo saltando barras consecutivas */
        path += len;
        while (*path == '\\' || *path == '/') {
            path++;
        }
    }

    return -1; /* La ruta terminaba en barra sin especificar archivo */
}



/* =====================================================================
   FILESEEK: ACTUALIZA EL CURSOR LÓGICO DEL ARCHIVO SIN TOCAR EL LÁSER
   ===================================================================== */
Sint32 FileSeek(Sint32 handle, Sint32 offset, Sint32 origin)
{
    SatFile *fp;
    Sint32   new_pos;

    if (handle < 0 || handle >= MAX_OPEN_FILES || open_files[handle].start_fad < 0) {
        return -1;
    }

    fp = &open_files[handle];
    new_pos = fp->cursor;

    if (origin == SEEK_SET) {
        new_pos = offset;
    } else if (origin == SEEK_CUR) {
        new_pos += offset;
    } else if (origin == SEEK_END) {
        new_pos = fp->size - offset;
    } else {
        return -1;
    }

    if (new_pos < 0) new_pos = 0;
    if (new_pos > fp->size) new_pos = fp->size;

    fp->cursor = new_pos;
    return fp->cursor;
}

/* =====================================================================
   FILEREAD: GESTIONA LA VENTANA DEL BÚFER Y TRANSFIERE BYTES A DEST
   ===================================================================== */
Sint32 FileRead(Sint32 handle, void *dest, Sint32 size)
{
    SatFile *fp;
    Uint8   *dst = (Uint8 *)dest;
    Sint32   bytes_read = 0;
    Sint32   target_sct;
    Sint32   snum = 0;
    Sint32   cdwid = 0;
    volatile Uint32 *fifo = CDC_GetDataPtr();

    if (handle < 0 || handle >= MAX_OPEN_FILES || open_files[handle].start_fad < 0 || !dest || size <= 0) {
        return 0;
    }

    fp = &open_files[handle];

    /* Acotar lectura al tamaño restante del archivo */
    if (fp->cursor + size > fp->size) {
        size = fp->size - fp->cursor;
    }
    if (size <= 0) {
        return 0;
    }

    target_sct = (Sint32)((Uint32)fp->cursor >> 11);

    /* 1. Sincronizar la ventana del búfer con target_sct */
    if (fp->is_reading) {
        CDC_GetSctNum(handle, &snum);

        if (target_sct < fp->buf_start_sct || target_sct >= (fp->buf_start_sct + snum + 200)) {
            /* Retroceso o salto lejano: abortar y reiniciar lectura en target_sct */
            ResetFileStream(handle);
        } else if (target_sct > fp->buf_start_sct) {
            /* Avance corto: descartar únicamente los sectores ya superados */
            Sint32 to_del = target_sct - fp->buf_start_sct;
            if (to_del > snum) to_del = snum;

            if (to_del > 0) {                 
                CDC_ClrHirqReq( CDC_HIRQ_EHST);
                if ( CDC_DelSctData( handle, 0, to_del) == CDC_ERR_OK) {
                   while (( CDC_GetHirqReq() & CDC_HIRQ_EHST) == 0) {
                      __asm__("nop");
                   }
                }
                fp->buf_start_sct += to_del;
            }
            /* Si tras vaciar lo descargado aún no llegamos a target_sct, reiniciar en target_sct */
            if (fp->buf_start_sct < target_sct) {
                ResetFileStream(handle);
            }
        }
    }

    /* 2. Iniciar lectura física por FAD desde (start_fad + target_sct) */
    if (!fp->is_reading) {
        Sint32 total_scts = (Sint32)(((Uint32)fp->size + 0x7FF) >> 11);
        Sint32 rem_scts   = total_scts - target_sct;
        Sint32 fad_ini    = fp->start_fad + target_sct;
        CdcPly plywk, *ply = &plywk;

        ReleaseOtherBuffers(handle);
        
        
        /* Fijar rango exacto de FAD del archivo (rechaza cualquier sector fuera de rango) */
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_SetFiltRange(handle, fad_ini, rem_scts);
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }

        /* 2. Activar únicamente el filtro por rango FAD (0x40 = CDC_FMODE_FAD) */
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_SetFiltMode(handle, 0x40);
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }

        /* Conectar filtro a su partición para capturar los sectores leídos */
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_SetFiltCon(handle, 0x03, handle, CDC_NUL_SEL); //filter number, conectrue conectfalse, true bufer num, false disconect
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }
        
        /* Conectar entrada del lector CD -> filtro */
        CDC_ClrHirqReq(CDC_HIRQ_ESEL);
        CDC_CdSetCon(handle);                              //voceta cd al filter indicado
        while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
            __asm__("nop");
        }

        CDC_PLY_STYPE(ply) = CDC_PTYPE_FAD;
        CDC_PLY_SFAD(ply)  = fad_ini;
        CDC_PLY_ETYPE(ply) = CDC_PTYPE_FAD;
        CDC_PLY_EFAS(ply)  = rem_scts;
        CDC_PLY_PMODE(ply) = CDC_PM_DFL;

        if (CDC_CdPlay(ply) != CDC_ERR_OK) {
            return -1;
        }
        fp->buf_start_sct = target_sct;
        fp->is_reading = 1;
    }


    /* 3. Bucle de extracción de datos hacia dest */
    while (bytes_read < size) {
        Sint32 offset_in_sct = fp->cursor & 0x7FF;
        Sint32 rem_in_sct = 0x800 - offset_in_sct;
        Sint32 chunk = size - bytes_read;
        Sint32 i;

        /* Esperar a que haya al menos 1 sector listo en la partición */
        do {
            CDC_GetSctNum(handle, &snum);
        } while (snum == 0);

        /* Caso A: Lectura de múltiples sectores enteros alineados a 2048B */
        if (offset_in_sct == 0 && chunk >= 0x800) {
            Sint32 scts_to_read = (Sint32)((Uint32)chunk >> 11);
            if (scts_to_read > snum) scts_to_read = snum;

            CDC_GetdelSctData(handle, 0, scts_to_read);
            while (CDC_DataReady(CDC_DRDY_GET) != CDC_ERR_OK) {
                __asm__("nop");
            }

            if (((Uint32)dst & 3) == 0) {
                /* Copia rápida de longwords (32 bits) */
                Uint32 *dst32 = (Uint32 *)dst;
                Sint32 words = scts_to_read << 9; /* * 512 */
                for (i = 0; i < words; i++) {
                    dst32[i] = *fifo;
                }
            } else {
                /* Copia byte a byte si dest no está alineado a 4 bytes */
                for (i = 0; i < (scts_to_read << 9); i++) {
                    Uint32 w = *fifo;
                    dst[(i << 2) + 0] = (Uint8)(w >> 24);
                    dst[(i << 2) + 1] = (Uint8)(w >> 16);
                    dst[(i << 2) + 2] = (Uint8)(w >> 8);
                    dst[(i << 2) + 3] = (Uint8)(w);
                }
            }

            CDC_DataEnd(&cdwid);

            i = scts_to_read << 11;
            dst += i;
            fp->cursor += i;
            bytes_read += i;
            fp->buf_start_sct += scts_to_read;
        }
        /* Caso B: Lectura parcial dentro de un único sector */
        else {
            Bool   consume_sct;
            Uint32 w = 0;

            if (chunk > rem_in_sct) chunk = rem_in_sct;
            consume_sct = (offset_in_sct + chunk == 0x800) ? 1 : 0;

            /* Si llegamos al final del sector usamos Getdel; si no, Get conservándolo en búfer */
            if (consume_sct) {
                CDC_GetdelSctData(handle, 0, 1);
            } else {
                CDC_GetSctData(handle, 0, 1);
            }

            while (CDC_DataReady(CDC_DRDY_GET) != CDC_ERR_OK) {
                __asm__("nop");
            }

            /* Descartar longwords previos al offset dentro del sector */
            for (i = 0; i < (offset_in_sct >> 2); i++) {
                w = *fifo;
            }

            /* Extraer bytes útiles respetando orden Big-Endian del SH-2 */
            for (i = 0; i < chunk; i++) {
                Sint32 byte_pos = offset_in_sct + i;
                if ((byte_pos & 3) == 0 || i == 0) {
                    w = *fifo;
                }
                dst[i] = ((Uint8 *)&w)[byte_pos & 3];
            }

            CDC_DataEnd(&cdwid);

            dst += chunk;
            fp->cursor += chunk;
            bytes_read += chunk;
            if (consume_sct) {
                fp->buf_start_sct++;
            }
        }
    }

    return bytes_read;
}


/* =====================================================================
   FILECLOSE: DETIENE FLUJO, VACÍA PARTICIÓN Y LIBERA EL HANDLE
   ===================================================================== */
Sint32 FileClose(Sint32 handle)
{
    if (handle < 0 || handle >= MAX_OPEN_FILES || open_files[handle].start_fad < 0) {
        return -1;
    }

    ResetFileStream(handle);

    open_files[handle].start_fad = -1;
    open_files[handle].size = 0;
    open_files[handle].cursor = 0;
    open_files[handle].buf_start_sct = 0;
    open_files[handle].is_reading = 0;

    return 0;
}
                                      
void mi_funcion_inicializar(void)
{
    CdcStat status_actual;

    // Punteros espejo (0x26xxxxxx) para que Yabause lea los cambios al instante
    volatile Uint32 *cmd_real = SIN_CACHE(&depurador_comando);
    volatile Sint32 *p1_real  = (volatile Sint32 *)SIN_CACHE(&param_1);
    volatile Sint32 *p2_real  = (volatile Sint32 *)SIN_CACHE(&param_2);
    
    //instalar_trapa23();

    while(1)
    {
        switch(*cmd_real)
        {
            case 0:
                // Espera pasiva: El emulador se queda congelado aquÃ­
                break;

            case 1: // ---- ACCIÃ“N 1: INICIALIZACIÃ“N COMPLETA DEL CD BLOCK ----
                resultado_err = CDC_CdInit(CDC_PARA_DFL, 180, CDC_PARA_DFL, CDC_PARA_DFL);
                /*if (resultado_err == CDC_ERR_OK) {
                    resultado_err = CDC_CdOpen();
                    // Conectamos explÃ­citamente el Filtro 0 a la ParticiÃ³n de BÃºfer 0
                    // Filter number 0, true activate 1 false keepsame (0) , bufer conection = 0, false conect none
                    //if (resultado_err == CDC_ERR_OK) {
                    //    resultado_err = CDC_SetFiltCon(0, 0x01, 0, CDC_NUL_SEL);
                    //}
                }*/
                *cmd_real = 0; // Regresar a espera
                break;

            case 2: // ---- ACCIÃ“N 2: MOVER LÃSER Y OBTENER SCOPE ----
                // Selector fijado a 0
                // param_1 = target_fid (Usa 0xFFFFFFFF en RAM para ir a la raÃ­z)
                CDC_ClrHirqReq(CDC_HIRQ_EFLS);
                resultado_err = CDC_ChgDir(0, *p1_real);
                while ((CDC_GetHirqReq() & CDC_HIRQ_EFLS) == 0) {
                      __asm__("nop");
                }
                /*if (resultado_err == CDC_ERR_OK) {
                    resultado_err = CDC_ReadDir(0, *p1_real);
                    
                    // Polling de bajo nivel hasta que el CD Block salga de BUSY
                    do {
                        CDC_GetCurStat(&status_actual);
                    } while (CDC_GET_STC(&status_actual) == CDC_ST_BUSY);
                }*/
                *cmd_real = 0; // Regresar a espera
                break;

            case 3: // ---- ACCIÃ“N 3: Relacionado con Get_FileScope,
                 //si hay mas de 255 archivos en una carpeta puedes empezar
                 // por el que quieras y con scope ves cuanto hay en la ra interna del CDB
                 //supongo que es la informacion que guarda e cada archivo
                CDC_ClrHirqReq(CDC_HIRQ_EFLS);
                resultado_err = CDC_ReadDir(0, *p1_real);
                while ((CDC_GetHirqReq() & CDC_HIRQ_EFLS) == 0) {
                      __asm__("nop");
                }
                *cmd_real = 0; // Regresar a espera
                break;

            case 4: // ---- ACCIÃ“N 3: EXTRAER METADATOS DE UN ARCHIVO ----
                // param_1 = Ã­ndice o FID del archivo a consultar
                // archivo_resultado, informacion del archivo de tipo CDCFile
                resultado_err = CDC_TgetFileInfo(*p1_real, &archivo_resultado);
                *cmd_real = 0; // Regresar a espera
                break;
                
            case 5: // CDC_GetFileScope
                {                    
                    // Consultamos el rango y nÃºmero de elementos del directorio
                    resultado_err = CDC_GetFileScope((Sint32 *)&resultado_scope_fid, 
                                                     (Sint32 *)&resultado_scope_num, 
                                                     (Bool *)&resultado_scope_drend);

                }
                *cmd_real = 0; // Regresar a espera
                break;

            case 6: // ---- ACCIÃ“N 3: ENVIAR COMANDO DE LECTURA AL BÃšFER 0 ----
                // param_1 = FID del archivo/directorio a leer (0 para el directorio actual)
                // param_2 = Offset en sectores (normalmente 0)
                CDC_ClrHirqReq(CDC_HIRQ_EFLS);
                CDC_ClrHirqReq(CDC_HIRQ_BFUL);
                IRQState = CDC_GetHirqReq();
                resultado_err = CDC_ReadFile(0, *p1_real, *p2_real);
                while ((CDC_GetHirqReq() & (CDC_HIRQ_EFLS | CDC_HIRQ_BFUL)) == 0) {
                      __asm__("nop");
                }
                *cmd_real = 0; // Regresar a espera
                break;

            case 7: // CDC_GetSctNum a priori numero de sectores en la particion
                // bufer 0 por defecto
                resultado_err = CDC_GetSctNum(0, (Sint32 *)&num_sectores);
                *cmd_real = 0; // Regresar a espera
                break;

            case 8: // ---- ACCIÃ“N 5: SACAR 1 SECTOR (2048B) DEL BÃšFER 0 A LA RAM ----
                // param_1 = DirecciÃ³n destino en RAM (si dejas -1 o 0, usa 0x06050000)
                {
                    //Sint32 num_sectores = 0;
                    Sint32 cdwid = 0;
                    Uint32 dir_destino = (*p1_real <= 0) ? 0x06050000 : (Uint32)(*p1_real);
                    Uint32 *destino_ram = (Uint32 *)dir_destino;
                    volatile Uint32 *puerto_fifo;
                    
                    Uint16 *destino_ram_16 = (Uint16 *)dir_destino;
                    volatile Uint16 *puerto_fifo_16;
                    Sint32 i;

                    // 1. Esperar a que haya al menos 1 sector en la ParticiÃ³n 0
                    do {
                        resultado_err = CDC_GetSctNum(0, (Sint32 *)&num_sectores);
                    } while (resultado_err == CDC_ERR_OK && num_sectores == 0);

                    // 2. Preparar el primer sector del BÃºfer 0 para lectura y borrarlo al terminar
                    if (resultado_err == CDC_ERR_OK) {
                        resultado_err = CDC_GetdelSctData(0, 0, 1);
                    }

                    // 3. Esperar a que el puerto FIFO del CD Block estÃ© listo
                    if (resultado_err == CDC_ERR_OK) {
                        while (CDC_DataReady(CDC_DRDY_GET) != CDC_ERR_OK) {
                            __asm__("nop");
                        }

                        // 4. Succionar los 1024 words (2048 bytes) hacia la RAM
                        /*puerto_fifo_16 = (Uint16 *)0x25898000; //16 bit read
                        for (i = 0; i < 1024; i++) { //512*2=1024
                            destino_ram_16[i] = *puerto_fifo_16;
                        }*/
                        // 4. Succionar los 512 longwords (2048 bytes) hacia la RAM
                        puerto_fifo = CDC_GetDataPtr();
                        for (i = 0; i < 512; i++) {
                            destino_ram[i] = *puerto_fifo;
                        }

                        // 5. Cerrar el ciclo de transferencia de datos
                        resultado_err = CDC_DataEnd(&cdwid);
                    }
                }
                *cmd_real = 0; // Regresar a espera
                break;

            case 0x0a:
                ReturnHND = FileOpen((const char *)SIN_CACHE(FileName));
                *cmd_real = 0; // Regresar a espera
                break;

            case 0x0b: //param 1 longitud lectura
                BytesRead = FileRead(ReturnHND,(Uint32 *)0x06050000,*p1_real);
                *cmd_real = 0; // Regresar a espera
                break;

            case 0x0c:
                FileClose(ReturnHND);
                *cmd_real = 0; // Regresar a espera
                break;

            case 0x0d: //param 1 longitud, param 2 set current end
                num_sectores = FileSeek(ReturnHND, *p1_real, *p2_real);
                *cmd_real = 0; // Regresar a espera
                break;

            case 99: // 0x63 ---- ACCIÃ“N 99: SALIR DEFINITIVAMENTE AL JUEGO ----
                goto salir_depurador;

            default:
                *cmd_real = 0;
                break;
        }
        
        __asm__("nop"); 
    }

salir_depurador:
    // Salto limpio en C puro al punto de arranque original del juego
    //((void(*)(void))0x06010FC0)();
    arrancar_juego_cd();
}

void arrancar_juego_cd(void)
{
    Sint32 hnd;
    Sint32 file_len;

    /* 1. Inicializar CD Block y abrir sistema de archivos */
    //CDC_CdInit(CDC_PARA_DFL, 180, CDC_PARA_DFL, CDC_PARA_DFL);
    CDC_ClrHirqReq(CDC_HIRQ_DCHG);
    InitFilePool();

    /* 2. Instalar manejador de excepción TRAPA #$23 en VBR + 0x8C */
    instalar_trapa23();

    /* 3. Cargar ejecutable original (254 KB) en 0x06004000 */
    hnd = FileOpen("\\ALLEY.BIN");
    if (hnd >= 0) {
        file_len = FileSeek(hnd, 0, SEEK_END);
        FileSeek(hnd, 0, SEEK_SET);
        FileRead(hnd, (void *)0x06004000, file_len);
        FileClose(hnd);
    }

    /* 4. Saltar al punto de entrada original del juego */
    ((void (*)(void))0x06010FC0)();
}



Sint32 trapa23_dispatcher(Sint32 r4, Sint32 r5, Sint32 r6, Sint32 func_id)
{
    Sint32 i;

    switch (func_id)
    {
        case 0: /* Initialise remote filing system */
            if (fs_initialized) {
                for (i = 0; i < MAX_OPEN_FILES; i++) {
                    if (open_files[i].start_fad >= 0) {
                        FileClose(i);
                    }
                }
            }
            
            CDC_ClrHirqReq(CDC_HIRQ_ESEL);
            if (CDC_ResetSelector(0xFD, 0) != CDC_ERR_OK) {
                return -1;
            }
            while ((CDC_GetHirqReq() & CDC_HIRQ_ESEL) == 0) {
                __asm__("nop");
            }

            /*resultado_err = CDC_CdInit(CDC_PARA_DFL, 180, CDC_PARA_DFL, CDC_PARA_DFL);
            if (resultado_err != CDC_ERR_OK) {
                return -1;
            }*/

            /*resultado_err = CDC_CdOpen();
            if (resultado_err != CDC_ERR_OK) {
                return -1;
            }*/

            CDC_ClrHirqReq(CDC_HIRQ_DCHG);
            fs_initialized = 0;
            InitFilePool();
            return 0;

        case 1: /* Create file (trampa de depuración: bucle infinito) */
        case 5: /* Write bytes to file (trampa de depuración: bucle infinito) */
            while (1) {
                __asm__("nop");
            }

        case 2: /* Open file: R4 = filename, R5 = mode */
            return FileOpen((const char *)r4);

        case 3: /* Close file: R4 = handle */
            return FileClose(r4);

        case 4: /* Read bytes: R4 = handle, R5 = buffer, R6 = count */
            return FileRead(r4, (void *)r5, r6);

        case 6: /* Seek file: R4 = handle, R5 = offset, R6 = mode */
            return FileSeek(r4, r5, r6);

        case -1: /* Get File Error Code */
            return 0;

        default:
            return -1;
    }
}


// Funciones secundarias de la Jump Table
void mi_funcion_cdc_leer_directorio(void) {}
void mi_funcion_cdc_cargar_archivo(void) {}
