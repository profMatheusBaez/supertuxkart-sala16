#!/bin/bash
# Monta stk-code/dependencies-win-x86_64 a partir de:
#  - cabeçalhos das bibliotecas nas versões usadas pela 1.5 oficial
#  - bibliotecas de importação geradas das DLLs OFICIAIS da 1.5
set -e
SRC=$HOME/supertuxkart/dependencies/src
DLLS="/mnt/user-data/uploads/SuperTuxKart 1.5"
OUT=$HOME/stk/stk-code/dependencies-win-x86_64
rm -rf "$OUT"; mkdir -p "$OUT/include" "$OUT/lib" "$OUT/bin"
I=$OUT/include

# ---- cabeçalhos ----
cp $SRC/zlib/zconf.h $SRC/zlib/zlib.h $I/
cp -r $SRC/mbedtls/include/mbedtls $SRC/mbedtls/include/psa $I/
cp -r $SRC/curl/include/curl $I/
cp $SRC/sqlite/sqlite3.h $SRC/sqlite/sqlite3ext.h $I/
cp $SRC/libpng/png.h $SRC/libpng/pngconf.h $I/
cp $SRC/libpng/scripts/pnglibconf.h.prebuilt $I/pnglibconf.h
mkdir -p $I/freetype2 && cp -r $SRC/freetype/include/* $I/freetype2/
mkdir -p $I/harfbuzz && cp $SRC/harfbuzz/src/hb*.h $I/harfbuzz/
mkdir -p $I/ogg && cp $SRC/libogg/include/ogg/ogg.h $SRC/libogg/include/ogg/os_types.h $I/ogg/
cat > $I/ogg/config_types.h <<'EOF'
#ifndef __CONFIG_TYPES_H__
#define __CONFIG_TYPES_H__
#include <stdint.h>
typedef int16_t ogg_int16_t;
typedef uint16_t ogg_uint16_t;
typedef int32_t ogg_int32_t;
typedef uint32_t ogg_uint32_t;
typedef int64_t ogg_int64_t;
typedef uint64_t ogg_uint64_t;
#endif
EOF
mkdir -p $I/vorbis && cp $SRC/libvorbis/include/vorbis/*.h $I/vorbis/
cp $SRC/libjpeg/jpeglib.h $SRC/libjpeg/jmorecfg.h $SRC/libjpeg/jerror.h $I/
cat > $I/jconfig.h <<'EOF'
#define JPEG_LIB_VERSION  62
#define LIBJPEG_TURBO_VERSION  2.1.5.1
#define LIBJPEG_TURBO_VERSION_NUMBER  2001005
#define C_ARITH_CODING_SUPPORTED 1
#define D_ARITH_CODING_SUPPORTED 1
#define MEM_SRCDST_SUPPORTED 1
#define WITH_SIMD 1
#define BITS_IN_JSAMPLE  8
#undef RIGHT_SHIFT_IS_UNSIGNED
/* igual ao win/jconfig.h.in usado na DLL oficial (boolean de 1 byte) */
#ifndef __RPCNDR_H__
typedef unsigned char boolean;
#endif
#define HAVE_BOOLEAN
#if !(defined(_BASETSD_H_) || defined(_BASETSD_H))
typedef short INT16;
typedef signed int INT32;
#endif
#define XMD_H
EOF
mkdir -p $I/SDL2 && cp $SRC/sdl2/include/*.h $I/SDL2/
cp -r $SRC/openal/include/AL $I/
cp $SRC/libopenglrecorder/openglrecorder.h $I/
cp -r $SRC/shaderc/libshaderc/include/shaderc $I/
cp $SRC/astc-encoder/Source/astcenc.h $I/

# ---- bibliotecas de importação das DLLs oficiais ----
implib() {   # implib <dll> <nome da lib>
    local dll="$DLLS/$1" def=/tmp/$2.def
    echo "LIBRARY $1" > $def; echo "EXPORTS" >> $def
    llvm-objdump -p "$dll" | awk '/Ordinal/,0' | tail -n +3 | awk 'NF>=3{print $3}' \
        | sed '/^$/d;/pthread_/d' >> $def
    x86_64-w64-mingw32-dlltool -d $def -D "$1" -l "$OUT/lib/lib$2.dll.a"
    cp "$dll" "$OUT/bin/"
}
implib libzlib.dll z
implib libmbedcrypto.dll mbedcrypto
implib libmbedtls.dll mbedtls
implib libmbedx509.dll mbedx509
implib libcurl.dll curl
implib libsqlite3.dll sqlite3
implib libpng16.dll png16
implib libfreetype.dll freetype
implib libharfbuzz.dll harfbuzz
implib libogg.dll ogg
implib libvorbis.dll vorbis
implib libvorbisfile.dll vorbisfile
implib libvorbisenc.dll vorbisenc
implib libjpeg-62.dll jpeg
implib SDL2.dll SDL2
implib OpenAL32.dll OpenAL32
implib libopenglrecorder.dll openglrecorder
implib libshaderc_shared.dll shaderc_shared
implib libastcenc.dll astcenc
implib libsamplerate-0.dll samplerate
ls $OUT/lib
