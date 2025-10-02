@echo off
title IABRA - Interface Personalizada
color 0B

echo.
echo  ========================================
echo   IABRA - Interface Personalizada
echo  ========================================
echo.

echo [INFO] Verificando Docker...
docker --version >nul 2>&1
if errorlevel 1 (
    echo [ERRO] Docker não encontrado! Instale o Docker Desktop.
    pause
    exit /b 1
)

echo [INFO] Parando interface anterior...
docker stop iabra-webui >nul 2>&1
docker rm iabra-webui >nul 2>&1

echo [INFO] Mudando para diretório personalizado...
cd /d "D:\LocalDevAI\custom_webui"

echo [INFO] Iniciando IABRA Interface Personalizada...
docker-compose up -d

echo [INFO] Aguardando inicialização...
timeout /t 15 /nobreak >nul

echo [INFO] Verificando status...
docker ps | findstr "iabra-custom" >nul
if errorlevel 1 (
    echo [ERRO] Falha ao iniciar interface personalizada!
    echo [INFO] Verificando logs...
    docker-compose logs
    pause
    exit /b 1
)

echo.
echo  IABRA Interface Personalizada iniciada com sucesso!
echo.
echo  Abrindo no navegador: http://localhost:3000
echo  Interface totalmente personalizada
echo  Sem referências ao Open WebUI
echo.

start http://localhost:3000

echo [INFO] Pressione qualquer tecla para fechar...
pause >nul
