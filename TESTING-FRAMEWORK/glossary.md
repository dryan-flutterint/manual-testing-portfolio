# Glossary

The terms used in the [Testing Framework](./README.md), in alphabetical
order.

| Term | Meaning | See |
|---|---|---|
| Actual result | What happened when the test was run | |
| API | Application programming interface: a way for programs to request data directly, without a web page | [Core areas](./core-areas-of-api-testing.md) |
| Assumption | An expected result that does not yet have a confirmed source | [Theory](./theory.md#principles) |
| Automated test | Code that performs a check and reports the result | [Theory](./theory.md#types-of-testing) |
| Blocked | A result status: the test cannot be completed, and the reason is recorded | [Statuses](./methodology.md#result-statuses) |
| Boundary value analysis | Testing at, and just beyond, the edges of a range | [Techniques](./theory.md#test-design-techniques) |
| Bug | Another word for a defect | |
| Charter | The mission, areas to explore and time box for one exploratory session | [Methodology](./methodology.md#4-explore) |
| Collection | A saved group of API requests and their test scripts in Postman | [Tools](./tools-setup.md#4-postman) |
| Confirmed defect | A defect that has been reproduced, and whose expected behaviour has a source | [Theory](./theory.md#suspected-and-confirmed-defects) |
| Defect | A difference between the confirmed expected result and the actual result | [Bug guide](./bug-classification-guide.md) |
| Draft | Written, but not yet confirmed or executed | |
| Endpoint | One address of an API that accepts a request | |
| Entry criteria | The conditions that must be true before testing starts | [Methodology](./methodology.md#entry-and-exit-criteria) |
| Environment | The browser, operating system, device and viewport used for a test | [Methodology](./methodology.md#environment-record) |
| Equivalence partitioning | Grouping inputs that should behave the same, and testing one from each group | [Techniques](./theory.md#test-design-techniques) |
| Evidence | A screenshot, address, time or response that supports a result | |
| Execution record | The document that records the result of each case in one run | [Theory](./theory.md#test-documents) |
| Exit criteria | The conditions that must be true before a test session can end | [Methodology](./methodology.md#entry-and-exit-criteria) |
| Expected result | What should happen, according to a source | |
| Exploratory testing | A time-boxed session guided by a mission instead of written steps | [Theory](./theory.md#types-of-testing) |
| Failed | A result status: the actual result differs from the confirmed expected result | [Statuses](./methodology.md#result-statuses) |
| Feature file | A `.feature` file that holds the Gherkin scenarios for one feature area | [Gherkin template](./gherkin-test-template.md) |
| Gherkin | A plain-language format for scenarios, built on Given, When and Then | [Gherkin template](./gherkin-test-template.md) |
| Given / When / Then | The starting state, the action and the expected outcome of a scenario | [Gherkin template](./gherkin-test-template.md) |
| Happy path | A valid request or journey in which nothing goes wrong | |
| Header | Extra information sent with a request or response, such as `Content-Type` | |
| HTTP status code | A three-digit number that says how a request ended, such as 200, 404 or 429 | [Core areas](./core-areas-of-api-testing.md) |
| JSON | A text format for structured data, used by many APIs | |
| Negative testing | Checking that invalid input fails clearly | [Techniques](./theory.md#test-design-techniques) |
| Not applicable | A result status: the feature or test condition does not apply, and the reason is recorded | [Statuses](./methodology.md#result-statuses) |
| Not executed | A result status: the test has not been run | [Statuses](./methodology.md#result-statuses) |
| Passed | A result status: the actual result matches the confirmed expected result | [Statuses](./methodology.md#result-statuses) |
| Placeholder | Text in angle brackets in a template, to be replaced with a real value | |
| Precondition | Something that must be true before the steps start | |
| Priority | How soon a defect should be fixed | [Bug guide](./bug-classification-guide.md#3-priority) |
| Rate limiting | A limit on how many requests a client may send in a period | [Core areas](./core-areas-of-api-testing.md) |
| Regression | Something that worked before and stopped working after a change | |
| Reproduce | Make an issue happen again by following the same steps | |
| Request | What a client sends to an API or website: a method, an address, headers and sometimes a body | |
| Response | What comes back from a request: a status code, headers and usually a body | |
| Retest | Running a scenario again after a defect has been fixed | [Feedback loops](./methodology.md#feedback-loops) |
| Risk | Something that could go wrong, with its impact on users | [Theory](./theory.md#principles) |
| Scenario | One check written in Gherkin, with a unique ID | [Gherkin template](./gherkin-test-template.md) |
| Scenario Outline | A Gherkin scenario that repeats one check for each row of a table | [Gherkin template](./gherkin-test-template.md#pattern-6-same-check-several-values) |
| Scope | What will be tested (in scope) and what will not (out of scope) | [Methodology](./methodology.md#1-strategy) |
| Scripted testing | Following written steps and expected results | [Theory](./theory.md#types-of-testing) |
| Severity | How badly a defect affects the user or the product | [Bug guide](./bug-classification-guide.md#2-severity) |
| Suspected defect | A difference between expected and actual that is not yet reproduced or checked | [Theory](./theory.md#suspected-and-confirmed-defects) |
| Test case | One check, with steps and an expected result | [Theory](./theory.md#test-documents) |
| Test data | The information used in a test, such as a chosen item, season or source | [Methodology](./methodology.md#changing-data) |
| Test plan | How one feature will be tested | [Theory](./theory.md#test-documents) |
| Test strategy | What is tested, what is not, and why, for the whole project | [Theory](./theory.md#test-documents) |
| Test summary | What was tested, what was found and what remains | [Theory](./theory.md#test-documents) |
| Time box | A fixed length of time set for a session before it starts | |
| Traceability | Being able to follow an ID from a scenario to its result, defect and summary | [Methodology](./methodology.md#traceability) |
| Viewport | The visible area of a page in the browser, measured in pixels | |
| Workaround | Another way for a user to finish a task despite a defect | |
