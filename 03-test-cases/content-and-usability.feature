Feature: EuroLeague content and usability

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-16 Open a news article
    Given I am on the EuroLeague homepage
    And a news article is available
    And I record the article headline
    When I select the article
    Then the article page should display the recorded headline
    And the article body should contain text

  Scenario: CORE-17 View the homepage on a narrow screen
    Given I am viewing the homepage at a 375 by 812 pixel viewport
    When I open the navigation menu if it is collapsed
    Then the Standings link should be visible without overlapping other controls
    When I select Standings
    Then the standings table should be displayed

  Scenario: CORE-18 View standings on a narrow screen
    Given I am viewing standings at a 375 by 812 pixel viewport
    When I inspect the table and scroll horizontally if needed
    Then the first and last column headings should be readable
    And a club name and its displayed values should be readable without being cut off

  Scenario: CORE-19 Navigate with a keyboard
    Given I am on the EuroLeague homepage
    When I press Tab five times
    Then after each press the focused element should have a visible focus indicator
    And after each press the focused element should be visible on screen

  Scenario: CORE-20 Return to the homepage using Back
    Given I opened an article or navigation link from the homepage in the same tab
    When I use the browser Back button
    Then the browser path should be "/en/euroleague/" ignoring a trailing slash
    And the Standings navigation link should be visible
