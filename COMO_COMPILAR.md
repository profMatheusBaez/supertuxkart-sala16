# Como recompilar o supertuxkart.exe "Sala16"

Feito em Linux (Ubuntu 24.04) com compilação cruzada para Windows 64 bits.
O executável fica ligado às MESMAS DLLs oficiais da 1.5 (as que já estão na
pasta do jogo), então só o `supertuxkart.exe` e 3 arquivos de `data/` mudam.

1. Código-fonte da 1.5:
   `git clone --depth 1 -b 1.5 https://github.com/supertuxkart/stk-code.git`
2. Aplicar as mudanças: `git apply sala16-codigo-fonte.patch`
   e copiar `mode_math.png` para `data/gui/icons/`.
3. Compilador: `apt install g++-mingw-w64-x86-64-posix cmake ninja-build llvm`
4. Pasta `dependencies-win-x86_64` (cabeçalhos + bibliotecas de importação):
   - `git clone https://github.com/supertuxkart/dependencies`, `git checkout 9d6cf44`
     (commit de 19/10/2025, o usado na 1.5 oficial) e
     `git submodule update --init --depth 1` nas bibliotecas usadas
     (zlib mbedtls curl sqlite libpng freetype harfbuzz libogg libvorbis libjpeg
     sdl2 openal libopenglrecorder shaderc astc-encoder);
   - copiar as DLLs da pasta do jogo instalado e rodar `build_deps.sh`
     (gera as bibliotecas de importação a partir das DLLs oficiais).
5. Compilar:
   ```
   mkdir build-win && cd build-win
   cmake .. -G Ninja -DCMAKE_TOOLCHAIN_FILE=../cmake/Toolchain-mingw-64bit.cmake \
     -DCMAKE_BUILD_TYPE=Release -DCHECK_ASSETS=OFF -DUSE_WIIUSE=OFF \
     -DCMAKE_EXE_LINKER_FLAGS="-static-libgcc -static-libstdc++ -Wl,-Bstatic,--whole-archive -lwinpthread -Wl,--no-whole-archive,-Bdynamic"
   ninja
   ```
   Resultado: `build-win/bin/supertuxkart.exe` (≈1 h com 2 núcleos).
6. `make_package.sh` monta `ATUALIZACAO_SALA16` e o `ATUALIZAR_STK_SALA16.txt` do Veyon.

Até a v3 o .exe era compilado com MXE (GCC 5.5); a partir da v4 usa o MinGW-w64
GCC 13 do Ubuntu. Capacidades de rede: `sala16_math`, `sala16_v3` e (v6) `sala16_v6`, exigida
na Corrida Matemática.

# Linux

Não é preciso compilar para jogar: os executáveis já estão em `ATUALIZACAO_SALA16_LINUX/arquivos`.

**PC (x86_64, Ubuntu 24.04).** Com a 1.5 e o patch aplicados (passos 1 e 2 acima):

```
sudo apt install build-essential cmake ninja-build pkg-config libsdl2-dev libcurl4-openssl-dev \
  libfreetype-dev libharfbuzz-dev libjpeg-dev libogg-dev libopenal-dev libpng-dev libssl-dev \
  libvorbis-dev libsqlite3-dev libbluetooth-dev libshaderc-dev libsquish-dev libmcpp-dev libgl-dev zlib1g-dev
mkdir build-linux && cd build-linux
cmake .. -G Ninja -DCMAKE_BUILD_TYPE=Release -DCHECK_ASSETS=OFF -DUSE_WIIUSE=OFF -DBUILD_RECORDER=OFF
ninja
```

**Raspberry Pi 5 (aarch64).** Compilado no GitHub, em *Actions → Compilar para Raspberry Pi 5 (ARM64)*
(`.github/workflows/pi5-arm64.yml`); o executável sai no artefato `sala16-arm64`.
