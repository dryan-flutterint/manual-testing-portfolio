# Gherkin Test Template

A template for writing website scenarios in Gherkin (Given / When / Then).
It is part of the [Testing Framework](./README.md) and belongs to the
Design stage of the [Methodology](./methodology.md#3-design).

## How to use

1. Copy the feature file template into a new `.feature` file, one file
   per feature area. In this portfolio the files live in
   [03-test-cases](../03-test-cases/).
2. Add one scenario pattern for each check, and give it the next ID.
3. Replace every `<placeholder>` and delete the lines you do not need.
4. Keep the draft comment until every expected result has a source.

## Feature file template

```gherkin
Feature: <Product> <feature area>

  # Expected behaviour is a draft assumption until verified against the site.

  Scenario: <PREFIX-NN> <Verb> <the thing being checked>
    Given <the starting state>
    And <a precondition, if needed>
    When <one user action>
    Then <something visible> should <be displayed / match / be readable>
    And <a second visible outcome, if needed>
```

| Line | Purpose | Rule |
|---|---|---|
| `Feature` | Names the area under test | One feature area per file |
| `Scenario` | Names one check | Unique ID, then a short title that starts with a verb |
| `Given` | The starting state | Describe where you are, not how you got there |
| `When` | The action | One action per scenario |
| `Then` | The expected outcome | Something you can see and answer yes or no; use `should` |
| `And` | Continues the step above | Takes the meaning of the `Given`, `When` or `Then` before it |

## Scenario patterns

Each pattern is one scenario. Paste it under the `Feature` line, indented
as shown.

### Pattern 1: Basic check

Use when the feature is always present and the data does not matter.

```gherkin
  Scenario: <PREFIX-NN> View <the element>
    Given I am on <the page>
    When I inspect <the element>
    Then <the element> should display <what must be visible>
    And at least one <item> should display <a value>
```

**Example:** CORE-06 in [standings.feature](../03-test-cases/standings.feature).

### Pattern 2: Optional feature

Use when the feature may not exist. If the `is available` step is false,
record the scenario as Not applicable, not Failed.

```gherkin
  Scenario: <PREFIX-NN> <Verb> <the optional feature>
    Given I am on <the page>
    And <the optional control or link> is available
    When I select <the control or link>
    Then <the expected result> should be displayed
```

**Example:** CORE-04 in [navigation.feature](../03-test-cases/navigation.feature).

### Pattern 3: Record and compare

Use when the data changes over time. Record a value before the action,
then check the same value afterwards.

```gherkin
  Scenario: <PREFIX-NN> Open <an item> from <a list>
    Given I am on <the list page>
    And <an item link> is available
    And I record <the item's name or value>
    When I select <the item>
    Then <the destination page> should display the recorded <name or value>
```

**Example:** CORE-13 in
[games-and-results.feature](../03-test-cases/games-and-results.feature).

### Pattern 4: Compare with a trusted source

Use when the page must be correct, not just consistent with itself. Note
the source and the time of the observation in the execution record.

```gherkin
  Scenario: <PREFIX-NN> <Verb> <the data view>
    Given I am on <the page>
    And I have recorded <a value> for <an item> from a reliable source
    When I select <the filter or view that shows the item>
    Then <the control> should show <the selection>
    And the recorded <item>'s <value> should match the source
```

**Example:** CORE-07 in [standings.feature](../03-test-cases/standings.feature).

### Pattern 5: Layout at a set screen size

Use for mobile and narrow-screen checks. State the exact viewport.

```gherkin
  Scenario: <PREFIX-NN> View <the page> on a narrow screen
    Given I am viewing <the page> at a <width> by <height> pixel viewport
    When I inspect <the element> and scroll if needed
    Then <the first and last parts> should be readable
    And <the content> should be readable without being cut off
```

**Example:** CORE-18 in
[content-and-usability.feature](../03-test-cases/content-and-usability.feature).

### Pattern 6: Same check, several values

Use a `Scenario Outline` to repeat one check with different data. Here
the angle brackets are real Gherkin, not placeholders: each name is a
column in the `Examples` table, so keep them.

```gherkin
  Scenario Outline: SHOP-07 View the product list at different widths
    Given I am viewing the product list at a <width> by <height> pixel viewport
    When I inspect the list
    Then every product name should be readable without being cut off

    Examples:
      | width | height |
      | 375   | 812    |
      | 768   | 1024   |
      | 1440  | 900    |
```

**Example:** Not used in this portfolio yet. Record a separate result for
each row of the table.

## Weak and strong steps

| Weak | Stronger | Why |
|---|---|---|
| `Then the search should work` | `Then at least one result containing the search term should be displayed` | It can be answered yes or no |
| `Then the page should load correctly` | `Then the page heading should be "Results"` | It names what must be seen |
| `When I click the element with id "nav-3"` | `When I select Results` | It uses the user's words, not the page's code |
| `Given I open the site, accept cookies and go to results` | `Given I am on the results page` | It describes a state, not a journey |
| `Then the table should be correct` | `Then the recorded team's score should match the source` | It says what correct means |

## Checklist before a scenario is ready

- [ ] The ID is unique and follows the prefix and number pattern.
- [ ] The scenario checks one behaviour and has one `When`.
- [ ] Every `Then` can be answered yes or no by looking at the screen.
- [ ] Exact values, such as a path or a viewport size, are written out.
- [ ] Data that changes is recorded in a `Given` step.
- [ ] A feature that may not exist has an `is available` step.
- [ ] The scenario can be run on its own, in any order.
- [ ] Each expected result has a source, or the draft comment is still in
      the file.

Use a second `When` and `Then` pair only when the second action cannot be
checked without the first.

## After writing

1. Add the new ID to the execution record with the status Not executed.
2. Update the scenario count in the test plan and the test summary.
3. Use the [result statuses](./methodology.md#result-statuses) when the
   scenario is run.
