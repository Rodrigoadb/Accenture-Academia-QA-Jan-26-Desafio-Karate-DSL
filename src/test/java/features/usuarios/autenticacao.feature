Feature: Gerar token para autenticar Usuário
  Background:
    Given url baseUrl

    @token
    Scenario: Gerar Token
      * def dadosUsuario = read('file:target/features/usuarios/dadosTesteUsuario/usuarioID.json')
      * def userName = dadosUsuario.userName
      * def password = dadosUsuario.password

      Given path "/Account/v1/GenerateToken"
      And request
      """
      {
        "userName": "#(userName)",
        "password": "#(password)"
      }
      """
      When method post
      Then match response.token != null
      And print response.token