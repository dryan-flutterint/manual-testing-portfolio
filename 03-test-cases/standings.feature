Feature: EuroLeague standings

  Scenario: CORE-06 View the standings table
    Given I am on the standings page
    When I inspect the standings table
    Then club names and column headings should be visible and readable

  Scenario: CORE-07 Change the standings season
    Given I am on the standings page
    And another season is available
    When I select another season
    Then the selected season should be displayed
    And the standings table should update accordingly

  Scenario: CORE-08 Change the standings table view
    Given I am on the standings page
    And another table view is available
    When I select another table view
    Then the selected view should be displayed
    And the standings table should update accordingly

  Scenario: CORE-09 Open a club from standings
    Given I am on the standings page
    And a club name is a link
    When I select the club name
    Then the selected club's page should open

  Scenario: CORE-10 Return to standings from a club page
    Given I opened a club page from standings
    When I use the browser Back button
    Then the standings page should be displayed
