@Create
Feature: Create a new user

  Scenario: Create user successfully
    Given url Karate.config.baseUrlAutomationExercice
    And path '/createAccount'
     * header Accept = 'application/json'
    And request
      """
      {
      "name": "Rahma",
      "email": "Rahma23@gmail.com",
      "password": "louati123456",
      "title": "Mme", 
      "birth_date": "10", 
      "birth_month": "08", 
      "birth_year": "1990", 
      "firstname": "Rahma",
      "lastname": "Louati",
      "company": "QACAMPAGNY", 
      "address1": "Tunis", 
      "address2": "France", 
      "country": "Tunisia", 
      "zipcode": "92320",
       "state": "Tunis", 
       "city": "Paris", 
       "mobile_number": "+330123456"
      }
      """
   When method POST
   Then status 200
   And print response
   And match response.message == 'User created!'
   
