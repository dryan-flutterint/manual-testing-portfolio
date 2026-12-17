Feature: EuroLeague news and video

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: CORE-31 Filter news by competition
    Given I am on News > All news
    And the Competition filter offers EuroLeague
    And EuroLeague articles are available
    When I select EuroLeague in Competition
    Then Competition should show EuroLeague
    And at least one article should be displayed
    And each displayed article should be labelled EuroLeague

  Scenario: CORE-32 View EuroLeague video highlights
    Given I am on the Video page
    When I inspect Highlights | EuroLeague
    Then the Highlights | EuroLeague heading should be displayed
    And at least one video title should be displayed

  Scenario: CORE-33 Open a EuroLeague highlights video
    Given I am on the Video page
    And a video is available in Highlights | EuroLeague
    And I record the video's title
    When I select the video
    Then the video page should display the recorded title
    And a video player or playback control should be visible

  Scenario: CORE-34 Open the EuroLeague highlights playlist
    Given I am on the Video page
    And an All Videos link is available in Highlights | EuroLeague
    When I select that link
    Then the resulting page should identify the EuroLeague highlights playlist
    And at least one video should be displayed
