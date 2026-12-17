Feature: EuroLeague TV landing page

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-38 View the EuroLeague TV landing page
    Given I am on the EuroLeague TV landing page
    When I inspect the page heading
    Then the heading should identify live and on-demand EuroLeague games
    And a Subscribe now link should be visible

  Scenario: CORE-39 Open a EuroLeague TV FAQ answer
    Given I am on the EuroLeague TV landing page
    And What devices can I watch on? is available under Frequently asked questions
    When I select What devices can I watch on?
    Then the answer to What devices can I watch on? should be visible

  Scenario: CORE-40 Inspect the EuroLeague TV subscription link
    Given I am on the EuroLeague TV landing page
    And the Subscribe now link below the main heading is available
    And its expected destination has been confirmed
    When I inspect the link destination in the browser without opening it
    Then the destination should match the confirmed destination
