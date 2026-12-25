#!/bin/bash
# ==========================================================================
#  SuperTuxKart 1.5 Sala16 v6 para Linux, ja compilado:
#   - PC 64 bits (x86_64): Ubuntu/Lubuntu 24.04
#   - Raspberry Pi 5 (aarch64): Raspberry Pi OS 64 bits ou Ubuntu 24.04
#
#  Uso:  bash INSTALAR_SALA16_LINUX.sh             instala ou atualiza
#        bash INSTALAR_SALA16_LINUX.sh --remover   remove o jogo
#
#  Instala em ~/Jogos/supertuxkart-sala16 (mude com SALA16_DIR=/pasta).
#  Nao mexe no SuperTuxKart instalado pelo sistema: as configuracoes da
#  Sala16 ficam separadas, dentro da pasta do jogo.
#  Sem internet: deixe o SuperTuxKart-1.5-linux-*.tar.gz do seu PC ao lado deste
#  arquivo que ele sera usado em vez de baixar.
# ==========================================================================
set -euo pipefail

VERSAO="Sala16 v6 (Linux $(uname -m))"
AQUI="$(dirname "$(readlink -f "$0")")"
ORIGEM="$AQUI/arquivos"
DESTINO="${SALA16_DIR:-$HOME/Jogos/supertuxkart-sala16}"
ATALHO="${XDG_DATA_HOME:-$HOME/.local/share}/applications/supertuxkart-sala16.desktop"
ARQ="$(uname -m)"
case "$ARQ" in
    x86_64)
        NOME="SuperTuxKart-1.5-linux-x86_64"
        SHA="57090b6c2163eb691f20104ae9712204acbb4e8341059dee0a5ff5315efc401b"
        LIBS="libmcpp0 libsquish0 libjpeg-turbo8 libshaderc1" ;;
    aarch64)
        NOME="SuperTuxKart-1.5-linux-arm64"
        SHA="961b4b691b44547cdcada7ba39dad1561a6e7e766c90b22ca2df1fa18aa2e477"
        LIBS="" ;;
    *)  echo "ERRO: nao ha executavel pronto para '$ARQ' (so x86_64 e aarch64, 64 bits)" >&2; exit 1 ;;
esac
# iguais nos dois; o nome de alguns pacotes muda conforme a versao do sistema
LIBS="$LIBS libopenal1 libsqlite3-0 libvorbisfile3 libfreetype6 libharfbuzz0b libsdl2-2.0-0 zlib1g"
PACOTE="$NOME.tar.gz"
EXE="$ORIGEM/$ARQ/supertuxkart-sala16"
URL="https://github.com/supertuxkart/stk-code/releases/download/1.5/$PACOTE"

erro() { echo "ERRO: $*" >&2; exit 1; }

if [ "${1:-}" = "--remover" ]; then
    [ -f "$DESTINO/sala16_versao.txt" ] || erro "a Sala16 nao foi encontrada em $DESTINO"
    echo "Sera apagado: $DESTINO (com as configuracoes e recordes da Sala16)"
    read -r -p "Confirma? [s/N] " r
    case "$r" in s|S|sim|SIM) ;; *) echo "Nada foi apagado."; exit 0 ;; esac
    rm -rf -- "$DESTINO"; rm -f -- "$ATALHO"
    echo "Removido."; exit 0
fi

[ "$(id -u)" -ne 0 ] || erro "rode sem sudo; a senha e pedida so se faltar alguma biblioteca"
[ -f "$EXE" ] || erro "pasta 'arquivos' nao encontrada ao lado deste script"

# ---- bibliotecas ---------------------------------------------------------
# (ldd tambem avisa quando a versao da biblioteca do sistema e antiga demais)
faltando() { ldd "$EXE" 2>&1 | grep 'not found' || true; }
if [ -n "$(faltando)" ]; then
    command -v apt-get >/dev/null || { faltando; erro "instale as bibliotecas acima ou recompile (COMO_COMPILAR.md)"; }
    echo "Instalando bibliotecas (pode pedir a sua senha)..."
    sudo apt-get update || true
    for par in "libcurl4t64 libcurl4" "libssl3t64 libssl3" "libpng16-16t64 libpng16-16"; do
        for p in $par; do
            if apt-cache show "$p" >/dev/null 2>&1; then LIBS="$LIBS $p"; break; fi
        done
    done
    sudo apt-get install -y $LIBS || erro "nao consegui instalar as bibliotecas (veja COMO_COMPILAR.md)"
    [ -z "$(faltando)" ] || { faltando; erro "sistema incompativel com este executavel; recompile (COMO_COMPILAR.md)"; }
fi

# ---- jogo oficial 1.5 ----------------------------------------------------
if [ ! -f "$DESTINO/data/supertuxkart.1.5" ]; then
    [ ! -e "$DESTINO" ] || [ -z "$(ls -A "$DESTINO")" ] || erro "$DESTINO ja existe e nao contem o SuperTuxKart 1.5"
    mkdir -p "$(dirname "$DESTINO")"
    TMP="$(mktemp -d "$(dirname "$DESTINO")/.sala16.XXXXXX")"
    trap 'rm -rf -- "$TMP"' EXIT
    if [ -f "$AQUI/$PACOTE" ]; then
        TAR="$AQUI/$PACOTE"
    else
        TAR="$TMP/$PACOTE"
        echo "Baixando o SuperTuxKart 1.5 oficial (735 MB)..."
        if command -v curl >/dev/null; then curl -fL --retry 5 -o "$TAR" "$URL"; else wget -O "$TAR" "$URL"; fi \
            || erro "falha no download"
    fi
    echo "Conferindo o arquivo..."
    echo "$SHA  $TAR" | sha256sum -c --quiet - || erro "o arquivo do SuperTuxKart 1.5 esta incompleto ou diferente do oficial"
    echo "Extraindo..."
    mkdir "$TMP/x"; tar -xzf "$TAR" -C "$TMP/x" --no-same-owner
    [ ! -d "$DESTINO" ] || rmdir "$DESTINO"
    mv "$TMP/x/$NOME" "$DESTINO"
fi

# ---- arquivos da Sala16 --------------------------------------------------
cp -r "$ORIGEM/data/." "$DESTINO/data/"
install -m 755 "$ORIGEM/$ARQ"/* "$DESTINO/bin/"
install -m 755 "$ORIGEM/jogar_sala16.sh" "$DESTINO/jogar_sala16.sh"
echo "$VERSAO" > "$DESTINO/sala16_versao.txt"

mkdir -p "$(dirname "$ATALHO")"
cat > "$ATALHO" <<FIM
[Desktop Entry]
Type=Application
Name=SuperTuxKart Sala16
Comment=SuperTuxKart 1.5 com Corrida Matemática
Exec="$DESTINO/jogar_sala16.sh"
Icon=$DESTINO/data/supertuxkart_256.png
Terminal=false
Categories=Game;ArcadeGame;
FIM

echo
echo "Pronto: $VERSAO"
echo "Abra pelo menu (Jogos > SuperTuxKart Sala16) ou rode: $DESTINO/jogar_sala16.sh"
