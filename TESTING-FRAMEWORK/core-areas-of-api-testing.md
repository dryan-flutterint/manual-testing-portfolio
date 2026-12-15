# Core Areas of API Testing

A one-page reference to the main areas an API test should cover. It is
part of the [Testing Framework](./README.md).

API testing checks the request and response directly, without the user
interface. A good set of tests asks more than "did I get a 200?".

## **The 12 Core Areas (Quick Summary)**

1. **Functional Testing** – Does it work?
2. **Request/Response Validation** – Is data structure correct?
3. **Error Handling & Edge Cases** – How does it fail gracefully?
4. **Data Validation & Integrity** – Is data accurate & consistent?
5. **HTTP Status Codes** – Right codes for each scenario?
6. **Parameter Validation** – Are inputs properly validated?
7. **Authentication & Authorization** – Is data secure?
8. **Performance & Load Testing** – Is it fast enough?
9. **Security Testing** – Can it be attacked?
10. **Concurrency & Consistency** – Handles simultaneous requests?
11. **Response Headers & Metadata** – Headers correct?
12. **Rate Limiting & Throttling** – Protected from abuse?

## Using the areas

- To write a test for any area, start from the matching block in the
  [API test templates](./api-test-templates.md).
- To see how far a real project covers each area, see
  [API coverage](../REAL-WORLD-APPLICATION/README.md#api-coverage-by-core-area)
  in the Real-World Application.

## Suggested order

1. **Confirm the basics.** Find the documentation, the required parameters
   and whether you are permitted to test the endpoint.
2. **Happy path (areas 1 and 5).** Send one valid request and check the
   status and data.
3. **Contract (areas 2, 4 and 11).** Check the shape of the response and
   its headers, not just one value.
4. **Negative cases (areas 3 and 6).** Change one input at a time: wrong
   type, missing, out of range, unknown ID.
5. **Non-functional checks (areas 7 to 10 and 12).** Access control,
   performance, security, concurrency and rate limits, only where they
   are in scope and permitted.

## What to record for every check

- Method, URL, parameters and headers sent
- Expected result and where that expectation came from
- Actual status, response and time of the request
- Pass, fail or blocked, with the reason

## Limitations

Stop if access is denied or rate-limited, and do not bypass restrictions.
The [Methodology](./methodology.md#safety) has the full safety rules.
