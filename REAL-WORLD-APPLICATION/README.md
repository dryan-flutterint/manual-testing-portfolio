# Real-World Application: EuroLeague Basketball

The [Testing Framework](../TESTING-FRAMEWORK/README.md) applied to the
public EuroLeague Basketball website and its game data.

This is an independent learning project. It is not affiliated with
EuroLeague Basketball and is not an official assessment of the website.

## Status on 17 December 2026

Every stage has a written artefact. **No test has a recorded result**, and
no defect has been confirmed.

## Each stage in practice

The stages are those in the
[Methodology](../TESTING-FRAMEWORK/methodology.md#the-seven-stages).

| Stage | Artefact | Status |
|---|---|---|
| 1. Strategy | [Test strategy](../01-test-strategy/test-strategy.md) | Written |
| 2. Plan | [Core website test plan](../02-test-plans/core-website-test-plan.md) | Planned |
| 3. Design: website | [Core website scenarios](../03-test-cases/) | 40 draft scenarios (CORE-01–CORE-40); expectations not yet confirmed |
| 4. Explore | [Standings charter](../05-exploratory-sessions/standings-charter.md) | Planned, 30-minute time box |
| 5. Execute | [Core tests run 01](../08-test-execution/core-tests-run-01.md) | Not started; 40 of 40 not executed |
| 6. Report | [Bug report template](../04-bug-reports/bug-report-template.md), [sample bug](../04-bug-reports/sample-mobile-display-bug.md) | Template ready; the sample is fictional |
| 7. Summarise | [Test summary](../06-test-metrics/test-summary.md) | No execution claimed |

## Theory in practice

Each principle is from the [Theory](../TESTING-FRAMEWORK/theory.md#principles).

| Principle | Where it shows in this project |
|---|---|
| A test result is an observation | The test summary claims no execution; every case reads "Not executed" |
| Every expectation needs a source | Each feature file states that expected behaviour is a draft assumption until verified against the site |
| Risk decides priority | The strategy rates "a finished game's score is displayed inconsistently" and "a page fails to load" as High |
| Scripts and exploration find different things | The standings charter complements CORE-06–CORE-10 and CORE-18; it does not replace them |
| Evidence makes a result repeatable | Run 01 has fields for date, browser, operating system, viewport and target |
| Do no harm | Read-only use only, with no disruptive traffic |

## What the real world added

A live site does not behave like a textbook example. The first obstacle below was met on 14 December 2026; the second applies
all the time. The `.com` site was accessible for reviewing public page
content on 17 December 2026; no scenario execution is claimed.

| Obstacle | What happened | Response |
|---|---|---|
| Redirect and web filter | The `.net` site began redirecting to `.com`, which the company web filter blocks | Affected scenarios recorded as Blocked; access to be requested |
| Changing data | Standings and results change after every game | Record the season, source and observation time for each comparison |

## Next steps

1. Confirm access to the website in the execution environment.
2. Confirm the draft expectations for CORE-01–CORE-40.
3. Execute run 01 and record a result for every scenario.
4. Run the exploratory session and write the debrief.
5. Update the test summary with the recorded results.
