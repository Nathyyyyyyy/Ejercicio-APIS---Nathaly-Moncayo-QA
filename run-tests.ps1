# ====================================================================
# Script PowerShell para ejecutar pruebas Karate con Amazon Corretto 11
# ====================================================================
#
# Uso: ./run-tests.ps1
#
# Este script:
# - Detecta Amazon Corretto 11 automáticamente
# - Configura variables de entorno
# - Ejecuta Maven clean test
# - Genera reportes
# - Muestra resultados
#
# Requisito: PowerShell 5.1 o superior
# ====================================================================

param(
    [string]$Action = "test",
    [string]$JavaHome = ""
)

# Colores para output
$Colors = @{
    Success = 'Green'
    Error   = 'Red'
    Warning = 'Yellow'
    Info    = 'Cyan'
}

function Write-Status {
    param([string]$Message, [string]$Status = "Info")
    $Color = $Colors[$Status]
    Write-Host "[$Status] $Message" -ForegroundColor $Color
}

function Find-JavaHome {
    $Candidates = @(
        "C:\Program Files\Amazon Corretto\jdk11.0.29_11",
        "C:\Program Files\Amazon Corretto\jdk11",
        "C:\jdk-11",
        "C:\Program Files\Java\amazon-corretto-11",
        "C:\Program Files\Java\jdk-11"
    )

    foreach ($candidate in $Candidates) {
        if (Test-Path "$candidate\bin\java.exe") {
            return $candidate
        }
    }

    return $null
}

# ====================================================================
# MAIN SCRIPT
# ====================================================================

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Karate Tests Runner - PetStore API                          ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Obtener directorio del proyecto
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
Set-Location $ProjectDir

Write-Status "Directorio del proyecto: $ProjectDir" "Info"

# Buscar JAVA_HOME
if ([string]::IsNullOrEmpty($JavaHome)) {
    Write-Status "Buscando Amazon Corretto 11..." "Info"
    $JavaHome = Find-JavaHome
}

if ([string]::IsNullOrEmpty($JavaHome)) {
    Write-Status "❌ Amazon Corretto 11 no encontrado" "Error"
    Write-Host ""
    Write-Host "Solución:"
    Write-Host "1. Descargar desde: https://corretto.aws/downloads/"
    Write-Host "2. Instalar en: C:\Program Files\Amazon Corretto\"
    Write-Host "3. Ejecutar este script nuevamente"
    Write-Host ""
    exit 1
}

Write-Status "Amazon Corretto 11 encontrado: $JavaHome" "Success"

# Verificar versión de Java
Write-Status "Verificando versión de Java..." "Info"
$JavaVersion = & "$JavaHome\bin\java.exe" -version 2>&1
Write-Host $JavaVersion

# Configurar variables de entorno
$env:JAVA_HOME = $JavaHome
$env:PATH = "$JavaHome\bin;$env:PATH"
$env:JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF-8"

Write-Status "Variables de entorno configuradas" "Success"

# Verificar Maven
Write-Status "Verificando Maven..." "Info"
$MavenVersion = mvn -version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Status "❌ Maven no encontrado o no accesible" "Error"
    Write-Host ""
    Write-Host "Solución:"
    Write-Host "1. Descargar desde: https://maven.apache.org/download.cgi"
    Write-Host "2. Instalar en: C:\Program Files\Apache\maven"
    Write-Host "3. Agregar a PATH: C:\Program Files\Apache\maven\bin"
    Write-Host ""
    exit 1
}
Write-Host $MavenVersion | Select-Object -First 1

Write-Status "Maven accesible" "Success"

# Ejecutar Maven según la acción
Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Ejecutando Pruebas                                           ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

switch ($Action) {
    "clean" {
        Write-Status "Limpiando proyecto..." "Info"
        mvn clean
    }

    "test" {
        Write-Status "Ejecutando tests..." "Info"
        mvn clean test `
            -Dmaven.compiler.source=11 `
            -Dmaven.compiler.target=11 `
            -DargLine="-Dfile.encoding=UTF-8 --add-opens=java.base/java.lang=ALL-UNNAMED"
    }

    "compile" {
        Write-Status "Compilando proyecto..." "Info"
        mvn clean compile
    }

    "verify" {
        Write-Status "Verificando proyecto..." "Info"
        mvn clean verify
    }

    default {
        Write-Status "Acción desconocida: $Action" "Warning"
        Write-Host "Acciones disponibles: test, clean, compile, verify"
        exit 1
    }
}

# Verificar resultado
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║  ✅ ÉXITO - Tests completados                                 ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Status "Reportes disponibles en: $ProjectDir\target\surefire-reports" "Success"
} else {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Red
    Write-Host "║  ❌ ERROR - Los tests fallaron                                ║" -ForegroundColor Red
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Red
    Write-Host ""
    Write-Status "Ver salida arriba para detalles" "Error"
    exit 1
}

