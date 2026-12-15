# API Test Cases

These API checks are separate from the 20 manual website scenarios in the
[test strategy](../01-test-strategy/test-strategy.md#core-website-scenarios).

## API-001: Retrieve Competition Engine documentation

**Status:** Not executed

**Request**

- Method: GET
- URL: https://api-live.euroleague.net/swagger/v3/swagger.json

**Steps**

1. Open your browser's developer tools and select the Network tab.
2. Open the URL above.
3. Select the request in the Network tab.
4. Check its status code and response.

**Expected result**

- The response status is 200.
- The response is valid JSON.
- The `info.title` value is `Competition Engine`.

**Actual result:** Not recorded.

## API-002: Retrieve EuroLeague home page

**Status:** Not executed

**Request**

- Method: GET
- URL: https://www.euroleaguebasketball.net/en/euroleague/

**Steps**

1. Open your browser's developer tools and select the Network tab.
2. Open the URL above.
3. Select the document request for the URL in the Network tab.
4. Check its status code, `Content-Type` response header and response.

**Expected result**

- The response status is 200.
- The `Content-Type` response header starts with `text/html`.
- The response is an HTML document with a non-empty `<title>`.

**Actual result:** Not recorded.

**Notes**

- This URL is the EuroLeague website home page, so it returns HTML, not JSON.
- On 14 December 2026, single requests from PowerShell and curl received
  status 429 with the header `x-vercel-mitigated: challenge` (a bot
  challenge). Run this check in a browser. If the browser request also
  returns 429, record the test as Blocked; do not bypass the challenge.