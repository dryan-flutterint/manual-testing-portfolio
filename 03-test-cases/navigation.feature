Feature: EuroLeague navigation

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-01 Open the EuroLeague homepage
    Given I have a web browser
    When I open "https://www.euroleaguebasketball.net/en/euroleague/"
    Then the page should display EuroLeague branding
    And a Standings navigation link should be visible

  Scenario: CORE-02 Navigate to standings
    Given I am on the EuroLeague homepage
    When I select Standings
    Then a standings table containing at least one club should be displayed

  Scenario: CORE-03 Return to the homepage
    Given I am on the standings page
    And the EuroLeague logo or homepage link is available
    When I select the EuroLeague logo or homepage link
    Then the browser path should be "/en/euroleague/" ignoring a trailing slash
    And the Standings navigation link should be visible

  Scenario: CORE-04 Navigate to games
    Given I am on the EuroLeague homepage
    And a games or results navigation link is available
    When I select the games or results link
    Then at least one game should be displayed with both team names

  Scenario: CORE-05 Open a main navigation link
    Given I am on the EuroLeague homepage
    And I have recorded a main navigation link's text and confirmed destination
    When I select that link
    Then the browser should open the confirmed destination
