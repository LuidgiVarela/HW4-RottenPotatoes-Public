Feature: find movies with the same director

  As a movie fan
  So that I can find related movies
  I want to search for movies by the same director

Background: movies have been added to database

  Given the following movies exist:
  | title                   | rating | release_date | director         |
  | Star Wars               | PG     | 25-May-1977  | George Lucas     |
  | THX-1138                | R      | 11-Mar-1971  | George Lucas     |
  | Blade Runner            | R      | 25-Jun-1982  | Ridley Scott     |
  | Alien                   | R      | 25-May-1979  | Ridley Scott     |
  | Mystery Movie           | PG     | 01-Jan-2000  |                  |

Scenario: add director to an existing movie
  Given I am on the edit page for "Mystery Movie"
  When I fill in "Diretor" with "Jane Director"
  And I press "Salvar filme"
  Then I should see "Filme atualizado com sucesso."
  And I should see "Jane Director"

Scenario: find movies with the same director
  Given I am on the details page for "Star Wars"
  When I follow "Find Movies With Same Director"
  Then I should see "Movies Directed by George Lucas"
  And I should see "Star Wars"
  And I should see "THX-1138"
  And I should not see "Blade Runner"

Scenario: find movies when the movie has no director
  Given I am on the details page for "Mystery Movie"
  When I follow "Find Movies With Same Director"
  Then I should see "'Mystery Movie' has no director info"
  And I should see "Todos os filmes"
