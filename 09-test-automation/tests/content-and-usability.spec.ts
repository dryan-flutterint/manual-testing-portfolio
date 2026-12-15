import { expect, test } from '@playwright/test';
import { HOME_PATH, expectVisibleUnlessBlocked, standingsLink } from './support/site.ts';

// Automates scenarios from 03-test-cases/content-and-usability.feature.
// Draft: written while the site was unreachable, so not yet run against the real pages.

test('CORE-20 Return to the homepage using Back', async ({ page }) => {
  await page.goto(HOME_PATH);
  await expectVisibleUnlessBlocked(page, standingsLink(page));
  const homepageUrl = page.url();
  await standingsLink(page).click();
  await expectVisibleUnlessBlocked(page, page.getByRole('table').first());

  await page.goBack();

  // The scenario expects the path "/en/euroleague/", but the site now redirects the
  // homepage elsewhere, so this checks Back returns to wherever the homepage loaded.
  await expect(page).toHaveURL(homepageUrl);
  await expect(standingsLink(page)).toBeVisible();
});
