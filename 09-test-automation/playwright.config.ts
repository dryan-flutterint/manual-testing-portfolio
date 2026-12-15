import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './tests',

  // The target is a live public website: run one test at a time and never retry automatically.
  workers: 1,
  fullyParallel: false,
  retries: 0,

  reporter: [['list'], ['html', { open: 'never' }]],
  expect: { timeout: 15_000 },

  use: {
    baseURL: 'https://www.euroleaguebasketball.net',
    trace: 'retain-on-failure',
    screenshot: 'only-on-failure',
  },

  projects: [
    // Uses the Microsoft Edge already installed on this machine, so no browser download is needed.
    { name: 'edge', use: { ...devices['Desktop Edge'], channel: 'msedge' } },
  ],
});
