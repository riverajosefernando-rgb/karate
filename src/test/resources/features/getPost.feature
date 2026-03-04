Feature: Get Post

  Scenario: Get post by id

    Given url 'https://jsonplaceholder.typicode.com/posts/1'
    When method GET
    Then status 200
    And match response.id == 1


  Scenario: Validate structure

    Given url 'https://jsonplaceholder.typicode.com/posts/1'
    When method GET
    Then status 200

    And match response ==
"""
{
  userId: '#number',
  id: '#number',
  title: '#string',
  body: '#string'
}
"""

  Scenario: Create new post

    Given url 'https://jsonplaceholder.typicode.com/posts'

    And request
"""
{
 title: 'Karate Test',
 body: 'Testing API',
 userId: 1
}
"""

    When method POST
    Then status 201
    And match response.title == 'Karate Test'



  Scenario: Create post using Java object

    * def PostRequest = Java.type('com.qa.karate.model.PostRequest')

    * def req = new PostRequest()
    * req.title = 'Post Lombok'
    * req.body = 'Body Karate'
    * req.userId = 10

    Given url 'https://jsonplaceholder.typicode.com/posts'
    And request req

    When method POST
    Then status 201


  Scenario Outline: Validate posts

    Given url 'https://jsonplaceholder.typicode.com/posts/<id>'
    When method GET
    Then status 200
    And match response.id == <id>

    Examples:
      | id |
      | 1 |
      | 2 |
      | 3 |

  Scenario: Not found

    Given url 'https://jsonplaceholder.typicode.com/posts/9999'
    When method GET
    Then status 404