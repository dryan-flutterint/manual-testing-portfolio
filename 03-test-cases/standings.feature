Feature: EuroLeague standings

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-06 View the standings table
    Given I am on Standings > Regular season
    When I inspect the standings table
    Then the table should display column headings
    And at least one row should display a club name

  Scenario: CORE-07 Change the standings season
    Given I am on Standings > Regular season with Table settings open
    And another season with standings data is available
    And I have recorded a club and its standings for that season from a reliable source
    When I select that season in Season and select Apply
    Then the recorded club's standings should match the source
    When I reopen Table settings
    Then Season should show the selected season

  Scenario: CORE-08 Change the standings table view
    Given I am on Standings > Regular season with Table settings open
    And Ahead behind is available in View
    When I select Ahead behind in View and select Apply
    Then the standings table should display the After Q1 and At half-time headings
    And the table should display Ahead, Behind and Level columns

  Scenario: CORE-09 Open a club from standings
    Given I am on Standings > Regular season
    And a club name is a link
    And I record the linked club's name
    When I select the club link
    Then the destination page should display the recorded club's name

  Scenario: CORE-10 Return to standings from a club page
    Given I recorded the selected Season in Table settings on Standings > Regular season
    And I opened a club page from standings
    When I use the browser Back button
    Then the standings table should be displayed
    When I open Table settings
    Then Season should show the recorded season
