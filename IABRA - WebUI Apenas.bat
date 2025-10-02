@echo off
title IABRA WebUI
color 0B

echo ========================================
echo         IABRA WebUI - Rapido
echo ========================================
echo.

REM Verificar se Docker esta rodando
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Docker nao esta rodando!
    echo Por favor, inicie o Docker Desktop primeiro.
    pause
    exit /b 1
)

REM Iniciar container IABRA WebUI
echo Iniciando IABRA WebUI...
docker start iabra-webui >nul 2>&1
if %errorlevel% neq 0 (
    echo Criando novo container...
    docker run -d --name iabra-webui -p 3000:8080 -v open-webui:/app/backend/data ghcr.io/open-webui/open-webui:main
)

REM Aguardar e abrir navegador
echo Aguardando inicializacao...
timeout /t 5 /nobreak >nul

echo.
echo IABRA WebUI disponivel em: http://localhost:3000
echo Abrindo navegador...
start http://localhost:3000

echo.
echo Pressione qualquer tecla para fechar...
pause >nul