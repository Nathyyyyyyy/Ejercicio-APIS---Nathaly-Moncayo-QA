#!/bin/bash
# Script de verificación del proyecto PetStore Karate
# Verifica que todos los archivos necesarios estén presentes

echo "========================================"
echo "VERIFICACIÓN DEL PROYECTO PETSTORE"
echo "========================================"
echo ""

# Contador de archivos
TOTAL=0
PRESENTES=0

# Función para verificar archivo
check_file() {
    TOTAL=$((TOTAL + 1))
    if [ -f "$1" ]; then
        echo "✓ $1"
        PRESENTES=$((PRESENTES + 1))
    else
        echo "✗ $1 [FALTA]"
    fi
}

# Verificar archivos de documentación
echo "📄 DOCUMENTACIÓN:"
check_file "readme.txt"
check_file "conclusiones.txt"
check_file "solucion-java-incompatibilidad.txt"
check_file "newman-instructions.txt"
check_file "RESUMEN-PROYECTO.txt"
check_file "INICIO-RAPIDO.txt"
echo ""

# Verificar configuración
echo "⚙️  CONFIGURACIÓN:"
check_file "pom.xml"
check_file "postman-petstore-collection.json"
echo ""

# Verificar código de pruebas
echo "🧪 CÓDIGO DE PRUEBAS:"
check_file "src/test/java/karate-config.js"
check_file "src/test/java/petstore/PetStoreTest.java"
check_file "src/test/java/petstore/petstore.feature"
echo ""

# Resumen
echo "========================================"
echo "RESUMEN:"
echo "========================================"
echo "Archivos verificados: $TOTAL"
echo "Archivos presentes: $PRESENTES"
echo "Archivos faltantes: $((TOTAL - PRESENTES))"
echo ""

if [ $PRESENTES -eq $TOTAL ]; then
    echo "✅ PROYECTO COMPLETO - Todos los archivos presentes"
    echo ""
    echo "Próximos pasos:"
    echo "1. Leer INICIO-RAPIDO.txt"
    echo "2. Elegir Newman o Karate"
    echo "3. Ejecutar las pruebas"
else
    echo "⚠️  PROYECTO INCOMPLETO - Faltan archivos"
    echo ""
    echo "Verifica que hayas descargado todos los archivos"
fi

echo ""
echo "========================================"

