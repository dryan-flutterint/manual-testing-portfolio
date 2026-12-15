import { expect, test } from '@playwright/test';
import { CLUB_NAME_PATTERN, firstClubRow, openStandingsTable } from './support/site.ts';

// Automates scenarios from 03-test-cases/standings.feature.
// Draft: written while the site was unreachable, so not yet run against the real pages.

test('CORE-06 View the standings table', async ({ page }) => {
  const table = await openStandingsTable(page);

  await expect(table.getByRole('columnheader').first()).toBeVisible();
  await expect(firstClubRow(table)).toContainText(CLUB_NAME_PATTERN);
});
