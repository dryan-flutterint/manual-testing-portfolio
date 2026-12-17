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
- Stats, teams, and players
- News, video, and basic keyboard navigation
- Public Fantasy and ELTV landing pages and their link destinations
- Desktop and mobile layouts

### Out of scope

- Payments and ticket purchases
- Account creation and changes to personal data
- Security and load testing
- Testing third-party websites
- BKT EuroCup and NextGen League
- Fantasy gameplay, subscriptions, and paid streaming

## Test approach

- Write scripted test cases for repeatable checks.
- Explore selected pages to identify unexpected behaviour.
- Check selected pages using desktop and mobile layouts.
- Record confirmed issues with reproduction steps and evidence.
- Recheck reported issues if they are subsequently fixed.

Website testing will be manual and limited to normal, read-only use of the
public website. No disruptive testing will be performed.

### Core website scenarios

The 40 draft scenarios below are written for manual execution.
Their expected behaviour and feature availability must be confirmed before
execution. When an explicitly optional feature is unavailable, record the
scenario as not applicable. Record inaccessible pages as blocked.

| Area | Scenarios | Feature file |
|---|---|---|
| Navigation | CORE-01–CORE-05 | [Navigation](../03-test-cases/navigation.feature) |
| Standings | CORE-06–CORE-10 | [Standings](../03-test-cases/standings.feature) |
| Games and results | CORE-11–CORE-15 | [Games and results](../03-test-cases/games-and-results.feature) |
| Content and usability | CORE-16–CORE-20 | [Content and usability](../03-test-cases/content-and-usability.feature) |
| Stats | CORE-21–CORE-24 | [Stats](../03-test-cases/stats.feature) |
| Teams | CORE-25–CORE-27 | [Teams](../03-test-cases/teams.feature) |
| Players | CORE-28–CORE-30 | [Players](../03-test-cases/players.feature) |
| News and video | CORE-31–CORE-34 | [News and video](../03-test-cases/news-and-video.feature) |
| Fantasy | CORE-35–CORE-37 | [Fantasy](../03-test-cases/fantasy.feature) |
| ELTV | CORE-38–CORE-40 | [ELTV](../03-test-cases/eltv.feature) |

See the [test summary](../06-test-metrics/test-summary.md) for execution
status.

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

Use publicly visible website content and sports data. Record the selected
items, season, source, and observation time when relevant.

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

- All selected cases have been executed, marked blocked, or documented as
  not applicable.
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