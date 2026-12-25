# SuperTuxKart 1.5 Sala16

SuperTuxKart 1.5 modificado para a sala de aula: **Corrida Matemática** (as caixas
viram contas) e rede local com até 16 alunos. **Já vem compilado**: é só instalar.

![Corrida Matemática](imagens/corrida-matematica.png)

| Computador | Pasta |
|---|---|
| Windows 64 bits | `ATUALIZACAO_SALA16` |
| Linux 64 bits (Ubuntu/Lubuntu 24.04) | `ATUALIZACAO_SALA16_LINUX` |
| Raspberry Pi 5 (Raspberry Pi OS 64 bits) | `ATUALIZACAO_SALA16_LINUX` |

## Linux e Raspberry Pi 5

Copie e cole no terminal. O mesmo comando serve para os dois:

```bash
wget -qO- https://github.com/profMatheusBaez/supertuxkart-sala16/releases/latest/download/Sala16-Linux-e-RaspberryPi5.tar.gz | tar -xz && bash ATUALIZACAO_SALA16_LINUX/INSTALAR_SALA16_LINUX.sh
```

Ele baixa o SuperTuxKart 1.5 oficial (735 MB), coloca a Sala16 em
`~/Jogos/supertuxkart-sala16` e cria o atalho **SuperTuxKart Sala16** no menu.
Um SuperTuxKart já instalado no sistema não é alterado.

- **Vários computadores ou sem internet:** deixe o arquivo oficial
  ([PC](https://github.com/supertuxkart/stk-code/releases/download/1.5/SuperTuxKart-1.5-linux-x86_64.tar.gz) ou
  [Pi 5](https://github.com/supertuxkart/stk-code/releases/download/1.5/SuperTuxKart-1.5-linux-arm64.tar.gz))
  ao lado do `INSTALAR_SALA16_LINUX.sh`, e ele não baixa de novo.
- **Remover:** `bash ATUALIZACAO_SALA16_LINUX/INSTALAR_SALA16_LINUX.sh --remover`

## Windows

1. Instale o [SuperTuxKart 1.5 oficial](https://github.com/supertuxkart/stk-code/releases/download/1.5/SuperTuxKart-1.5-installer-x86_64.exe).
2. Baixe [Sala16-Windows.zip](https://github.com/profMatheusBaez/supertuxkart-sala16/releases/latest/download/Sala16-Windows.zip) e extraia.
3. Rode `INSTALAR_SALA16.bat` e escolha **1**.

## Mais informações

- [LEIA-ME.md](LEIA-ME.md): como funciona a Corrida Matemática, versões e Veyon.
- [COMO_COMPILAR.md](COMO_COMPILAR.md): só para quem quiser recompilar.

Para jogar a Corrida Matemática em rede, todos os computadores precisam estar na v6.

## Licença

Baseado no [SuperTuxKart](https://supertuxkart.net), GPL versão 3 ou posterior (veja
[COPYING](COPYING)). O código-fonte é a
[tag 1.5](https://github.com/supertuxkart/stk-code/tree/1.5) mais
`codigo-fonte/sala16-codigo-fonte.patch`. O pacote do Pi 5 inclui a biblioteca [shaderc](https://github.com/google/shaderc) (Apache 2.0). Projeto não oficial, sem vínculo com a equipe do SuperTuxKart.
