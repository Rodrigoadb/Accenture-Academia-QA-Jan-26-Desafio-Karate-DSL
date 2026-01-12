Feature: Associar livro ao usuário

  Background:
    Given url baseUrl

    * def userID = '6379adf5-ceda-4424-9542-3f2ceb54d5c0'
    * print 'UserID:', userID

    * def token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyTmFtZSI6IlJvZHJpZ28xNTk3NTM4IiwicGFzc3dvcmQiOiJSb2RyaWdvMTU5NzUzOEAiLCJpYXQiOjE3NjgyNTMxNjR9.ivlJIz4A4N6JNgxFFycpyrRMb2eM2H-nzZYlcIZGeVc"
    * print 'Token:', token

  @associarLivroComSucesso
  Scenario: Associar livro existente ao usuário com sucesso

    Given path '/BookStore/v1/Books'
    And header Authorization = 'Bearer ' + token
    And header Content-Type = 'application/json'
    And request
    """
    {
      "userId": "#(userID)",
      "collectionOfIsbns": [
        { "isbn": "9781593275846" }
      ]
    }
    """
    When method post
    Then status 201

    And match response.books[0].isbn == '9781593275846'
