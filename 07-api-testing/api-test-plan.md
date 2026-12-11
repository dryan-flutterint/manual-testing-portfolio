# API Test Plan

## Purpose

Practise documenting manual API tests for EuroLeague data.

This API plan is separate from the 20 manual website scenarios listed in the
[test strategy](../01-test-strategy/test-strategy.md#core-website-scenarios).
API checks do not establish whether website navigation or page content works.

## Candidate APIs

| API | Base URL | Proposed use |
|---|---|---|
| Live API | `https://live.euroleague.net/api/` | Live game data |
| Competition Engine | `https://api-live.euroleague.net/` | Competition and standings data |

These addresses and their access requirements have not been verified for
this project. Confirm the relevant endpoint, documentation and permission
before testing.

## Scope

- Read-only requests to permitted public endpoints
- Response status and structure
- Standings or game data, where available
- Error responses for invalid inputs, where permitted

## Approach

1. Find an officially documented endpoint and its required parameters.
2. Record the documentation source and expected response.
3. Send a small number of manual requests using an API client.
4. Record the status, response and actual result.
5. Stop if access is denied or rate-limited; do not bypass restrictions.

## Test case template

| Field | Details |
|---|---|
| ID | API-001 |
| Objective | To be defined |
| Method and endpoint | To be confirmed |
| Preconditions | To be confirmed |
| Request parameters | To be confirmed |
| Expected result | Based on verified documentation |
| Actual result | Not executed |
| Status | Not executed |
| Evidence | To be recorded |

## Limitations

This is an independent learning project. No API access or test results are
claimed until verified.