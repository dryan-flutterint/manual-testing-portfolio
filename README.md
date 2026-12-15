# Manual Testing Portfolio

This is a project to learn github, vsc and is shared with my passion for basketball, using the Euro League as my base

## How the portfolio is organised

| Part | What it is |
|---|---|
| [Testing Framework](./TESTING-FRAMEWORK/README.md) | Theory and methodology: how I approach testing, independent of any product |
| [Real-World Application](./REAL-WORLD-APPLICATION/README.md) | The framework applied to the EuroLeague website, with the status of each stage |

The numbered folders (`01` to `09`) hold the EuroLeague artefacts that the
Real-World Application links to.

## Core website scenarios

The portfolio includes 20 draft, unexecuted manual scenarios in Gherkin:

- [Navigation](./03-test-cases/navigation.feature) (CORE-01–CORE-05)
- [Standings](./03-test-cases/standings.feature) (CORE-06–CORE-10)
- [Games and results](./03-test-cases/games-and-results.feature) (CORE-11–CORE-15)
- [Content and usability](./03-test-cases/content-and-usability.feature) (CORE-16–CORE-20)

See the [test strategy](./01-test-strategy/test-strategy.md) and
[test summary](./06-test-metrics/test-summary.md) for scope and status.
The separate [API tests](./07-api-testing/README.md) test API responses, not
website navigation or page content. For background, see the one-page
[Core Areas of API Testing](./TESTING-FRAMEWORK/core-areas-of-api-testing.md).

## Website test automation

[09-test-automation](./09-test-automation/README.md) holds TypeScript and
Playwright drafts of CORE-01, CORE-02, CORE-06 and CORE-20. They are
unverified and currently blocked, so they do not change the execution status
of the manual scenarios.
