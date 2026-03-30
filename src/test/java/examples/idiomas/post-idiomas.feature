Feature: Pruebas de creación de idiomas vía POST según contrato OpenAPI

Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaRequest = { idioma: 'Francés', descripcion: 'Idioma hablado en Francia' }

Scenario: Crear idioma y exitosamente - validar status 201 y tipos de dato en la respuesta
    Given path 'idiomas'
    And request idiomaRequest
    When method POST
    Then status 201
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario Outline: Crear idioma y validar status 201 y body de respuesta <idioma>
    Given path 'idiomas'
    Given request { idioma: '<idioma>', descripcion: '<descripcion>' }
    When method POST
    Then status 201
    And match response == { id: '#number', idioma: '<idioma>', descripcion: '<descripcion>' }

    Examples:
      | idioma     | descripcion                        |
      | Portugues  | Idioma hablado en Brasil           |
      | Aleman     | Idioma hablado principalmente en Alemania |
