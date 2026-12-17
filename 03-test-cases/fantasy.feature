Feature: EuroLeague Fantasy landing page

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-35 View the Fantasy landing page
    Given I am on the EuroLeague Fantasy landing page
    When I inspect the page heading
    Then the heading should identify EuroLeague Fantasy
    And a Create your team link should be visible

  Scenario: CORE-36 View Fantasy information
    Given I am on the EuroLeague Fantasy landing page
    When I inspect the Be the manager section
    Then Build your team and Challenge your friends should be displayed
    And each should have descriptive text

  Scenario: CORE-37 Inspect the Fantasy game link
    Given I am on the EuroLeague Fantasy landing page
    And the Create your team link is available
    And its expected destination has been confirmed
    When I inspect the link destination in the browser without opening it
    Then the destination should match the confirmed destination
