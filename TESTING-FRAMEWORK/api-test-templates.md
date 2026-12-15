# API Test Templates

One template for each of the 12 areas in
[Core Areas of API Testing](./core-areas-of-api-testing.md). It is part of
the [Testing Framework](./README.md).

## How to use

1. Copy the template block into the project's API test cases file. In this
   portfolio that is
   [api-test-cases.md](../07-api-testing/api-test-cases.md).
2. Give it the next ID (`API-003`, `API-004`, ...).
3. Replace every `<placeholder>` and delete rows that do not apply.
4. Confirm each expected result before marking a pass or fail.

The examples come from the
[Real-World Application](../REAL-WORLD-APPLICATION/README.md) and use the
request from its Postman collection:

`GET https://api-live.euroleague.net/v2/competitions/E/seasons/E2024/games?roundNumber=1`

On 14 December 2026 the published Competition Engine documentation listed
no endpoints and declared an API key header scheme. Expected results for
the games endpoint therefore cannot be taken from documentation. Where a
template says `<to be confirmed>`, record what you observe and do not
claim a pass until the expectation has a source.

None of these templates has been executed.

## Permission

This project makes read-only requests to public endpoints. Templates 8, 9,
10 and 12 each have two parts:

- **Passive checks** are safe for a third-party API.
- **Active checks** (load, attacks, simultaneous writes, forcing a rate
  limit) are only for an API you own or have written permission to test.
  Do not run them against EuroLeague endpoints.

---

## Template 1: Functional Testing

Does a valid request return the right data?

```markdown
## API-<NNN>: Retrieve <resource>

**Status:** Not executed

**Area:** 1. Functional Testing

**Request**

- Method: <GET>
- URL: <full URL with valid parameters>

**Steps**

1. Send the request.
2. Check the status code.
3. Check the response contains <the expected item or list>.

**Expected result**

- The response status is <200>.
- The response contains <at least one item / the requested item>.
- <One value that proves it is the right data>.

**Actual result:** Not recorded.
```

**Example:** The games request returns status 200 and a non-empty `data`
array (Valid Games 24_25).

## Template 2: Request/Response Validation

Does the response have the right structure?

```markdown
## API-<NNN>: Validate the structure of <resource>

**Status:** Not executed

**Area:** 2. Request/Response Validation

**Request**

- Method: <GET>
- URL: <full URL>

**Steps**

1. Send the request.
2. Check the response is valid <JSON>.
3. Check each field in the table against the first <3> items.

**Expected result**

| Field | Type | Required | Rule |
|---|---|---|---|
| <data> | <array> | <Yes> | <Not empty> |
| <data[].id> | <string> | <Yes> | <Not blank> |
| <data[].date> | <string> | <Yes> | <ISO 8601 date> |

- No required field is missing or null.
- Source of this structure: <documentation link / observed on date>.

**Actual result:** Not recorded.
```

**Example:** For the games request, `data` is an array and each game has
`season.code` (string) and `round` (number).

## Template 3: Error Handling & Edge Cases

Does a bad or unusual request fail clearly?

```markdown
## API-<NNN>: <Resource> with <invalid or edge condition>

**Status:** Not executed

**Area:** 3. Error Handling & Edge Cases

**Request**

- Method: <GET>
- URL: <full URL with one invalid or edge value>
- Condition tested: <unknown ID / no results / very large value / special characters>

**Steps**

1. Send the valid request first and confirm it works.
2. Change one value only, then send the request.
3. Check the status code and the response body.

**Expected result**

- The response status is <4xx, to be confirmed>, not 5xx.
- The response body explains the problem: <expected message or format>.
- The response does not include a stack trace or server details.
- A request with no matching data returns <an empty list / 404, to be confirmed>.

**Actual result:** Not recorded.
```

**Example:** Request a season code that does not exist, such as `E1900`,
keeping `roundNumber=1`.

## Template 4: Data Validation & Integrity

Is the data accurate and consistent?

```markdown
## API-<NNN>: Verify <resource> data against <trusted source>

**Status:** Not executed

**Area:** 4. Data Validation & Integrity

**Request**

- Method: <GET>
- URL: <full URL>
- Trusted source: <official page or document>, observed <date and time>

**Steps**

1. Send the request.
2. Check every item matches the request filters.
3. Pick <3> items and compare <fields> with the trusted source.
4. Check the consistency rules below.

**Expected result**

- Every item has <filter field> equal to <requested value>.
- <Field> for each selected item matches the trusted source.
- No two items share the same <ID>.
- <Rule, such as: every finished game has a score for both teams>.

**Actual result:** Not recorded.
```

**Example:** Every game returned for round 1 of `E2024` has `season.code`
`E2024` and `round` 1. Compare one finished game with its page on the
website.

## Template 5: HTTP Status Codes

Does each scenario return the right code?

```markdown
## API-<NNN>: Status codes for <resource>

**Status:** Not executed

**Area:** 5. HTTP Status Codes

**Steps**

1. Send each request in the table.
2. Record the status code returned.

**Expected result**

| Scenario | Request | Expected status | Actual status |
|---|---|---|---|
| Valid request | <URL> | 200 | Not recorded |
| Resource does not exist | <URL> | <404, to be confirmed> | Not recorded |
| Invalid parameter value | <URL> | <400, to be confirmed> | Not recorded |
| No credentials | <URL> | <401, to be confirmed> | Not recorded |
| Not permitted | <URL> | <403, to be confirmed> | Not recorded |

- No scenario returns a 5xx status.
- No error scenario returns 200 with an error message in the body.

**Actual result:** Not recorded.
```

**Example:** Start with two rows for the games request: the valid request
and an unknown season code. Rows for write methods (POST, PUT, DELETE)
belong only in tests of an API you own.

## Template 6: Parameter Validation

Is each input checked properly?

```markdown
## API-<NNN>: Validate the <parameter> parameter of <resource>

**Status:** Not executed

**Area:** 6. Parameter Validation

**Request**

- Method: <GET>
- Base URL: <URL without the parameter under test>
- Parameter rules: <type, required or optional, allowed range>, source <link>

**Steps**

1. Send one request for each row, changing only <parameter>.
2. Record the status code and response.

**Expected result**

| Value | Purpose | Expected | Actual |
|---|---|---|---|
| <1> | Valid baseline | <200 with data> | Not recorded |
| (omitted) | Missing parameter | <to be confirmed> | Not recorded |
| (empty) | Empty value | <to be confirmed> | Not recorded |
| <abc> | Wrong type | <to be confirmed> | Not recorded |
| <0> | Below minimum | <to be confirmed> | Not recorded |
| <-1> | Negative | <to be confirmed> | Not recorded |
| <999> | Above maximum | <to be confirmed> | Not recorded |

- Invalid values are rejected or return no data; none returns a 5xx status.

**Actual result:** Not recorded.
```

**Example:** Use `roundNumber` on the games request, with `1` as the
valid baseline.

## Template 7: Authentication & Authorization

Is access limited to the right callers?

```markdown
## API-<NNN>: Access control for <resource>

**Status:** Not executed

**Area:** 7. Authentication & Authorization

**Preconditions**

- Credentials issued to you for testing: <key or account, never stored here>
- How credentials are sent: <header name>

**Steps**

1. Send the request once for each row.
2. Record the status code and response.

**Expected result**

| Credentials | Expected | Actual |
|---|---|---|
| None | <401, to be confirmed> | Not recorded |
| Malformed | <401> | Not recorded |
| Expired or revoked | <401> | Not recorded |
| Valid, but not permitted for this resource | <403> | Not recorded |
| Valid and permitted | <200> | Not recorded |

- Rejected requests return no protected data.

**Actual result:** Not recorded.
```

**Example:** This project has no API key, so only the **None** row
applies. Never guess a key or use one that was not issued to you, and
never commit a key to the repository.

## Template 8: Performance & Load Testing

Is it fast enough?

```markdown
## API-<NNN>: Response time of <resource>

**Status:** Not executed

**Area:** 8. Performance & Load Testing

**Request**

- Method: <GET>
- URL: <full URL>
- Threshold: <1000> ms, source <requirement or agreed target>

**Steps (passive)**

1. Send the request <5> times, at least <10> seconds apart.
2. Record the response time of each request.

**Expected result**

- Every response time is below the threshold.

| Request | Time (ms) | Status |
|---|---|---|
| 1 | Not recorded | Not recorded |

**Load test (own API or written permission only)**

- Virtual users: <n>, ramp-up: <time>, duration: <time>
- Pass criteria: <95th percentile below X ms, error rate below Y%>

**Actual result:** Not recorded.
```

**Example:** Postman shows the response time of the games request. A test
can assert it: `pm.expect(pm.response.responseTime).to.be.below(<ms>);`

## Template 9: Security Testing

Can it be attacked, or does it leak information?

```markdown
## API-<NNN>: Security checks for <resource>

**Status:** Not executed

**Area:** 9. Security Testing

**Request**

- Method: <GET>
- URL: <full URL>

**Steps (passive)**

1. Send the normal request and read the response headers and body.
2. Send the same request using `http://` instead of `https://`.
3. Send one invalid request and read the error response.

**Expected result**

- The `http://` request is redirected to HTTPS or refused.
- The response contains no keys, tokens, internal addresses or personal data.
- The error response contains no stack trace or server version.
- Security headers are present: <Strict-Transport-Security, X-Content-Type-Options>.

**Active checks (own API or written permission only)**

- [ ] Injection attempts in parameters are rejected.
- [ ] One user cannot read another user's data by changing an ID.
- [ ] Oversized or malformed requests are rejected.

**Actual result:** Not recorded.
```

**Example:** For the games request, run the passive steps only.

## Template 10: Concurrency & Consistency

Does it give consistent answers under repeated or simultaneous requests?

```markdown
## API-<NNN>: Consistency of <resource>

**Status:** Not executed

**Area:** 10. Concurrency & Consistency

**Request**

- Method: <GET>
- URL: <full URL for data that should not change>

**Steps (passive)**

1. Send the request <3> times, a few seconds apart.
2. Compare the responses.

**Expected result**

- All responses have the same status and the same data.
- Only these fields may differ: <timestamps, request IDs>.

**Simultaneous requests (own API or written permission only)**

- Scenario: <two updates to the same record at the same time>
- Expected: <one succeeds and the other returns 409, with no lost or duplicated data>

**Actual result:** Not recorded.
```

**Example:** Round 1 of `E2024` is a finished round, so repeating the
games request should return the same games each time.

## Template 11: Response Headers & Metadata

Are the headers and metadata correct?

```markdown
## API-<NNN>: Response headers for <resource>

**Status:** Not executed

**Area:** 11. Response Headers & Metadata

**Request**

- Method: <GET>
- URL: <full URL>

**Steps**

1. Send the request.
2. Record each header in the table.

**Expected result**

| Header or metadata | Expected | Actual |
|---|---|---|
| `Content-Type` | <application/json> | Not recorded |
| `Cache-Control` | <to be confirmed> | Not recorded |
| `Content-Encoding` | <gzip or br, if requested> | Not recorded |
| `Access-Control-Allow-Origin` | <to be confirmed> | Not recorded |
| Paging metadata | <total, page and page size are present and correct> | Not recorded |

**Actual result:** Not recorded.
```

**Example:** API-002 expects the `Content-Type` of the home page to start
with `text/html`.

## Template 12: Rate Limiting & Throttling

Is the API protected from abuse, and does it say so clearly?

```markdown
## API-<NNN>: Rate limit information for <resource>

**Status:** Not executed

**Area:** 12. Rate Limiting & Throttling

**Request**

- Method: <GET>
- URL: <full URL>
- Documented limit: <n requests per period>, source <link or "none found">

**Steps (passive)**

1. Send one normal request.
2. Record any rate-limit headers in the response.
3. If any request returns 429, record it in full and stop.

**Expected result**

| Header | Expected | Actual |
|---|---|---|
| `RateLimit-Limit` or `X-RateLimit-Limit` | <to be confirmed> | Not recorded |
| `RateLimit-Remaining` or `X-RateLimit-Remaining` | <to be confirmed> | Not recorded |
| `Retry-After` (on 429 only) | <seconds or date> | Not recorded |

**Forcing the limit (own API or written permission only)**

- Send <limit + 1> requests within <period>.
- Expected: the extra request returns 429 with `Retry-After`, and requests
  succeed again after the period ends.

**Actual result:** Not recorded.
```

**Example:** API-002 records a 429 with `x-vercel-mitigated: challenge`
from PowerShell and curl. That is a bot challenge, not a request-count
limit; the right response was to record it and stop.
