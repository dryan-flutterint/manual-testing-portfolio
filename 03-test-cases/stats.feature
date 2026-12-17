Feature: EuroLeague statistics

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-21 View statistics leaders
    Given I am on Stats > Overview for EuroLeague
    When I inspect the Performance Index Rating leaders
    Then the category name should be displayed
    And at least one player name and numeric rating should be displayed

  Scenario: CORE-22 Open a full leaders list
    Given I am on Stats > Overview for EuroLeague
    And a See all PIR leaders link is available
    When I select See all PIR leaders
    Then the Stats > Players statistics table should be displayed
    And the table should include a PIR column

  Scenario: CORE-23 Open a player from the leaders list
    Given I am on Stats > Overview for EuroLeague
    And a player in the Performance Index Rating leaders is a link
    And I record that player's name
    When I select the player
    Then the player page should display the recorded name

  Scenario: CORE-24 Compare a leader's statistic
    Given I am on Stats > Overview for EuroLeague
    And the top player and rating are visible in the Performance Index Rating leaders
    And I record the player, rating, season and observation time
    When I open See all PIR leaders
    Then the recorded player's PIR in Stats > Players should match the recorded rating
