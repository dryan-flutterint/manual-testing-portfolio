# Website Test Automation (TypeScript + Playwright)

Automated versions of a few [core website scenarios](../03-test-cases/),
written in TypeScript and run with [Playwright](https://playwright.dev/).

## Status: unverified drafts, currently Blocked

| Scenario | Test file | Status |
|---|---|---|
| CORE-01 Open the EuroLeague homepage | [navigation.spec.ts](./tests/navigation.spec.ts) | Draft, Blocked |
| CORE-02 Navigate to standings | [navigation.spec.ts](./tests/navigation.spec.ts) | Draft, Blocked |
| CORE-06 View the standings table | [standings.spec.ts](./tests/standings.spec.ts) | Draft, Blocked |
| CORE-20 Return to the homepage using Back | [content-and-usability.spec.ts](./tests/content-and-usability.spec.ts) | Draft, Blocked |

These tests have **never run against the real website**. On 14 December 2026
`www.euroleaguebasketball.net` began redirecting every page to
`www.euroleaguebasketball.com`, and the company web filter blocks that domain.
Access has to be requested through the link on the filter's block page.

The test steps were only checked against a local stand-in page, so each one
rests on assumptions listed under [Assumptions to confirm](#assumptions-to-confirm).

## Setup

Requires [Node.js](https://nodejs.org/) (installed: v26). Then, in this folder:

```powershell
npm.cmd install
```

Use `npm.cmd` and `npx.cmd` in PowerShell on this machine. Plain `npm` is
refused because company policy only allows signed PowerShell scripts. A
Command Prompt terminal accepts plain `npm`.

No browser download is needed: the tests drive the installed Microsoft Edge.

## Commands

| Command | What it does |
|---|---|
| `npm.cmd test` | Runs every test without showing the browser |
| `npm.cmd run test:headed` | Runs every test in a visible browser window |
| `npx.cmd playwright test -g "CORE-01"` | Runs only the tests whose title contains `CORE-01` |
| `npm.cmd run report` | Opens the HTML report from the last run |
| `npm.cmd run typecheck` | Checks the TypeScript for mistakes without running anything |

## Reading the results

| Playwright result | Manual testing status | Meaning |
|---|---|---|
| `ok` / passed | Passed | Every check in the test held |
| `x` / failed | Failed | A check did not hold; investigate before raising a defect |
| `-` / skipped, with a `Blocked:` line | Blocked | The web filter stopped the test reaching the site |

A run where everything is skipped has tested nothing, even though the command
finishes without an error.

## How a scenario becomes a test

Each `test(...)` is named after its scenario. `Given`/`When` steps become
actions and `Then` steps become `expect(...)` checks:

```ts
test('CORE-01 Open the EuroLeague homepage', async ({ page }) => {
  await page.goto(HOME_PATH);                                   // When I open the homepage

  await expectVisibleUnlessBlocked(page, standingsLink(page));  // Then a Standings link is visible
  await expect(page).toHaveTitle(/euroleague/i);                // And the page shows EuroLeague branding
});
```

Shared helpers, including the Blocked check, live in
[tests/support/site.ts](./tests/support/site.ts). Settings such as the site
address and browser are in [playwright.config.ts](./playwright.config.ts).

## Assumptions to confirm

Check each of these against the real site before trusting a pass or a fail:

- The homepage shows a link named exactly `Standings` at desktop width
  (seen on the `.net` homepage before the redirect; not seen on `.com`).
- The page title contains "EuroLeague", used as the branding check.
- Standings are a real HTML table with column heading cells, and the first
  row holds the headings.
- "Displays a club name" is approximated as "the first club row contains a
  word of three or more letters". It does not check the name is a real club.
- CORE-20 checks that Back returns to the address the homepage loaded at, not
  the scenario's literal `/en/euroleague/` path, because of the redirect.
- The site showed a "verifying your browser" check once before the redirect.
  Whether it lets an automated browser through is unknown.

## Limits

The tests only read public pages. They run one at a time with no automatic
retries, to keep traffic to the live site low.
