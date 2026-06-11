Feature: Pruebas API Demoblaze - Signup y Login

  Background:
    * url 'https://api.demoblaze.com'
    * header Content-Type = 'application/json'
    * def username = 'walterkarate' + java.lang.System.currentTimeMillis()
    * def password = '12345678'

  Scenario: Crear nuevo usuario en signup
    Given path 'signup'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    Then status 200
    And match response != null

  Scenario: Intentar crear usuario ya existente
    Given path 'signup'
    And request { username: 'walteremilio1989xx', password: '12345678' }
    When method post
    Then status 200
    And match response.errorMessage contains 'This user already exist'

  Scenario: Login con usuario y password correcto
    Given path 'login'
    And request { username: 'walteremilio1989xx', password: '12345678' }
    When method post
    Then status 200
    And match response contains 'Auth_token'

  Scenario: Login con usuario y password incorrecto
    Given path 'login'
    And request { username: 'walteremilio1989xx', password: '1234567890' }
    When method post
    Then status 200
    And match response.errorMessage contains 'Wrong password'
