@echo off
REM Script de verificación del proyecto PetStore Karate (Windows)
REM Verifica que todos los archivos necesarios estén presentes

echo ========================================
echo VERIFICACION DEL PROYECTO PETSTORE
echo ========================================
echo.

set TOTAL=0
set PRESENTES=0

REM Documentación
echo [94m📄 DOCUMENTACION:[0m
call :check_file "readme.txt"
call :check_file "conclusiones.txt"
call :check_file "solucion-java-incompatibilidad.txt"
call :check_file "newman-instructions.txt"
call :check_file "RESUMEN-PROYECTO.txt"
call :check_file "INICIO-RAPIDO.txt"
echo.

REM Configuración
echo [94m⚙️  CONFIGURACION:[0m
call :check_file "pom.xml"
call :check_file "postman-petstore-collection.json"
echo.

REM Código
echo [94m🧪 CODIGO DE PRUEBAS:[0m
call :check_file "src\test\java\karate-config.js"
call :check_file "src\test\java\petstore\PetStoreTest.java"
call :check_file "src\test\java\petstore\petstore.feature"
echo.

REM Resumen
echo ========================================
echo RESUMEN:
echo ========================================
echo Archivos verificados: %TOTAL%
echo Archivos presentes: %PRESENTES%
set /a FALTANTES=%TOTAL%-%PRESENTES%
echo Archivos faltantes: %FALTANTES%
echo.

if %PRESENTES%==%TOTAL% (
    echo [92m✅ PROYECTO COMPLETO - Todos los archivos presentes[0m
    echo.
    echo Proximos pasos:
    echo 1. Leer INICIO-RAPIDO.txt
    echo 2. Elegir Newman o Karate
    echo 3. Ejecutar las pruebas
) else (
    echo [93m⚠️  PROYECTO INCOMPLETO - Faltan archivos[0m
    echo.
    echo Verifica que hayas descargado todos los archivos
)

echo.
echo ========================================
echo.
pause
exit /b

:check_file
set /a TOTAL+=1
if exist %~1 (
    echo [92m✓[0m %~1
    set /a PRESENTES+=1
) else (
    echo [91m✗[0m %~1 [FALTA]
)
exit /b

