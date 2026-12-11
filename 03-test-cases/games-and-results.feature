Feature: EuroLeague games and results

  Scenario: CORE-11 View a completed game
    Given a completed game is available on the games or results page
    When I inspect the game
    Then both teams and the final score should be visible

  Scenario: CORE-12 View an upcoming game
    Given a scheduled game is available on the games or results page
    When I inspect the game
    Then both teams and the scheduled date or time should be visible

  Scenario: CORE-13 Open game details
    Given I am on the games or results page
    And a game details link is available
    When I select the game
    Then the corresponding game's details should open

  Scenario: CORE-14 Compare a completed game's score
    Given I record a completed game's teams and score on the results page
    When I open that game's details
    Then the teams and score should match the results page

  Scenario: CORE-15 Filter games
    Given I am on the games page
    And a season or round selector is available
    When I select an available filter
    Then the selected filter should be displayed
    And the games should correspond to that filter
