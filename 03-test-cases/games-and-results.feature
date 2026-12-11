Feature: EuroLeague games and results

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-11 View a completed game
    Given a completed game is available on the games or results page
    When I inspect the game
    Then the home and away team names should be displayed
    And a numeric score should be displayed for each team

  Scenario: CORE-12 View an upcoming game
    Given a scheduled game is available on the games or results page
    When I inspect the game
    Then the home and away team names should be displayed
    And the scheduled date or time should be displayed

  Scenario: CORE-13 Open game details
    Given I am on the games or results page
    And a game details link is available
    And I record the game's two team names
    When I select the game
    Then the game details page should display both recorded team names

  Scenario: CORE-14 Compare a completed game's score
    Given I record each team's name and score for a completed game on the results page
    When I open that game's details
    Then the details page should display each recorded team with its recorded score

  Scenario: CORE-15 Filter games
    Given I am on the games page
    And a round selector is available
    And the displayed games can be identified by round
    When I select a round containing games
    Then the round selector should show the selected round
    And every displayed game should belong to the selected round
