Feature: Pruebas de obtención de idioma por ID vía GET según contrato OpenAPI

Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 1
    * configure headers = { 'Content-Type': 'application/json' }

Scenario: Obtener idioma por ID y validar status 200 y tipos de datos en el body
    Given path 'idiomas', idiomaId
    When method GET
    Then status 200
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario: Obtener idioma por ID y validar status 200 y valor del id en el body
  Given path 'idiomas', idiomaId
    When method GET
    Then status 200
    And match response.id == idiomaId
