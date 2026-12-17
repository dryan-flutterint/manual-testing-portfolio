Feature: EuroLeague games and results

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-11 View a completed game
    Given I am on Games > Schedule with a round containing a completed game selected
    When I inspect the completed game
    Then the home and away team names should be displayed
    And a numeric score should be displayed for each team

  Scenario: CORE-12 View an upcoming game
    Given I am on Games > Schedule with a round containing an upcoming game selected
    When I inspect the upcoming game
    Then the home and away team names should be displayed
    And the scheduled date or time should be displayed

  Scenario: CORE-13 Open game details
    Given I am on Games > Schedule with a round containing a completed game selected
    And the completed game's link is available
    And I record the game's two team names
    When I select the game
    Then the game page should display both recorded team names
    And the Game Center navigation should display Overview

  Scenario: CORE-14 Compare a completed game's score
    Given I am on Games > Schedule with a round containing a completed game selected
    And I record each team's name and score for the completed game
    When I open that game's details
    Then the game page should display each recorded team with its recorded score

  Scenario: CORE-15 Filter games
    Given I am on Games > Schedule with the Filter panel open
    And the Team selector is available
    And a team with games is available to select
    When I select that team in Team and select Apply
    Then at least one game should be displayed
    And every displayed game should include the selected team
    When I reopen Filter
    Then Team should show the selected team
