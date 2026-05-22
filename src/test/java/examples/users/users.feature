Feature: Users CRUD en Serverest
  Esta feature cubre la historia de usuario y las especificaciones para la gestión de usuarios.

  Background:
    * url baseUrl
    * configure headers = { 'Content-Type': 'application/json' }

  Scenario: Crear un usuario válido
    Given path 'users'
    And request { name: 'Juan Pérez', email: 'juan.perez.' + java.lang.System.currentTimeMillis() + '@example.com', age: 28 }
    When method post
    Then status 201
    And match response == { id: '#number', name: '#string', email: '#string', age: '#number' }
    And match response.email contains '@example.com'

  Scenario: Crear un usuario sin email (negativo)
    Given path 'users'
    And request { name: 'Ana Gómez', age: 25 }
    When method post
    Then status 400
    And match response.message contains 'email'

  Scenario: Obtener un usuario existente
    * def newUser = { name: 'Luis Torres', email: 'luis.' + java.lang.System.currentTimeMillis() + '@example.com', age: 35 }
    Given path 'users'
    And request newUser
    When method post
    Then status 201
    * def createdId = response.id

    Given path 'users', createdId
    When method get
    Then status 200
    And match response == { id: createdId, name: newUser.name, email: newUser.email, age: newUser.age }

  Scenario: Obtener un usuario inexistente (negativo)
    Given path 'users', 999999
    When method get
    Then status 404
    And match response.message contains 'not found'

  Scenario: Actualizar un usuario existente
    * def updatedUser = { name: 'Pedro Martínez', email: 'pedro.' + java.lang.System.currentTimeMillis() + '@example.com', age: 42 }
    Given path 'users'
    And request updatedUser
    When method post
    Then status 201
    * def userId = response.id

    Given path 'users', userId
    And request { name: 'Pedro M.', email: updatedUser.email, age: 43 }
    When method put
    Then status 200
    And match response.name == 'Pedro M.'
    And match response.age == 43

  Scenario: Actualizar usuario con email inválido (negativo)
    * def invalidUpdate = { name: 'Lucía', email: 'invalid-email', age: 29 }
    Given path 'users'
    And request invalidUpdate
    When method post
    Then status 201
    * def badUserId = response.id

    Given path 'users', badUserId
    And request { name: 'Lucía', email: 'invalid-email', age: 29 }
    When method put
    Then status 400
    And match response.message contains 'email'

  Scenario: Eliminar un usuario existente
    * def deleteUser = { name: 'Sofía Ramírez', email: 'sofia.' + java.lang.System.currentTimeMillis() + '@example.com', age: 31 }
    Given path 'users'
    And request deleteUser
    When method post
    Then status 201
    * def deleteId = response.id

    Given path 'users', deleteId
    When method delete
    Then status 204

  Scenario: Eliminar usuario ya eliminado (negativo)
    Given path 'users', deleteId
    When method delete
    Then status 404
    And match response.message contains 'not found'
