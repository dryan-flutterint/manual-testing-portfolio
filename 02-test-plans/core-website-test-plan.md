# Test Plan: Core EuroLeague Website Testing

## Overview

| Item | Details |
|---|---|
| Application | EuroLeague Basketball website |
| Coverage | All EuroLeague menu sections, navigation, and basic usability |
| Test type | Manual functional and usability testing |
| Status | Planned; the 40 core scenarios have not been executed |
| Related strategy | [Test strategy](../01-test-strategy/test-strategy.md) |

This plan covers the current core website checks across the portfolio. It is
not limited to one feature or page. The strategy defines the overall project
scope; the scenarios and exploratory charter provide the detailed checks.

## Objective

Assess whether visitors can navigate the selected areas of the website, find
and understand key information, and use the site on desktop and narrow
screens. Record observable results, evidence, and remaining risks without
claiming unverified expectations or unexecuted checks as results.

## Coverage

The 40 draft scenarios are grouped by area:

Page and control labels were reviewed on 17 December 2026. They may change;
the expected results remain draft until confirmed for execution.

| Area | Coverage | Scenarios |
|---|---|---|
| Navigation | Open the site, navigate to key areas, follow links, and return using site or browser navigation | CORE-01–CORE-05 in [navigation.feature](../03-test-cases/navigation.feature) |
| Standings | View standings, change available views, open a club, and return to the table | CORE-06–CORE-10 in [standings.feature](../03-test-cases/standings.feature) |
| Games and results | View scheduled and completed games, open details, compare displayed data, and filter when available | CORE-11–CORE-15 in [games-and-results.feature](../03-test-cases/games-and-results.feature) |
| Content and usability | Open an article, check narrow-screen layouts, and navigate using a keyboard | CORE-16–CORE-20 in [content-and-usability.feature](../03-test-cases/content-and-usability.feature) |
| Stats | View leaders, open the full list and a player, and compare a rating | CORE-21–CORE-24 in [stats.feature](../03-test-cases/stats.feature) |
| Teams | View teams, open a team, and inspect its roster | CORE-25–CORE-27 in [teams.feature](../03-test-cases/teams.feature) |
| Players | View players, open a profile, and filter by club | CORE-28–CORE-30 in [players.feature](../03-test-cases/players.feature) |
| News and video | Filter EuroLeague news and open highlights and their playlist | CORE-31–CORE-34 in [news-and-video.feature](../03-test-cases/news-and-video.feature) |
| Fantasy | Inspect the public landing page and game link | CORE-35–CORE-37 in [fantasy.feature](../03-test-cases/fantasy.feature) |
| ELTV | Inspect the public landing page, an FAQ, and the subscription link | CORE-38–CORE-40 in [eltv.feature](../03-test-cases/eltv.feature) |

The [exploratory charter](../05-exploratory-sessions/standings-charter.md)
adds a planned, time-boxed exploration of standings usability and navigation.
It complements the scripted scenarios; it does not replace their individual
execution results.

## Scope

### In scope

- Main site navigation and links between selected pages
- Standings information and available controls
- Scheduled games, completed results, game details, and available filters
- Stats leaders, team and player pages, and available filters
- Opening and viewing EuroLeague news and video content
- Public Fantasy and ELTV landing pages and outbound link destinations
- Readability and usability at desktop and narrow viewport sizes
- Basic keyboard navigation and visible focus
- Comparing selected changing data with a reliable source, when available

### Out of scope

- Payments, ticket purchases, accounts, or changes to personal data
- Security, load, or other disruptive testing
- Testing third-party websites
- BKT EuroCup and NextGen League
- Fantasy gameplay, subscriptions, and paid streaming
- Modifying data or performing actions beyond normal, read-only public use
- Exhaustive verification of every team, game, statistic, or article

## Test approach

1. Confirm access to the target website and record the URL after any
   redirection.
2. Review the draft scenarios and confirm expected behaviour against the
   website or a reliable source before execution. Mark unavailable optional
   features not applicable with a reason; do not treat unconfirmed
   expectations as failures.
3. Record the environment and any relevant test data before running checks.
4. Execute the selected scenarios, prioritising the risks in the
   [test strategy](../01-test-strategy/test-strategy.md). Check desktop and
   narrow-screen layouts where the scenarios call for them.
5. Record the actual result, status, and evidence in
   [core tests run 01](../08-test-execution/core-tests-run-01.md).
6. Conduct the planned exploratory session, record observations, and debrief.
   Reproduce and confirm suspected defects before reporting them.
7. Update the [test summary](../06-test-metrics/test-summary.md) with results,
   findings, untested areas, and remaining risks.

The core scenarios and exploratory session are currently planned. No pass,
fail, or confirmed-defect result is claimed by this plan.

## Environment

Record these details for each execution session:

| Item | Details |
|---|---|
| Test date and time | To be recorded |
| Browser and version | To be recorded |
| Operating system and device | To be recorded |
| Screen size or viewport | To be recorded where relevant |
| Target URL | To be recorded after confirming the destination |

## Test data

Use publicly visible website content. Record the selected page, competition,
season, round, club, player, statistic, game, article, or video as relevant.
For outbound links, inspect the destination without opening or testing the
third-party site. For changing data, record
the comparison source and observation time, and ensure the compared items
refer to the same competition, season, or game.

## Risks

| Risk | Impact | Test response |
|---|---|---|
| The site or a page is inaccessible | Planned checks cannot be completed | Record affected scenarios as Blocked and request access through the approved route |
| A link opens an unexpected destination | Visitors may not find intended information | Record the source link and observed destination |
| Scores, standings, or schedules change | Comparisons may use mismatched data | Record the item, source, season or round, and observation time |
| An optional control or feature is unavailable | A scenario may not apply to the current site | Record it as Not applicable with the reason |
| Content or controls are difficult to use on narrow screens or with a keyboard | Some visitors may be unable to find or read information | Check the specified viewport and keyboard focus behaviour |

## Entry criteria

- The target website is accessible, or access limitations are recorded.
- The selected scenarios or exploratory charter are prepared.
- Expected results have a source or are explicitly identified as assumptions.
- The browser, device, and viewport details are available to record.

## Exit criteria

- Each selected scenario has a recorded status: Passed, Failed, Blocked, Not
  applicable, or Not executed.
- Actual results and supporting evidence are recorded.
- Suspected defects and their confirmation status are documented.
- The exploratory session has a written debrief, if conducted.
- Untested areas and remaining risks are recorded in the summary.

## Deliverables

- [Core website scenarios](../03-test-cases/)
- [Execution record](../08-test-execution/core-tests-run-01.md)
- Defect reports, if confirmed issues are found
- [Exploratory charter and notes](../05-exploratory-sessions/standings-charter.md)
- [Test summary](../06-test-metrics/test-summary.md)