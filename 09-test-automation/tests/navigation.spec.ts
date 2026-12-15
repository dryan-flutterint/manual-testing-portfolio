import { expect, test } from '@playwright/test';
import {
  CLUB_NAME_PATTERN,
  HOME_PATH,
  expectVisibleUnlessBlocked,
  firstClubRow,
  standingsLink,
} from './support/site.ts';

// Automates scenarios from 03-test-cases/navigation.feature.
// Draft: written while the site was unreachable, so not yet run against the real pages.

test('CORE-01 Open the EuroLeague homepage', async ({ page }) => {
  await page.goto(HOME_PATH);

  await expectVisibleUnlessBlocked(page, standingsLink(page));
  await expect(page).toHaveTitle(/euroleague/i);
});

test('CORE-02 Navigate to standings', async ({ page }) => {
  await page.goto(HOME_PATH);
  await expectVisibleUnlessBlocked(page, standingsLink(page));

  await standingsLink(page).click();

  const table = page.getByRole('table').first();
  await expectVisibleUnlessBlocked(page, table);
  await expect(firstClubRow(table)).toContainText(CLUB_NAME_PATTERN);
});
