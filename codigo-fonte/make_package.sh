#!/bin/bash
# Monta o pacote ATUALIZACAO_SALA16 (v4) e o arquivo do Veyon
set -e
SRC=$HOME/stk/stk-code
P=$HOME/stk/pacote/ATUALIZACAO_SALA16
A=$P/arquivos
rm -rf "$A"; mkdir -p "$A/data/gui/screens/online" "$A/data/gui/icons"
cp $SRC/build-win/bin/supertuxkart.exe "$A/"
x86_64-w64-mingw32-strip "$A/supertuxkart.exe"
cp $SRC/data/gui/screens/race_setup.stkgui "$A/data/gui/screens/"
cp $SRC/data/gui/screens/online/create_server.stkgui "$A/data/gui/screens/online/"
cp $SRC/data/gui/icons/mode_math.png "$A/data/gui/icons/"
(cd $SRC && git add -N src/race/math_race.cpp src/race/math_race.hpp && \
   git diff -- . ':!data/gui/icons/mode_math.png' ':!dependencies-win-x86_64' > "$A/sala16-codigo-fonte.patch")
# finais de linha do Windows nos .bat
sed -i 's/\r$//; s/$/\r/' "$P/INSTALAR_SALA16.bat"

cd $HOME/stk/pacote
rm -f ATUALIZACAO_SALA16.zip
zip -qr -X ATUALIZACAO_SALA16.zip ATUALIZACAO_SALA16

# Arquivo para o Veyon: um .bat com o zip em base64 (certutil ignora o que
# estiver fora das marcas BEGIN/END)
V=ATUALIZAR_STK_SALA16.txt
{
cat <<'EOF'
@echo off
setlocal
set "T=%TEMP%\sala16_v4"
rd /s /q "%T%" >nul 2>&1
mkdir "%T%"
certutil -f -decode "%~f0" "%T%\pacote.zip" >nul
tar -xf "%T%\pacote.zip" -C "%T%"
if exist "%T%\ATUALIZACAO_SALA16\INSTALAR_SALA16.bat" (
  call "%T%\ATUALIZACAO_SALA16\INSTALAR_SALA16.bat" /auto %*
) else (
  echo Falha ao extrair o pacote Sala16
)
exit /b
EOF
echo "-----BEGIN CERTIFICATE-----"
base64 -w 64 ATUALIZACAO_SALA16.zip
echo "-----END CERTIFICATE-----"
} | sed 's/$/\r/' > $V
ls -la ATUALIZACAO_SALA16.zip $V
