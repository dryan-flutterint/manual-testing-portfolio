Feature: EuroLeague teams

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-25 View the teams list
    Given I am on the EuroLeague Teams page
    When I inspect the teams list
    Then at least one club name should be displayed
    And the selected season should be visible

  Scenario: CORE-26 Open a team page
    Given I am on the EuroLeague Teams page
    And a team page link is available
    And I record the team's name
    When I select the team
    Then the team page should display the recorded name

  Scenario: CORE-27 Open a team roster
    Given I am on the EuroLeague Teams page
    And a Roster link is available for a team
    And I record the team's name
    When I select Roster for that team
    Then the roster page should identify the recorded team
    And at least one player name should be displayed
