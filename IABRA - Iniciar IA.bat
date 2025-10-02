@echo off
title IABRA - Assistente de Programacao
color 0A

echo ========================================
echo    IABRA - Assistente de Programacao
echo ========================================
echo.
echo Iniciando sistemas...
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
echo [1/3] Iniciando IABRA WebUI...
docker start iabra-webui >nul 2>&1
if %errorlevel% neq 0 (
    echo Criando novo container IABRA WebUI...
    docker run -d --name iabra-webui -p 3000:8080 -v open-webui:/app/backend/data ghcr.io/open-webui/open-webui:main
)

REM Aguardar container inicializar
echo [2/3] Aguardando inicializacao...
timeout /t 5 /nobreak >nul

REM Iniciar LocalDevAI
echo [3/3] Iniciando LocalDevAI...
cd /d "D:\LocalDevAI"
start "LocalDevAI" python src/main.py

REM Aguardar um pouco e abrir navegador
timeout /t 3 /nobreak >nul
echo.
echo ========================================
echo    IABRA esta pronto para uso!
echo ========================================
echo.
echo Interfaces disponiveis:
echo - LocalDevAI: Interface grafica iniciada
echo - WebUI: http://localhost:3000
echo.
echo Abrindo WebUI no navegador...
start http://localhost:3000

echo.
echo Pressione qualquer tecla para fechar...
pause >nul