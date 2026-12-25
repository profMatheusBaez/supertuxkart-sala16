# SuperTuxKart 1.5 "Sala16"

Versão modificada do SuperTuxKart 1.5 para o laboratório (LAN com até 16 alunos)
com a **Corrida Matemática**.

## Conteúdo desta pasta

| Item | Para quê |
|---|---|
| `ATUALIZACAO_SALA16\` | Pacote de instalação. Rode `INSTALAR_SALA16.bat` (1 = instalar, 2 = desfazer). |
| `ATUALIZACAO_SALA16_LINUX` | Pacote já compilado para Linux 64 bits e Raspberry Pi 5. Rode `INSTALAR_SALA16_LINUX.sh` (ver `README.md`). |
| `ATUALIZAR_STK_SALA16.txt` | O mesmo pacote num arquivo só, para o Veyon (ver abaixo). |
| `codigo-fonte\` | `sala16-codigo-fonte.patch` (todas as mudanças sobre a tag 1.5), `mode_math.png` e os scripts de compilação. |
| `COMO_COMPILAR.md` | Passo a passo para recompilar o .exe. |

O instalador acha o jogo sozinho em `C:\Users\SME\Program Files\SuperTuxKart 1.5`
(laboratório) ou `C:\Program Files\SuperTuxKart 1.5` (este PC; pede administrador).
Troca só `supertuxkart.exe`, `race_setup.stkgui`, `create_server.stkgui` e
`mode_math.png`; guarda os anteriores em `backup_original` na primeira vez.

### Veyon
Copiar `ATUALIZAR_STK_SALA16.txt` para `C:\Users\SME\OneDrive` e em *Executar programa*:

    cmd /c copy /y "C:\Users\SME\OneDrive\ATUALIZAR_STK_SALA16.txt" "%TEMP%\ATUALIZAR_STK_SALA16.bat" >nul && "%TEMP%\ATUALIZAR_STK_SALA16.bat"

Log em `sala16_atualizacao.log` e versão em `sala16_versao.txt`, na pasta do jogo.

## Versões
- **v1** rede: 16 jogadores no menu, fechar a sala avisa todos, tolerância a quedas de Wi-Fi.
- **v2** Corrida Matemática na LAN (Criar servidor → modo novo).
- **v3** 16 jogadores em batalha, captura a bandeira e futebol.
- **v4** Corrida Matemática também no **modo um jogador** (contra a IA).
- **v5/v5.1** Primeira tentativa de seletor de nível (um por operação) — substituída pela v6.
- **v6** **Contas da corrida** escolhidas pelo professor (ex.: só +1 → todas as contas da corrida são "N + 1") e **botão Confirmar** na tela de opções da corrida (clicar na modalidade só escolhe; Confirmar avança).

## Corrida Matemática
| Origem | Conta | Efeito |
|---|---|---|
| caixa | + | acertou → turbo para si |
| caixa ou banana | − | fica lento na hora; acertou → livra |
| caixa | × | acertou → turbo para todos |
| caixa | ÷ | acertou → os outros ficam lentos (cada um ganha uma ÷ para se livrar) |
| latinha de nitro | + | acertou → nitro vai para o tanque |

Digita-se a resposta com as teclas 0–9 (envio automático); erro repete a conta.

### Contas da corrida (v6)
Dois seletores embaixo da modalidade (só aparecem com a Corrida Matemática escolhida):

1. **Operação:** tudo misturado, + adição, − subtração, × multiplicação ou ÷ divisão.
2. **Nível** (para + − × ÷): **só 1 … só 10** (o 2º número é sempre esse: só +3 → 7 + 3)
   ou **até 2 … até 10** (o 2º número vai de 1 até ele: até ×5 → 8 × 4).

Com uma operação escolhida, **todas** as contas da corrida são dela — também as das
caixas de lentidão, da ÷ dos outros e do nitro. Os efeitos das caixas continuam
sorteados (turbo, lentidão, turbo para todos, freio nos outros) e aparecem no título
da conta. Em **tudo misturado** a conta segue o efeito (como na v2–v4).
O outro número vai de 1 a 10 (na − o resultado vai de 0 a 9; na ÷ o resultado vai de
1 a 10, sempre exata). A escolha fica salva no jogo.

Na LAN os seletores aparecem em *Criar servidor* ao escolher Corrida Matemática; a
mensagem da sala mostra a escolha (ex.: "Contas: até ×5"). PCs com versão anterior
à v6 são recusados na Corrida Matemática (aviso no chat da sala).

No início de cada Corrida Matemática o `stdout.log` do jogo registra a escolha e
contas de exemplo ("MathRace: choice" / "MathRace: sample").

### Um jogador (v4)
*Um jogador* → escolher o kart → **Opções da corrida**: clicar em **Corrida Matemática**,
escolher operação e nível embaixo e clicar em **Confirmar** (vale para todas as
modalidades: o clique só escolhe, Confirmar avança).
Depois é a escolha normal de pista ou Grande Prêmio.
- Os karts da IA usam as mesmas regras, mas não "digitam": o nitro deles vai direto
  para o tanque e eles esperam a lentidão acabar. Quando a IA usa ÷, você fica lento
  e pode se livrar acertando a divisão.
- Em tela dividida só o 1º jogador digita contas; os outros jogadores locais usam os
  itens com a tecla normal, como a IA.
- Os recordes da Corrida Matemática ficam separados dos da corrida normal.
- Batalha, futebol e corrida normal na LAN continuam compatíveis com v3/v4; só a Corrida Matemática exige v6 em todos os PCs.
