# 🥋 Karate DSL – Automação de Testes de API (BookStore)

Projeto de estudos para **automação de testes de API utilizando Karate DSL**, usando **Java + Maven**, com foco na **API BookStore (DemoQA)**. Este repositório foi criado para aprendizado prático, organização de testes e evolução em automação de APIs.

---

## 📚 Sobre o Projeto

Este projeto foi desenvolvido como parte do meu aprendizado em **Karate DSL**, explorando desde a criação da estrutura do projeto até a escrita de testes automatizados.

O foco principal neste momento é entender:

* Estrutura de projetos Karate
* Organização de features por domínio
* Criação de usuários
* Uso de configurações globais

---

## 🛠️ Criação do Projeto

O projeto foi criado utilizando o **archetype oficial do Karate**, com o seguinte comando:

```bash
mvn archetype:generate \
  "-DarchetypeGroupId=io.karatelabs" \
  "-DarchetypeArtifactId=karate-archetype" \
  "-DarchetypeVersion=1.5.1" \
  "-DgroupId=com.mycompany" \
  "-DartifactId=myproject" \
  -DinteractiveMode=false
```

Após a geração inicial:

* O projeto foi importado no **IntelliJ IDEA**
* As pastas foram organizadas manualmente conforme a necessidade do projeto
* As features foram separadas por domínio (usuários, livros, suporte)

---

## 📁 Estrutura do Projeto

A estrutura atual do projeto está organizada da seguinte forma:

```text
myproject/
├── .idea/
├── src/
│   └── test/
│       ├── java/
│       │   ├── features/
│       │   │   ├── Livro/
│       │   │   │   ├── cadastro-livro.feature
│       │   │   │   └── listar-livros.feature
│       │   │   ├── usuarios/
│       │   │   │   ├── dadosTesteUsuario/
│       │   │   │   ├── autenticacao.feature
│       │   │   │   ├── cadastro-usuarios.feature
│       │   │   │   └── deletar-usuario.feature
│       │   │   └── support/
│       │   │       ├── config/
│       │   │       │   └── baseUrl.yaml
│       │   │       └── utils/
│       │   │           └── Utils.java
│       │   └── KarateTest.java
│       └── resources/
│           ├── karate-config.js
│           └── logback-test.xml
├── target/
│   └── features/
├── pom.xml
└── README.md
```

---

## 📂 O que é a pasta `.idea`?

A pasta **`.idea`** é criada automaticamente pela **IntelliJ IDEA**.

Ela armazena:

* Configurações do projeto na IDE
* Informações de módulos e dependências
* Preferências locais de execução

📌 **Importante:**

* A pasta `.idea` **não é utilizada pelo Karate nem pelo Maven**
* Normalmente **não deve ser versionada** (fica no `.gitignore`)
* Existe apenas para facilitar o uso do projeto dentro da IDE

---

## ✨ Funcionalidade Demonstrada

Neste repositório, o exemplo principal demonstrado é:

✅ **Criar usuário na API BookStore**

As demais features (autenticação, livros e deleção) fazem parte da estrutura, mas o foco deste README é o fluxo de criação de usuário.

---

## 🧪 Exemplo de Teste – Criar Usuário

📂 `src/test/java/features/usuarios/cadastro-usuarios.feature`

```gherkin
Feature: Cadastro de usuários

  Scenario: Criar usuário com sucesso
    Given url baseUrl
    And path '/Account/v1/User'
    And request
    """
    {
      "userName": "usuarioTeste123",
      "password": "Senha@123"
    }
    """
    When method post
    Then status 201
    And match response.userID != null
```

---

## ▶️ Como Executar os Testes

### Pré-requisitos

* Java 17 ou superior
* Maven 3.8+

### Executar os testes

```bash
mvn test
```

A execução utiliza o runner `KarateTest.java`.

Também é possível controlar a execução utilizando **tags** definidas no runner ou nos cenários.

---

## 📊 Relatórios

Após a execução dos testes, o Karate gera relatórios automaticamente em:

```text
target/karate-reports/karate-summary.html
```

Esses relatórios mostram detalhes de cada cenário executado, requests, responses e tempos.

---

## 👨‍💻 Autor

**Rodrigo Alves**
Estudante e praticante de automação de testes de API com Karate DSL

---

⭐ Projeto criado com foco em aprendizado, organização e evolução profissional.

