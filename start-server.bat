@echo off
title Servidor de Minecraft

REM Configurar la memoria del servidor
set MIN_RAM=1G
set MAX_RAM=2G

echo ========================================
echo    SERVIDOR DE MINECRAFT 1.19.2
echo ========================================
echo.
echo Iniciando servidor...
echo Memoria asignada: %MIN_RAM% - %MAX_RAM%
echo.

REM Verificar si existe el archivo server.jar
if not exist server.jar (
    echo ERROR: No se encuentra el archivo server.jar
    echo Por favor, descarga el servidor de Minecraft primero
    pause
    exit /b
)

REM Iniciar el servidor
java -Xms%MIN_RAM% -Xmx%MAX_RAM% -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -jar server.jar nogui

pause