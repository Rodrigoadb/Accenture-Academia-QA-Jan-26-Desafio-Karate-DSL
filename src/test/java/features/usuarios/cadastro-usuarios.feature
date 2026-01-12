Feature: Cadastro Usuarios

  Background:
    Given url baseUrl

  @usuarioCriadoComSucesso
  Scenario Outline: <descricao-cenario>
    * def nameUser = Java.type('features.support.utils.Utils').gerarUsername()
    * print 'Username gerado:', nameUser

    * def passwordUser = Java.type('features.support.utils.Utils').gerarSenha()
    * print 'Senha gerada:', passwordUser

    * def bodyRequest = read('classpath:features/usuarios/dadosTesteUsuario/<body>')

    Given path "/Account/v1/User"
    And request bodyRequest
    When method post
    Then status <status-esperado>
    And match response.username == '#string'
    And match response.books == '#[]'
    And print response

    * karate.write(bodyRequest,'features/usuarios/dadosTesteUsuario/usuarioID.json')

    Examples:
      | descricao-cenario             | body                               | status-esperado |
      | Cadastrar usuario com sucesso | cadastrar-usuario-com-sucesso.json | 201              |

    @usuarioerro
    Scenario Outline: <descricao-cenario-erro>
      * def bodyRequest = read('classpath:features/usuarios/dadosTesteUsuario/<body>')

      Given path "/Account/v1/User"
      And request bodyRequest
      When method post
      Then status <status-esperado>
      And match response.code == '1204'
      And match response.message == 'User exists!'
      * print response

    Examples:
      |     descricao-cenario-erro    |              body              | status-esperado |
      |Erro usuario ja cadastrado|cadastrar-usuario-existente.json|        406      |
