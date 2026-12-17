Feature: EuroLeague navigation

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-01 Open the EuroLeague homepage
    Given I have a web browser
    When I open "https://www.euroleaguebasketball.com/en"
    Then the page should display EuroLeague branding
    And the Menu control should be visible

  Scenario: CORE-02 Navigate to standings
    Given I am on the EuroLeague homepage with the Menu open
    When I select Standings
    Then a standings table containing at least one club should be displayed

  Scenario: CORE-03 Return to the homepage
    Given I am on the standings page
    And the EuroLeague logo or homepage link is available
    When I select the EuroLeague logo or homepage link
    Then the browser path should be "/en" ignoring a trailing slash
    And EuroLeague branding should be visible

  Scenario: CORE-04 Navigate to games
    Given I am on the EuroLeague homepage with the Menu open
    And the Games link is available
    When I select Games
    Then at least one game should be displayed with both team names

  Scenario: CORE-05 Open Stats from the main menu
    Given I am on the EuroLeague homepage with the Menu open
    When I select Stats
    Then the Stats page should be displayed
    And the Overview, Players and Teams links should be visible
