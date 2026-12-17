Feature: EuroLeague players

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-28 View the players list
    Given I am on Players > Overview for EuroLeague
    When I inspect the players list
    Then at least one player name should be displayed
    And the selected season should be visible

  Scenario: CORE-29 Open a player page
    Given I am on Players > Overview for EuroLeague
    And a player page link is available
    And I record the player's name
    When I select the player
    Then the player page should display the recorded name

  Scenario: CORE-30 Filter players by club
    Given I am on Players > Overview for EuroLeague with Filters open
    And the Club selector is available
    And a club with players is available to select
    And I have a reliable roster for that club and season for comparison
    When I select that club in Club and select Apply
    Then the selected club should be shown above the players list
    And at least one player should be displayed
    And each displayed player should belong to the selected club for the selected season
