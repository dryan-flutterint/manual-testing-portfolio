# Test Strategy

## Purpose

This document describes the approach for manually testing selected areas of
the EuroLeague Basketball website as a portfolio learning project.

The project is independent and is not affiliated with EuroLeague Basketball.

## Scope

### In scope

- Website navigation
- Fixtures and results
- Standings
- Desktop and mobile layouts

### Out of scope

- Payments and ticket purchases
- Account creation and changes to personal data
- Security and load testing
- Testing third-party websites

## Test approach

- Write scripted test cases for repeatable checks.
- Explore selected pages to identify unexpected behaviour.
- Check selected pages using desktop and mobile layouts.
- Record confirmed issues with reproduction steps and evidence.
- Recheck reported issues if they are subsequently fixed.

Testing will be manual and limited to normal, read-only use of the public
website. No automated traffic or disruptive testing will be performed.

## Risks

| Risk | Impact | Priority |
|---|---|---|
| A navigation link opens the wrong page | Users may struggle to find information | Medium |
| A finished game's score is displayed inconsistently | Users may be misinformed | High |
| Standings are difficult to use on mobile | Mobile users may struggle to view rankings | Medium |
| A page fails to load | Users cannot access its information | High |

These are potential risks, not confirmed defects.

## Test environment

Record the following for each test session:

- Date and time
- Browser and version
- Operating system and device
- Screen size or viewport, where relevant
- Page URL

## Test data

Use publicly visible fixtures, results and standings. Sports data changes over
time, so record the game, season and observation time when relevant.

Expected results should be based on observed behaviour or reliable
requirements where available. If an expectation cannot be confirmed, record
it as an assumption.

## Entry criteria

Testing can begin when:

- The selected pages are accessible.
- The test cases or exploratory charter are prepared.
- The browser and device details are recorded.

## Exit criteria

The planned test session can end when:

- All selected cases have been executed or marked blocked.
- Results and supporting evidence have been recorded.
- Any suspected defects have been documented.
- Remaining risks and untested areas are noted in the summary.

## Defect reporting

Each defect report should include:

- A clear title
- Environment and date
- Preconditions and reproduction steps
- Expected and actual results
- Severity and supporting evidence

Only report an issue as confirmed after reproducing it and checking the
expected behaviour.

## Deliverables

- Test plan
- Test cases and execution results
- Defect reports, if issues are found
- Exploratory testing notes
- Test summary and metrics

## Limitations

This is a learning project using a live public website. Features and data may
change, and internal requirements are not available. The project does not
represent an official assessment or certification of the website.