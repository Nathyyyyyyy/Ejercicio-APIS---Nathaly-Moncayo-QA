╔═══════════════════════════════════════════════════════════════════════════════╗
║                                                                               ║
║            PROYECTO: AUTOMATIZACIÓN DE PRUEBAS API PETSTORE CON KARATE       ║
║                                                                               ║
║                        GUIA COMPLETA DE EJECUCIÓN                            ║
║                                                                               ║
╚═══════════════════════════════════════════════════════════════════════════════╝


═══════════════════════════════════════════════════════════════════════════════
INFORMACIÓN DEL PROYECTO
═══════════════════════════════════════════════════════════════════════════════

Nombre:         Automatización PetStore API con Karate
Descripción:    Pruebas automatizadas de la API REST de PetStore
Lenguaje:       Gherkin (Feature files) + Java (JUnit5)
Framework:      Karate 1.4.0
JDK Requerido:  Amazon Corretto 11 (Versión 11.0.29)
Maven:          3.6.0 o superior


═══════════════════════════════════════════════════════════════════════════════
REQUISITOS PREVIOS
═══════════════════════════════════════════════════════════════════════════════

OBLIGATORIO:
  [OK] Amazon Corretto 11.0.29
  [OK] Apache Maven 3.6.0+
  [OK] Conexión a internet (para las pruebas de API)

OPCIONAL:
  [OK] IntelliJ IDEA Community o Ultimate Edition
  [OK] Visual Studio Code + Maven Extension Pack


═══════════════════════════════════════════════════════════════════════════════
PASO 1: INSTALAR AMAZON CORRETTO 11
═══════════════════════════════════════════════════════════════════════════════

1.1. Descargar Amazon Corretto 11:
   - Ir a: https://corretto.aws/downloads/latest/amazon-corretto-11-x64-windows-jdk.zip
   - O descargar el instalador MSI desde: https://corretto.aws/downloads/
   - Seleccionar "Windows" y la arquitectura apropiada (64-bit o 32-bit)

1.2. Instalar Amazon Corretto 11:

   OPCIÓN A: Usando el instalador MSI (RECOMENDADO)
   ────────────────────────────────────────────────
   a) Ejecutar el archivo .msi descargado
   b) Seguir el asistente de instalación
   c) Aceptar la ruta por defecto: C:\Program Files\Amazon Corretto\jdk11.0.29_11
   d) Completar la instalación

   OPCIÓN B: Descomprimiendo el archivo ZIP
   ────────────────────────────────────────
   a) Descargar el archivo ZIP
   b) Extraer en: C:\Program Files\Amazon Corretto\
   c) La estructura debe ser:
      C:\Program Files\Amazon Corretto\jdk11.0.29_11\bin\java.exe

1.3. Verificar la instalación:
   Abrir PowerShell o CMD y ejecutar:

   java -version

   Deberías ver una salida similar a:
   ────────────────────────────────
   openjdk version "11.0.29" 2024-01-16
   OpenJDK Runtime Environment Corretto-11.0.29.11.1 (build 11.0.29+11-post-Ubuntu-0ubuntu120.04)
   OpenJDK 64-Bit Server VM Corretto-11.0.29.11.1 (build 11.0.29+11-post-Ubuntu-0ubuntu120.04, mixed mode, sharing)


═══════════════════════════════════════════════════════════════════════════════
PASO 2: INSTALAR APACHE MAVEN
═══════════════════════════════════════════════════════════════════════════════

2.1. Descargar Maven:
   - Ir a: https://maven.apache.org/download.cgi
   - Descargar: apache-maven-3.9.6-bin.zip (o versión más reciente)

2.2. Instalar Maven:
   a) Extraer el archivo ZIP en: C:\Program Files\Apache\maven
   b) La estructura debe ser:
      C:\Program Files\Apache\maven\bin\mvn.cmd

2.3. Configurar variables de entorno:
   a) Abrir: Variables de entorno del Sistema
      - Windows 11: Botón derecho en Este equipo → Propiedades → Variables de entorno avanzadas
      - Windows 10: Panel de Control → Sistema → Configuración avanzada del sistema

   b) Crear o editar las siguientes variables:
      ┌─────────────────────────────────────────────────────────────┐
      │ Variable: JAVA_HOME                                         │
      │ Valor:    C:\Program Files\Amazon Corretto\jdk11.0.29_11    │
      └─────────────────────────────────────────────────────────────┘

      ┌─────────────────────────────────────────────────────────────┐
      │ Variable: MAVEN_HOME                                        │
      │ Valor:    C:\Program Files\Apache\maven                     │
      └─────────────────────────────────────────────────────────────┘

   c) Editar la variable PATH (agregar estas rutas):
      - %JAVA_HOME%\bin
      - %MAVEN_HOME%\bin

2.4. Verificar la instalación:
   Abrir una NUEVA ventana de PowerShell o CMD y ejecutar:

   mvn -version

   Deberías ver:
   ────────────────────────────────────
   Apache Maven 3.9.6 (...)
   Maven home: C:\Program Files\Apache\maven
   Java version: 11.0.29, ...
   Java home: C:\Program Files\Amazon Corretto\jdk11.0.29_11


═══════════════════════════════════════════════════════════════════════════════
PASO 3: VERIFICAR ESTRUCTURA DEL PROYECTO
═══════════════════════════════════════════════════════════════════════════════

Asegúrate que el proyecto tenga esta estructura:

karate/
├── pom.xml                                  <- Configuración Maven
├── src/
│   └── test/
│       └── java/
│           ├── karate-config.js             <- Configuración Karate
│           └── petstore/
│               ├── petstore.feature         <- Escenarios de prueba
│               └── PetStoreTest.java        <- Runner JUnit5
├── readme.txt                               <- Este archivo
├── conclusiones.txt                         <- Hallazgos del ejercicio
└── run-tests.bat                            <- Script para ejecutar pruebas


═══════════════════════════════════════════════════════════════════════════════
PASO 4: EJECUTAR LAS PRUEBAS
═══════════════════════════════════════════════════════════════════════════════

OPCIÓN A: Usando el script batch (RECOMENDADO - FÁCIL)
──────────────────────────────────────────────────────
1. Navegar a la carpeta del proyecto:
   cd C:\Users\Augusto\IdeaProjects\karate

2. Ejecutar el script:
   run-tests.bat

   Este script:
   [OK] Detecta automáticamente Amazon Corretto 11
   [OK] Limpia el proyecto
   [OK] Ejecuta todas las pruebas
   [OK] Genera reportes
   [OK] Muestra resultados


OPCIÓN B: Usando Maven directamente
────────────────────────────────────
1. Abrir PowerShell o CMD en la carpeta del proyecto

2. Ejecutar el comando:
   mvn clean test

3. Maven descargará automáticamente las dependencias y ejecutará las pruebas


OPCIÓN C: Desde IntelliJ IDEA
─────────────────────────────
1. Abrir el proyecto en IntelliJ IDEA
2. Click derecho en el archivo PetStoreTest.java
3. Seleccionar "Run 'PetStoreTest'"
4. Ver los resultados en la ventana de salida


═══════════════════════════════════════════════════════════════════════════════
ESTRUCTURA DE PRUEBAS
═══════════════════════════════════════════════════════════════════════════════

El proyecto incluye 4 escenarios principales:

┌──────────────────────────────────────────────────────────────────────────┐
│ ESCENARIO 1: Añadir una mascota a la tienda                            │
├──────────────────────────────────────────────────────────────────────────┤
│ • Método HTTP: POST                                                      │
│ • Endpoint: /pet                                                         │
│ • Entrada: JSON con datos de la mascota (name, category, status, etc.)  │
│ • Validaciones:                                                          │
│   - Status HTTP: 200                                                     │
│   - ID de mascota creado correctamente                                  │
│   - Nombre de mascota coincide                                           │
│   - Estatus inicial: "available"                                         │
└──────────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────────┐
│ ESCENARIO 2: Consultar la mascota por ID                                │
├──────────────────────────────────────────────────────────────────────────┤
│ • Método HTTP: GET                                                       │
│ • Endpoint: /pet/{petId}                                                │
│ • Entrada: ID de la mascota (12345)                                     │
│ • Validaciones:                                                          │
│   - Status HTTP: 200                                                     │
│   - ID coincide con lo buscado                                           │
│   - Nombre es "Rocky"                                                    │
│   - Estatus es "available"                                               │
└──────────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────────┐
│ ESCENARIO 3: Actualizar mascota (nombre y estatus a "sold")             │
├──────────────────────────────────────────────────────────────────────────┤
│ • Método HTTP: PUT                                                       │
│ • Endpoint: /pet                                                         │
│ • Entrada: JSON actualizado con name="Rocky Updated", status="sold"     │
│ • Validaciones:                                                          │
│   - Status HTTP: 200                                                     │
│   - Nombre actualizado a "Rocky Updated"                                │
│   - Estatus actualizado a "sold"                                         │
└──────────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────────┐
│ ESCENARIO 4: Buscar mascota por estatus "sold"                          │
├──────────────────────────────────────────────────────────────────────────┤
│ • Método HTTP: GET                                                       │
│ • Endpoint: /pet/findByStatus?status=sold                               │
│ • Entrada: Status = "sold"                                               │
│ • Validaciones:                                                          │
│   - Status HTTP: 200                                                     │
│   - Response es un array no vacío                                        │
│   - Nuestra mascota (ID 12345) está en los resultados                   │
│   - La mascota tiene estatus "sold"                                      │
└──────────────────────────────────────────────────────────────────────────┘


═══════════════════════════════════════════════════════════════════════════════
RESULTADOS Y REPORTES
═══════════════════════════════════════════════════════════════════════════════

Después de ejecutar las pruebas, encontrarás:

1. Salida en Consola:
   - Los 4 escenarios ejecutados
   - Cada paso imprime: inputs, outputs, validaciones
   - Estados de pase/fallo
   - Tiempos de ejecución

2. Reportes HTML:
   Ubicación: target/surefire-reports/

   Archivos generados:
   • TEST-petstore.PetStoreTest.xml  (Reporte XML)
   • petstore.PetStoreTest.txt        (Reporte de texto)

3. Artefactos generados:
   • target/classes/           (Clases compiladas)
   • target/test-classes/      (Clases de test compiladas)


═══════════════════════════════════════════════════════════════════════════════
SOLUCIÓN DE PROBLEMAS
═══════════════════════════════════════════════════════════════════════════════

PROBLEMA 1: "mvn: comando no encontrado" o "no se reconoce como comando"
──────────────────────────────────────────────────────────────────────
Solución:
  [OK] Verificar que Maven esté instalado en C:\Program Files\Apache\maven
  [OK] Agregar C:\Program Files\Apache\maven\bin a la variable PATH
  [OK] Reiniciar PowerShell o CMD después de cambiar variables de entorno
  [OK] Ejecutar: mvn -version para verificar


PROBLEMA 2: "The Java version does not match the ...required Java version"
──────────────────────────────────────────────────────────────────────────
Solución:
  [OK] Verificar que JAVA_HOME apunta a Amazon Corretto 11
  [OK] Ejecutar: java -version
  [OK] Debe mostrar "11.0.29" o similar
  [OK] Reiniciar PowerShell o CMD


PROBLEMA 3: Los tests fallan con "Connection refused" o "timeout"
──────────────────────────────────────────────────────────────────
Solución:
  [OK] Verificar conexión a internet
  [OK] Acceder a https://petstore.swagger.io/v2/pet/12345 en el navegador
  [OK] Si no funciona, el servidor puede estar temporalmente caído
  [OK] Esperar unos minutos y reintentar


PROBLEMA 4: "add-opens" opciones no funcionan
──────────────────────────────────────────────
Solución:
  [OK] Estas opciones son normales en Java 11
  [OK] Son necesarias para que Karate funcione correctamente
  [OK] No afectan los resultados de las pruebas


═══════════════════════════════════════════════════════════════════════════════
ENLACES ÚTILES
═══════════════════════════════════════════════════════════════════════════════

• PetStore API:       https://petstore.swagger.io/
• Karate Framework:   https://github.com/intuit/karate
• Amazon Corretto:    https://corretto.aws/
• Apache Maven:       https://maven.apache.org/
• JUnit 5:            https://junit.org/junit5/


═══════════════════════════════════════════════════════════════════════════════
NOTAS IMPORTANTES
═══════════════════════════════════════════════════════════════════════════════

1. Amazon Corretto 11:
   - Es una distribución gratuita de OpenJDK 11
   - Producida y soportada por Amazon
   - Compatible con Java 11
   - Recomendada para aplicaciones empresariales

2. Configuración de Karate:
   - El archivo karate-config.js define la URL base de la API
   - Los archivos .feature contienen los escenarios en Gherkin
   - Cada Scenario es independiente y se puede ejecutar por separado

3. Variables y Parámetros:
   - Los test usan ID = 12345 para la mascota de prueba
   - Las variables se definen en el Background
   - Se pueden reutilizar en múltiples escenarios

4. Tiempo de Ejecución:
   - Cada test toma 1-3 segundos aproximadamente
   - Total: 4-12 segundos para toda la suite
   - Depende de la latencia de red a la API

5. Seguridad:
   - Las pruebas no requieren autenticación
   - La API de PetStore es de acceso público
   - No se exponen credenciales ni datos sensibles


═══════════════════════════════════════════════════════════════════════════════

¿Preguntas o problemas? Ver el archivo conclusiones.txt para más detalles.

═══════════════════════════════════════════════════════════════════════════════
Última actualización: Diciembre 2025
Versión: 2.0
═══════════════════════════════════════════════════════════════════════════════

