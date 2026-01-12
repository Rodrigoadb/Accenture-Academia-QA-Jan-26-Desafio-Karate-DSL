Feature: Listar todos os livros disponíveis

  Background:
    Given url baseUrl

  @listarLivros
  Scenario: Buscar lista completa de livros

    Given path '/BookStore/v1/Books'
    When method get
    Then status 200

    And match response.books != null
    And match response.books[*].isbn contains '9781449325862'
    And match response.books[0].title != null