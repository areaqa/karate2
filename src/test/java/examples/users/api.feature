Feature: Signup test for Demoblaze API

  Background:
    * url 'https://api.demoblaze.com'

  Scenario: Crear un nuevo usuario en signup
    * def user =
      """
      {
        "username": "chile235",
        "password": "123456"
      }
      """

    Given path 'signup'
    And header Content-Type = 'application/json'
    And request user
    When method post
    Then status 200

    # Validación de body
    And match response.vacio == null

    # Imprimir response y status code
    * print 'Response (Sing up) nuevo usuario:', response
    * print 'status code:', responseStatus



  Scenario: Intentar crear un usuario ya existente
    * def user2 =
      """
      {
        "username": "test12345",
        "password": "123456"
      }
      """

    Given url 'https://api.demoblaze.com'
    And path 'signup'
    And header Content-Type = 'application/json'
    And request user2
    When method post
    Then status 200

    # Validación de body
    And match response == { errorMessage: "This user already exist." }

    # Imprimir response y status code
    * print 'Response (Sign up usuario ya existente):', response
    * print 'status code:', responseStatus



  Scenario: Usuario y password correcto en login
    * def user =
      """
      {
        "username": "chile205",
        "password": "123456"
      }
      """

    Given path 'login'
    And header Content-Type = 'application/json'
    And request user
    When method post
    Then status 200

    # Validación de body (solo prefijo del token)
    And match response contains "Auth_token:"

    # Imprimir response y status code
    * print 'Response (Log in) correcto en login:', response
    * print 'status code:', responseStatus



  Scenario: Usuario y password incorrecto en login
    * def user =
      """
      {
        "username": "chile205",
        "password": "27tt$$ppp"
      }
      """

    Given path 'login'
    And header Content-Type = 'application/json'
    And request user
    When method post
    Then status 200

    # Validación de body
    And match response == { errorMessage: "Wrong password." }

    # Imprimir response y status code
    * print 'Response (Log in) incorrecto en login:', response
    * print 'status code:', responseStatus












