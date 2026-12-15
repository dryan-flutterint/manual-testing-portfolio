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
| 3. Design: API | [API test plan](../07-api-testing/api-test-plan.md), [API test cases](../07-api-testing/api-test-cases.md), [Postman collection](../07-api-testing/README.md) | API-001, API-002 and Valid Games 24_25 written; not executed |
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
| Do no harm | Read-only use only; the API plan says to stop if access is denied or rate-limited |
| Automation repeats checks | The automated drafts report a blocked run as Blocked, and do not change the manual status |

## API coverage by core area

The areas are the 12
[Core Areas of API Testing](../TESTING-FRAMEWORK/core-areas-of-api-testing.md).

- **Areas 1 and 5:** API-001, API-002 and Valid Games 24_25 check for
  status 200 on a valid request only.
- **Area 2:** Partly. API-001 checks for valid JSON and `info.title`;
  Valid Games 24_25 checks that `data` is a non-empty array.
- **Area 4:** Valid Games 24_25 checks that each game matches the
  requested season and round.
- **Area 11:** API-002 checks the `Content-Type` header.
- **Area 12:** Not tested. API-002 notes an observed 429 bot challenge.
- **Areas 3, 6, 7, 8, 9 and 10:** Not covered.

This shows which written checks touch an area. None of these checks has
a recorded result yet.

## What the real world added

A live site does not behave like a textbook example. The first three
obstacles below were met on 14 December 2026; the fourth applies all the
time.

| Obstacle | What happened | Response |
|---|---|---|
| Bot challenge | Requests to the home page from PowerShell and curl returned 429 with `x-vercel-mitigated: challenge` | Recorded in API-002 and stopped; not bypassed |
| Redirect and web filter | The automation notes record that the `.net` site began redirecting to `.com`, which the company web filter blocks | Automated drafts marked Blocked; access to be requested |
| No documented contract | The published Competition Engine documentation listed no endpoints and declared an API key scheme | Expected results for the games endpoint are marked as observed or to be confirmed |
| Changing data | Standings and results change after every game | Record the season, source and observation time for each comparison |

## Next steps

1. Regain access to the website and confirm the target address after the
   redirect.
2. Confirm the draft expectations for CORE-01–CORE-20.
3. Execute run 01 and record a result for every scenario.
4. Remove the two stray lines at the end of the Postman collection file so
   that it imports, then run Valid Games 24_25, API-001 and API-002.
5. Add a negative API test (areas 3 and 6) from the
   [API test templates](../TESTING-FRAMEWORK/api-test-templates.md).
6. Run the exploratory session and write the debrief.
7. Update the test summary with the recorded results.
