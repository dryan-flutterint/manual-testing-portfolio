Feature: EuroLeague navigation

  Scenario: CORE-01 Open the EuroLeague homepage
    Given I have a web browser
    When I open "https://www.euroleaguebasketball.net/en/euroleague/"
    Then the EuroLeague homepage should load
    And its main content should be visible

  Scenario: CORE-02 Navigate to standings
    Given I am on the EuroLeague homepage
    When I select Standings
    Then the standings page should open

  Scenario: CORE-03 Return to the homepage
    Given I am on the standings page
    When I select the EuroLeague logo or homepage link
    Then the EuroLeague homepage should open

  Scenario: CORE-04 Navigate to games
    Given I am on the EuroLeague homepage
    And a games or results navigation link is available
    When I select the games or results link
    Then a page showing games or results should open

  Scenario: CORE-05 Open a main navigation link
    Given I am on the EuroLeague homepage
    When I select a main navigation link
    Then the corresponding page should open
