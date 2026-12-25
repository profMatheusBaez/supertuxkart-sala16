#!/bin/sh
# SuperTuxKart 1.5 Sala16 (Corrida Matematica), versao Linux.
# As configuracoes ficam em ./config, separadas do SuperTuxKart do sistema.
DIR="$(dirname "$(readlink -f "$0")")"
export SUPERTUXKART_DATADIR="$DIR"
export SUPERTUXKART_ASSETS_DIR="$DIR/data/"
export SUPERTUXKART_SAVEDIR="$DIR/config"
cd "$DIR" || exit 1
exec "$DIR/bin/supertuxkart-sala16" "$@"
