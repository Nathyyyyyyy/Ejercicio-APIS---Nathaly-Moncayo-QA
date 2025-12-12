@echo off
REM ====================================================================
REM Script para configurar y ejecutar pruebas Karate con Amazon Corretto 11
REM ====================================================================

setlocal enabledelayedexpansion

echo.
echo ====================================================================
echo Configuración del Proyecto Karate - PetStore API
echo ====================================================================
echo.

REM Detectar la ruta del proyecto
set PROJECT_DIR=%~dp0
cd /d "%PROJECT_DIR%"

REM Intentar detectar Amazon Corretto 11 en rutas comunes
set JAVA_HOME=
set JAVA_CANDIDATES=^
    "C:\Program Files\Amazon Corretto\jdk11.0.29_11"^
    "C:\Program Files\Amazon Corretto\jdk11"^
    "C:\jdk-11"^
    "C:\Program Files\Java\amazon-corretto-11"^
    "C:\Program Files\Java\jdk-11"

for %%J in (%JAVA_CANDIDATES%) do (
    if exist %%J\bin\java.exe (
        set JAVA_HOME=%%J
        echo [INFO] Amazon Corretto 11 encontrado en: !JAVA_HOME!
        goto found_java
    )
)

if "!JAVA_HOME!"=="" (
    echo [ERROR] No se encontró Amazon Corretto 11 instalado.
    echo.
    echo Ubicaciones buscadas:
    for %%J in (%JAVA_CANDIDATES%) do echo   - %%J
    echo.
    echo Por favor, instale Amazon Corretto 11 desde:
    echo https://corretto.aws/downloads/latest/amazon-corretto-11-x64-windows-jdk.zip
    echo.
    pause
    exit /b 1
)

:found_java
echo [OK] Versión de Java:
"%JAVA_HOME%\bin\java" -version

REM Configurar variables de entorno
set PATH=%JAVA_HOME%\bin;%PATH%
set JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8

echo.
echo ====================================================================
echo Ejecutando pruebas con Maven
echo ====================================================================
echo.

REM Ejecutar maven test
mvn clean test ^
    -Dmaven.compiler.source=11 ^
    -Dmaven.compiler.target=11 ^
    -DargLine="-Dfile.encoding=UTF-8 --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.util=ALL-UNNAMED"

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Las pruebas fallaron. Ver salida arriba para detalles.
    pause
    exit /b 1
) else (
    echo.
    echo ====================================================================
    echo [SUCCESS] ¡Todas las pruebas completadas exitosamente!
    echo ====================================================================
    echo.
    echo Los reportes están disponibles en:
    echo   %PROJECT_DIR%target\surefire-reports\
    echo.
    pause
)

endlocal

