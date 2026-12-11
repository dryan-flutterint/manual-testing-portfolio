# Test Plan: Standings

## Overview

| Item | Details |
|---|---|
| Application | EuroLeague Basketball website |
| Feature | Standings |
| Test type | Manual functional and usability testing |
| Status | Planned |
| Related strategy | [Test strategy](../01-test-strategy/test-strategy.md) |

## Related core scenarios

The planned standings coverage includes CORE-06–CORE-10 in
[standings.feature](../03-test-cases/standings.feature), navigation to and
from standings (CORE-02 and CORE-03) in
[navigation.feature](../03-test-cases/navigation.feature), and the narrow
screen check (CORE-18) in
[content-and-usability.feature](../03-test-cases/content-and-usability.feature).
These scenarios are not yet executed.

The other core scenarios cover navigation, games, content and usability
outside this standings-specific plan. Comparing standings with another
source remains planned work and is not covered by these core scenarios.

## Objective

Check that visitors can find and use the standings page on desktop and
mobile layouts.

## Scope

### In scope

- Navigating to the standings page
- Viewing the standings table and its column headings
- Checking any available season or competition selectors
- Viewing the table on desktop and mobile layouts
- Comparing a sample of displayed information with another reliable source,
  where available

### Out of scope

- Verifying every team's statistics
- Testing account, payment or ticket features
- Automated, performance and security testing
- Modifying data on the website

## Test approach

1. Locate the standings page and record its URL.
2. Observe the table, headings and any available selectors.
3. Review the draft scenarios against confirmed behaviour and available
   requirements; add cases for any remaining planned checks.
4. Execute the cases on desktop and a mobile device or browser viewport.
5. Record results, evidence and any suspected defects.
6. Summarise what was tested and what remains untested.

If a feature is not present, record the case as not applicable. If an
expected result cannot be confirmed, record that limitation rather than
assuming a failure.

## Environment

Record these details during execution:

| Item | Details |
|---|---|
| Test date and time | To be recorded |
| Desktop browser and version | To be recorded |
| Mobile device or viewport | To be recorded |
| Operating system | To be recorded |
| Standings page URL | To be recorded |

## Test data

Use publicly visible standings data. Record the competition, season, teams
and observation time used for each relevant check.

Because standings can change after games, compare information from matching
competitions and seasons, and note the time of each observation.

## Risks

| Risk | Impact | Test response |
|---|---|---|
| Standings are difficult to find | Visitors cannot easily access rankings | Check navigation to the page |
| Information is inconsistent across sources | Visitors may be misinformed | Compare a small sample and record sources and times |
| Table is difficult to use on mobile | Mobile visitors may miss information | Check layout and any scrolling on a mobile viewport |

## Entry criteria

- The standings page is accessible.
- Test cases are prepared.
- The test environment is available.

## Exit criteria

- Planned cases are executed, marked blocked, or documented as not applicable.
- Results and evidence are recorded.
- Suspected defects and untested areas are documented.
- A short test summary is prepared.

## Deliverables

- Standings test cases and execution results
- Defect reports, if issues are found
- A test summary with outstanding risks and limitations