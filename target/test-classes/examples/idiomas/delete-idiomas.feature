Feature: Pruebas de eliminación de idioma por ID vía DELETE según contrato OpenAPI

Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 1

Scenario: Eliminar idioma por ID y validar status 204 y body vacío

    Given path 'idiomas', idiomaId
    When method DELETE
    Then status 204
    And match response == ''
