Feature: EuroLeague standings

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-06 View the standings table
    Given I am on the standings page
    When I inspect the standings table
    Then the table should display column headings
    And at least one row should display a club name

  Scenario: CORE-07 Change the standings season
    Given I am on the standings page
    And another season with standings data is available
    And I have recorded a club and its standings for that season from a reliable source
    When I select that season
    Then the season control should show the selected season
    And the recorded club's standings should match the source

  Scenario: CORE-08 Change the standings table view
    Given I am on the standings page
    And another table view with a confirmed layout is available
    When I select that table view
    Then the Table View control should show the selected view
    And the table should display the confirmed layout for that view

  Scenario: CORE-09 Open a club from standings
    Given I am on the standings page
    And a club name is a link
    And I record the linked club's name
    When I select the club link
    Then the destination page should display the recorded club's name

  Scenario: CORE-10 Return to standings from a club page
    Given I recorded the selected season on the standings page
    And I opened a club page from standings
    When I use the browser Back button
    Then the standings table should be displayed
    And the season control should show the recorded season
