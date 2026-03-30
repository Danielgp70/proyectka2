Feature: Pruebas de actualización de idioma por ID vía PUT según contrato OpenAPI

Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 1
    * def idiomaOriginal = { id: 1, idioma: 'Español', descripcion: 'Idioma hablado en España y América Latina' }
    * def idiomaActualizado = { idioma: 'Español', descripcion: 'Idioma actualizado para pruebas' }

Scenario: Actualizar idioma - validar status 200 y tipos de datos en el body
    Given path 'idiomas', idiomaId
    And request idiomaActualizado
    When method PUT
    Then status 200
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario: Actualizar idioma y validar status 200 y body completo en la respuesta
    Given path 'idiomas', idiomaId
    And request idiomaActualizado
    When method PUT
    Then status 200
    And match response == {id: '#(idiomaId)', idioma: '#(idiomaActualizado.idioma)', descripcion: '#(idiomaActualizado.descripcion)' }

