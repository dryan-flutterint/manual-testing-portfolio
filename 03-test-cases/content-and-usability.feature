Feature: EuroLeague content and usability

  Scenario: CORE-16 Open a news article
    Given I am on the EuroLeague homepage
    And a news article is available
    When I select the article
    Then the selected article should open
    And its headline and content should be visible

  Scenario: CORE-17 View the homepage on a narrow screen
    Given I am viewing the homepage on a phone or narrow browser window
    When I inspect the page
    Then the main content should be readable
    And navigation should be usable

  Scenario: CORE-18 View standings on a narrow screen
    Given I am viewing standings on a phone or narrow browser window
    When I inspect the table
    Then club names and table information should be readable and accessible

  Scenario: CORE-19 Navigate with a keyboard
    Given I am on the EuroLeague homepage
    When I use Tab to move through interactive elements
    Then focus should be visible
    And interactive elements should be reachable

  Scenario: CORE-20 Return to the homepage using Back
    Given I opened an article or navigation link from the homepage
    When I use the browser Back button
    Then the homepage should be displayed
