import { expect, test, type Locator, type Page } from '@playwright/test';

export const HOME_PATH = '/en/euroleague/';

const WEB_FILTER_HEADING = 'Web Page Blocked';

export function standingsLink(page: Page): Locator {
  return page.getByRole('link', { name: 'Standings', exact: true }).first();
}

/**
 * Waits for `expected` to be visible. If the company web filter's block page
 * appears instead, the test is skipped and reported as Blocked: it could not
 * be executed, which is different from the website failing.
 */
export async function expectVisibleUnlessBlocked(page: Page, expected: Locator): Promise<void> {
  const blockHeading = page.getByRole('heading', { name: WEB_FILTER_HEADING, exact: true });
  await expect(expected.or(blockHeading).first()).toBeVisible();

  if (await blockHeading.isVisible()) {
    const blockPageText = await page.locator('body').innerText();
    const blockedUrl = /URL:\s*(\S+)/.exec(blockPageText)?.[1] ?? page.url();
    const category = /Category:\s*(.+)/.exec(blockPageText)?.[1]?.trim() ?? 'not stated';
    const reason = `Blocked: the company web filter blocked ${blockedUrl} (category: ${category})`;
    console.log(reason);
    test.skip(true, reason);
  }
}

/** Opens the homepage and follows the Standings link, as a visitor would. */
export async function openStandingsTable(page: Page): Promise<Locator> {
  await page.goto(HOME_PATH);
  await expectVisibleUnlessBlocked(page, standingsLink(page));
  await standingsLink(page).click();

  const table = page.getByRole('table').first();
  await expectVisibleUnlessBlocked(page, table);
  return table;
}

// Row 0 is assumed to be the column headings, so row 1 is the first club.
export function firstClubRow(table: Locator): Locator {
  return table.getByRole('row').nth(1);
}

// Stands in for "displays a club name": any word of three or more letters.
export const CLUB_NAME_PATTERN = /\p{L}{3,}/u;
