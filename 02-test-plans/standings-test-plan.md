# Test Plan: Standings

## Overview

| Item | Details |
|---|---|
| Application | EuroLeague Basketball website |
| Feature | Standings |
| Test type | Manual functional and usability testing |
| Status | Planned |
| Related strategy | [Test strategy](../01-test-strategy/test-strategy.md) |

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
3. Write test cases using confirmed behaviour and available requirements.
4. Execute the cases on desktop and a mobile device or browser viewport.
5. Record results, evidence and any suspected defects.
6. Summarise what was tested and what remains untested.

If a feature is not present or an expected result cannot be confirmed, record
that limitation rather than assuming a failure.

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

- Planned cases are executed or marked blocked.
- Results and evidence are recorded.
- Suspected defects and untested areas are documented.
- A short test summary is prepared.

## Deliverables

- Standings test cases and execution results
- Defect reports, if issues are found
- A test summary with outstanding risks and limitations