Feature: Users API

  Background:
    * url baseUrl

  Scenario: Create a new user
    Given path 'users'
    And request { name: 'Juan Pérez', email: 'juan.perez@example.com', age: 30 }
    When method post
    Then status 201
    And match response == { id: '#number', name: 'Juan Pérez', email: 'juan.perez@example.com', age: 30 }

  Scenario: Get user by id
    Given path 'users', 1
    When method get
    Then status 200
    And match response contains { id: 1 }

  Scenario: Update a user
    Given path 'users', 1
    And request { name: 'Juan P.', email: 'juan.p@example.com', age: 31 }
    When method put
    Then status 200
    And match response.name == 'Juan P.'

  Scenario: Delete a user
    Given path 'users', 1
    When method delete
    Then status 204
