Feature: PetStore API Testing
  Pruebas completas de la API de PetStore para gestión de mascotas

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def petId = 12345
    * def currentTimestamp = function(){ return java.lang.System.currentTimeMillis() }

  Scenario: 1. Añadir una mascota a la tienda
    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
        "category": {
          "id": 1,
          "name": "Dogs"
        },
        "name": "Rocky",
        "photoUrls": [
          "https://example.com/photos/rocky.jpg"
        ],
        "tags": [
          {
            "id": 1,
            "name": "friendly"
          }
        ],
        "status": "available"
      }
      """
    When method POST
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky'
    And match response.status == 'available'
    And match response.category.name == 'Dogs'
    * print '=========================================='
    * print 'PASO 1: MASCOTA AÑADIDA EXITOSAMENTE'
    * print '=========================================='
    * print 'ID de la mascota:', response.id
    * print 'Nombre:', response.name
    * print 'Estatus:', response.status
    * print 'Categoría:', response.category.name
    * print 'Response completo:', response
    * print '=========================================='

  Scenario: 2. Consultar la mascota ingresada previamente por ID
    Given path 'pet', petId
    When method GET
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky'
    And match response.status == 'available'
    * print '=========================================='
    * print 'PASO 2: MASCOTA CONSULTADA POR ID'
    * print '=========================================='
    * print 'ID consultado:', petId
    * print 'Mascota encontrada:', response.name
    * print 'Estatus actual:', response.status
    * print 'Response completo:', response
    * print '=========================================='

  Scenario: 3. Actualizar el nombre de la mascota y el estatus a "sold"
    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
        "category": {
          "id": 1,
          "name": "Dogs"
        },
        "name": "Rocky Updated",
        "photoUrls": [
          "https://example.com/photos/rocky.jpg"
        ],
        "tags": [
          {
            "id": 1,
            "name": "friendly"
          }
        ],
        "status": "sold"
      }
      """
    When method PUT
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky Updated'
    And match response.status == 'sold'
    * print '=========================================='
    * print 'PASO 3: MASCOTA ACTUALIZADA'
    * print '=========================================='
    * print 'ID:', response.id
    * print 'Nombre anterior: Rocky'
    * print 'Nombre actualizado:', response.name
    * print 'Estatus anterior: available'
    * print 'Estatus actualizado:', response.status
    * print 'Response completo:', response
    * print '=========================================='

  Scenario: 4. Consultar la mascota modificada por estatus "sold"
    Given path 'pet/findByStatus'
    And param status = 'sold'
    When method GET
    Then status 200
    And match response != '#[0]'
    * def foundPet = karate.jsonPath(response, "$[?(@.id==" + petId + ")]")
    * print '=========================================='
    * print 'PASO 4: BÚSQUEDA POR ESTATUS "SOLD"'
    * print '=========================================='
    * print 'Estatus consultado: sold'
    * print 'Total de mascotas con estatus "sold":', response.length
    * print 'Mascota buscada (ID):', petId

    # Verificar si nuestra mascota está en los resultados
    * def ourPet = karate.filter(response, function(x){ return x.id == petId })
    * print 'Nuestra mascota encontrada:', ourPet.length > 0 ? 'SÍ' : 'NO'

    * if (ourPet.length > 0) karate.log('Detalles de nuestra mascota:', ourPet[0])
    * if (ourPet.length > 0) karate.log('Nombre:', ourPet[0].name)
    * if (ourPet.length > 0) karate.log('Estatus:', ourPet[0].status)

    * print 'Primeras 3 mascotas "sold" (muestra):'
    * def sample = response.length > 3 ? response.slice(0, 3) : response
    * karate.forEach(sample, function(pet, i){ karate.log('  ' + (i+1) + '. ID:', pet.id, '- Nombre:', pet.name, '- Status:', pet.status) })
    * print '=========================================='

