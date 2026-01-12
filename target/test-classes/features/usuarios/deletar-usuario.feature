Feature: Excluir usuario

  Background:
    Given url baseUrl

  @deletaUsuario
  Scenario Outline: <descricao-cenario>

    * def dadosUsuario = read('file:target/features/usuarios/dadosTesteUsuario/<body>')
    * print 'Dados lidos:', dadosUsuario

    * def userID = dadosUsuario.userID

    * def Usertoken = call read('classpath:features/usuarios/autenticacao.feature')

    * def token = Usertoken.response.token
    * print 'Token usado no delete:', token

    Given path '/Account/v1/User/' + userID
    And header Authorization = 'Bearer ' + token
    When method delete
    Then status <status-esperado>

    Examples:
      | descricao-cenario             | body          | status-esperado |
      | Usuario deletado com sucesso | usuarioID.json | 204              |

    @erroDeletarUsuario
  Scenario Outline: <descricao-cenario>

    * def dadosUsuario = read('file:target/features/usuarios/dadosTesteUsuario/<body>')
    * print 'Dados lidos:', dadosUsuario

    * def userID = dadosUsuario.userID

    * def Usertoken = call read('classpath:features/usuarios/autenticacao.feature')

    * def token = Usertoken.response.token
    * print 'Token usado no delete:', token

    Given path '/Account/v1/User/' + userID
    And header Authorization = 'Bearer ' + token
    When method delete
    Then status <status-esperado>

    Examples:
      | descricao-cenario             | body           | status-esperado |
      | Erro ao deletar usuario       | usuarioID.json | 200              |