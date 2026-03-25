@echo off
title Limpeza de Navegadores - Utilitario TI
color 0A

:: Caminho do log na rede
set LOGDIR=C:\Caminho
set LOGFILE=%LOGDIR%\limpeza_log.txt

:: Criar pasta caso nao exista
if not exist "%LOGDIR%" mkdir "%LOGDIR%"

:menu
cls
echo ==================================================
echo         UTILITARIO DE LIMPEZA - NAVEGADORES
echo ==================================================
echo.
echo   [1] Limpar CACHE dos navegadores
echo   [2] Limpar COOKIES (todos os sites)
echo   [0] Sair
echo.
echo ==================================================
echo.

set /p opcao=Digite a opcao desejada: 

if "%opcao%"=="1" goto cache
if "%opcao%"=="2" goto cookies
if "%opcao%"=="0" exit

echo.
echo [!] Opcao invalida...
timeout /t 2 >nul
goto menu


:fechar
echo.
echo [*] Fechando navegadores...
taskkill /IM chrome.exe /F >nul 2>&1
taskkill /IM msedge.exe /F >nul 2>&1
taskkill /IM firefox.exe /F >nul 2>&1
timeout /t 1 >nul
goto :eof


:loading
cls
echo.
echo Aguarde, processando...
echo.
echo [#####               ]
timeout /t 1 >nul
cls
echo.
echo Aguarde, processando...
echo.
echo [##########          ]
timeout /t 1 >nul
cls
echo.
echo Aguarde, processando...
echo.
echo [###############     ]
timeout /t 1 >nul
cls
echo.
echo Aguarde, processando...
echo.
echo [####################]
timeout /t 1 >nul
goto :eof


:log
:: Data/hora formatada + usuario + maquina
echo [%date% %time%] Usuario: %USERNAME% ^| PC: %COMPUTERNAME% ^| Acao: %1 >> "%LOGFILE%"
goto :eof


:cache
call :fechar
call :loading

echo.
echo [*] Limpando CACHE...

:: Chrome
for /d %%i in ("%LOCALAPPDATA%\Google\Chrome\User Data\*") do (
    rd /s /q "%%i\Cache" >nul 2>&1
    rd /s /q "%%i\Code Cache" >nul 2>&1
    rd /s /q "%%i\GPUCache" >nul 2>&1
)

:: Edge
for /d %%i in ("%LOCALAPPDATA%\Microsoft\Edge\User Data\*") do (
    rd /s /q "%%i\Cache" >nul 2>&1
    rd /s /q "%%i\Code Cache" >nul 2>&1
    rd /s /q "%%i\GPUCache" >nul 2>&1
)

:: Firefox
rd /s /q "%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cache2" >nul 2>&1

call :log "Limpeza de CACHE"

echo.
echo ==================================================
echo        [OK] CACHE LIMPO COM SUCESSO
echo ==================================================
echo.
pause
goto menu


:cookies
call :fechar

cls
echo ==================================================
echo               ATENCAO
echo ==================================================
echo.
echo  Isso ira deslogar TODOS os sites!
echo.
echo ==================================================
echo.
pause

call :loading

echo.
echo [*] Removendo COOKIES...

:: Chrome
for /d %%i in ("%LOCALAPPDATA%\Google\Chrome\User Data\*") do (
    del /f /q "%%i\Network\Cookies" >nul 2>&1
)

:: Edge
for /d %%i in ("%LOCALAPPDATA%\Microsoft\Edge\User Data\*") do (
    del /f /q "%%i\Network\Cookies" >nul 2>&1
)

:: Firefox
del /f /q "%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cookies.sqlite" >nul 2>&1

call :log "Limpeza de COOKIES"

echo.
echo ==================================================
echo       [OK] COOKIES REMOVIDOS COM SUCESSO
echo ==================================================
echo.
pause
goto menu