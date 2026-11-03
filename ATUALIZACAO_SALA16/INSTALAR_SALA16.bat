@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
title Atualizacao Sala16 v6 - SuperTuxKart 1.5

rem ==========================================================================
rem  Atualizacao Sala16 v6 para o SuperTuxKart 1.5
rem   v1 rede da sala de aula (16 jogadores, sala fantasma, quedas de Wi-Fi)
rem   v2 Corrida Matematica na LAN
rem   v3 16 jogadores em batalha, captura a bandeira e futebol
rem   v4 Corrida Matematica tambem no modo um jogador (contra a IA)
rem   v6 contas da corrida escolhidas pelo professor (so +1 ... ate /10 ou misturado) e botao Confirmar
rem
rem  Uso:  INSTALAR_SALA16.bat                 menu (1 instalar, 2 desfazer)
rem        INSTALAR_SALA16.bat /auto           instala sem perguntar (Veyon)
rem        INSTALAR_SALA16.bat /auto "pasta"   instala na pasta indicada
rem ==========================================================================

set "VERSAO=Sala16 v6 (28/10/2026) - contas da corrida e botao Confirmar"
set "ORIGEM=%~dp0arquivos"
set "AUTO="
if /i "%~1"=="/auto" (set "AUTO=1" & shift)

rem ---- onde esta o jogo ----------------------------------------------------
set "STK="
if not "%~1"=="" if exist "%~1\supertuxkart.exe" set "STK=%~1"
if not defined STK if exist "C:\Users\SME\Program Files\SuperTuxKart 1.5\supertuxkart.exe" set "STK=C:\Users\SME\Program Files\SuperTuxKart 1.5"
if not defined STK if exist "%ProgramFiles%\SuperTuxKart 1.5\supertuxkart.exe" set "STK=%ProgramFiles%\SuperTuxKart 1.5"
if not defined STK if exist "%ProgramFiles(x86)%\SuperTuxKart 1.5\supertuxkart.exe" set "STK=%ProgramFiles(x86)%\SuperTuxKart 1.5"
if not defined STK if exist "%USERPROFILE%\Program Files\SuperTuxKart 1.5\supertuxkart.exe" set "STK=%USERPROFILE%\Program Files\SuperTuxKart 1.5"
if not defined STK (
    echo SuperTuxKart 1.5 nao encontrado neste computador.
    echo Rode assim:  INSTALAR_SALA16.bat /auto "C:\pasta\do\SuperTuxKart 1.5"
    if not defined AUTO pause
    exit /b 1
)
set "LOG=%STK%\sala16_atualizacao.log"
set "BK=%STK%\backup_original"

rem ---- permissao de escrita (Program Files pede administrador) -------------
2>nul (echo teste> "%STK%\sala16_teste.tmp") && del /q "%STK%\sala16_teste.tmp" >nul 2>&1 && goto :tem_permissao
if defined AUTO (
    echo Sem permissao para gravar em "%STK%". Rode como administrador.
    exit /b 2
)
echo Pedindo permissao de administrador para gravar em "%STK%"...
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" >nul 2>&1
exit /b 0
:tem_permissao

if defined AUTO goto :instalar

:menu
cls
echo.
echo  ==============================================================
echo    %VERSAO%
echo    Jogo em: %STK%
echo  ==============================================================
echo.
echo    1 - Instalar / atualizar
echo    2 - Desfazer (volta os arquivos guardados em backup_original)
echo    3 - Sair
echo.
set "OPC="
set /p "OPC=  Escolha: "
if "%OPC%"=="1" goto :instalar
if "%OPC%"=="2" goto :restaurar
if "%OPC%"=="3" exit /b 0
goto :menu

rem ==========================================================================
:instalar
echo [%date% %time%] Instalando %VERSAO% em "%STK%">> "%LOG%"
if not exist "%ORIGEM%\supertuxkart.exe" (
    echo Pasta "arquivos" nao encontrada ao lado deste .bat.
    echo [%date% %time%] ERRO: pasta arquivos ausente>> "%LOG%"
    if not defined AUTO pause
    exit /b 3
)
taskkill /im supertuxkart.exe /f >nul 2>&1
timeout /t 1 /nobreak >nul

rem Guarda os arquivos que serao trocados (so na primeira vez)
if not exist "%BK%\supertuxkart.exe" (
    mkdir "%BK%\data\gui\screens\online" >nul 2>&1
    copy /y "%STK%\supertuxkart.exe" "%BK%\supertuxkart.exe" >nul
    copy /y "%STK%\data\gui\screens\race_setup.stkgui" "%BK%\data\gui\screens\race_setup.stkgui" >nul
    copy /y "%STK%\data\gui\screens\online\create_server.stkgui" "%BK%\data\gui\screens\online\create_server.stkgui" >nul
    if exist "%STK%\sala16_versao.txt" (
        echo [%date% %time%] backup criado a partir de uma versao Sala16 anterior>> "%LOG%"
    ) else (
        echo [%date% %time%] backup do jogo original criado>> "%LOG%"
    )
) else if not exist "%BK%\data\gui\screens\race_setup.stkgui" (
    rem backups das versoes v1-v3 nao tinham esta tela (era a original)
    mkdir "%BK%\data\gui\screens" >nul 2>&1
    copy /y "%STK%\data\gui\screens\race_setup.stkgui" "%BK%\data\gui\screens\race_setup.stkgui" >nul
)

set "FALHOU="
call :copiar "supertuxkart.exe"
call :copiar "data\gui\screens\race_setup.stkgui"
call :copiar "data\gui\screens\online\create_server.stkgui"
call :copiar "data\gui\icons\mode_math.png"
call :copiar "sala16-codigo-fonte.patch"

if defined FALHOU (
    echo.
    echo  ATENCAO: algum arquivo nao foi copiado. Veja "%LOG%".
    echo [%date% %time%] TERMINOU COM ERRO>> "%LOG%"
    if not defined AUTO pause
    exit /b 4
)
> "%STK%\sala16_versao.txt" echo %VERSAO%
echo [%date% %time%] OK>> "%LOG%"
echo.
echo  Pronto: %VERSAO%
echo  Corrida Matematica: escolha a operacao e o nivel das contas embaixo do modo e clique em Confirmar.
if not defined AUTO pause
exit /b 0

:copiar
set "ARQ=%~1"
for %%D in ("%STK%\%ARQ%") do if not exist "%%~dpD" mkdir "%%~dpD" >nul 2>&1
copy /y "%ORIGEM%\%ARQ%" "%STK%\%ARQ%" >nul 2>&1
fc /b "%ORIGEM%\%ARQ%" "%STK%\%ARQ%" >nul 2>&1
if errorlevel 1 (
    set "FALHOU=1"
    echo   ERRO  %ARQ%
    echo [%date% %time%]   ERRO ao copiar %ARQ%>> "%LOG%"
) else (
    echo   ok    %ARQ%
    echo [%date% %time%]   ok %ARQ%>> "%LOG%"
)
exit /b 0

rem ==========================================================================
:restaurar
if not exist "%BK%\supertuxkart.exe" (
    echo  Nao ha backup em "%BK%".
    pause
    goto :menu
)
taskkill /im supertuxkart.exe /f >nul 2>&1
timeout /t 1 /nobreak >nul
xcopy /y /e /i /q "%BK%\*" "%STK%\" >nul
del /q "%STK%\sala16_versao.txt" >nul 2>&1
echo [%date% %time%] Arquivos do backup_original restaurados>> "%LOG%"
echo  Arquivos restaurados.
pause
goto :menu
