Feature: Ciclo de Vida Completo de la Orden - PetStore API

  Background:
    * url 'https://petstore.swagger.io/v2'

  Scenario: Crear, consultar, eliminar y validar eliminación de una orden
    Given path 'store/order'
    And request { "id":0, "petId":12345, "quantity":1, "shipDate":"2025-10-06T00:00:00.000Z", "status":"placed", "complete":true }
    When method post
    Then status 200
    * def orderId = response.id
    Given path 'store/order', orderId
    When method get
    Then status 200
    And match response.id == orderId
    Given path 'store/order', orderId
    When method delete
    Then status 200
    Given path 'store/order', orderId
    When method get
    Then status 404
