# Real-World Application: EuroLeague Basketball

The [Testing Framework](../TESTING-FRAMEWORK/README.md) applied to the
public EuroLeague Basketball website and its game data.

This is an independent learning project. It is not affiliated with
EuroLeague Basketball and is not an official assessment of the website.

## Status on 14 December 2026

Every stage has a written artefact. **No test has a recorded result**, and
no defect has been confirmed.

## Each stage in practice

The stages are those in the
[Methodology](../TESTING-FRAMEWORK/methodology.md#the-eight-stages).

| Stage | Artefact | Status |
|---|---|---|
| 1. Strategy | [Test strategy](../01-test-strategy/test-strategy.md) | Written |
| 2. Plan | [Standings test plan](../02-test-plans/standings-test-plan.md) | Planned |
| 3. Design: website | [Navigation](../03-test-cases/navigation.feature), [Standings](../03-test-cases/standings.feature), [Games and results](../03-test-cases/games-and-results.feature), [Content and usability](../03-test-cases/content-and-usability.feature) | 20 draft scenarios (CORE-01–CORE-20); expectations not yet confirmed |
| 4. Explore | [Standings charter](../05-exploratory-sessions/standings-charter.md) | Planned, 30-minute time box |
| 5. Execute | [Core tests run 01](../08-test-execution/core-tests-run-01.md) | Not started; 20 of 20 not executed |
| 6. Report | [Bug report template](../04-bug-reports/bug-report-template.md), [sample bug](../04-bug-reports/sample-mobile-display-bug.md) | Template ready; the sample is fictional |
| 7. Summarise | [Test summary](../06-test-metrics/test-summary.md) | No execution claimed |
| 8. Automate | [Website test automation](../09-test-automation/README.md) | 4 drafts (CORE-01, CORE-02, CORE-06, CORE-20); unverified and blocked |

## Theory in practice

Each principle is from the [Theory](../TESTING-FRAMEWORK/theory.md#principles).

| Principle | Where it shows in this project |
|---|---|
| A test result is an observation | The test summary claims no execution; every case reads "Not executed" |
| Every expectation needs a source | Each feature file states that expected behaviour is a draft assumption until verified against the site |
| Risk decides priority | The strategy rates "a finished game's score is displayed inconsistently" and "a page fails to load" as High |
| Scripts and exploration find different things | The standings charter complements CORE-06–CORE-10 and CORE-18; it does not replace them |
| Evidence makes a result repeatable | Run 01 has fields for date, browser, operating system, viewport and target |
| Do no harm | Read-only use only, with no automated traffic |
| Automation repeats checks | The automated drafts report a blocked run as Blocked, and do not change the manual status |

## What the real world added

A live site does not behave like a textbook example. The first
obstacle below was met on 14 December 2026; the second applies all the
time.

| Obstacle | What happened | Response |
|---|---|---|
| Redirect and web filter | The automation notes record that the `.net` site began redirecting to `.com`, which the company web filter blocks | Automated drafts marked Blocked; access to be requested |
| Changing data | Standings and results change after every game | Record the season, source and observation time for each comparison |

## Next steps

1. Regain access to the website and confirm the target address after the
   redirect.
2. Confirm the draft expectations for CORE-01–CORE-20.
3. Execute run 01 and record a result for every scenario.
4. Run the exploratory session and write the debrief.
5. Update the test summary with the recorded results.
