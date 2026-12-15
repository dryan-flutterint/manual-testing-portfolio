# Testing Methodology

The steps I follow, and the rules that apply at every step. The reasons
behind them are in [Theory](./theory.md). This page is part of the
[Testing Framework](./README.md).

## At a glance

```text
1 Strategy --> 2 Plan --> 3 Design --> 5 Execute --> 6 Report --> 7 Summarise
                              |
                              +--> 4 Explore (alongside the scripted cases)

8 Automate: optional, only for checks with a confirmed expected result
```

## The eight stages

| Stage | Question | Output |
|---|---|---|
| 1. Strategy | What will I test, what will I leave out, and why? | Test strategy |
| 2. Plan | How will I test one feature? | Test plan |
| 3. Design | What exactly will I check? | Test cases |
| 4. Explore | What might the scripted cases miss? | Exploratory charter and notes |
| 5. Execute | What happened? | Execution record |
| 6. Report | What is wrong, and how is it reproduced? | Defect reports |
| 7. Summarise | What was tested, what was found, what remains? | Test summary and metrics |
| 8. Automate | Which stable checks are worth repeating? | Automated tests |

Stages 1 to 7 always apply. Stage 8 is optional and comes last: automate a
check only after its expected result has been confirmed.

### 1. Strategy

- Set what is in scope and out of scope.
- List the risks, with impact and priority.
- Choose the approach: scripted, exploratory, API, devices and layouts.
- Set entry and exit criteria.

**Done when:** scope, risks, approach and criteria are written down.

### 2. Plan

- Pick one feature and state the objective.
- Narrow the scope, risks and environment to that feature.
- Link the plan to the scenarios that cover it.

**Done when:** the plan names its objective, scope, environment and the
scenario IDs that cover it.

### 3. Design

- Write each case with a unique ID, steps and an expected result.
- Use Given / When / Then for website scenarios, starting from the
  [Gherkin test template](./gherkin-test-template.md).
- Use the [API test templates](./api-test-templates.md) for API checks.
- Mark an expected result as a draft assumption until it has a source.

**Done when:** every planned check has an ID, steps and an expected
result, or a labelled assumption.

### 4. Explore

- Write a charter: a mission, areas to explore and a time box.
- Take notes during the session.
- Debrief afterwards: what was explored, issues found, areas not
  explored, follow-up questions.

**Done when:** the time box has ended and the debrief is written.

### 5. Execute

- Record the environment before starting.
- Run the cases for the highest-priority risks first.
- Run each case and record the actual result, status and evidence.
- Confirm draft expectations before marking a pass or a fail.

**Done when:** every selected case has a status.

### 6. Report

- Reproduce the issue and check the expected behaviour first.
- Write one report per defect: title, environment, preconditions, steps,
  expected result, actual result, severity, priority and evidence.
- Link the report to the scenario ID that found it.
- When a defect is fixed, rerun the scenario that found it and record a
  new result.

**Done when:** each suspected defect is either confirmed and reported, or
noted as unconfirmed.

### 7. Summarise

- Count results by status.
- List defects, remaining risks and untested areas.
- Claim nothing that has not been recorded.

**Done when:** the counts match the execution record and the remaining
risks are listed.

### 8. Automate

- Name each automated test after its scenario ID.
- Turn Given and When steps into actions, and Then steps into checks.
- Report a blocked run as Blocked, never as a pass.

**Done when:** the automated test has run against the real system and its
result agrees with the manual result.

## Feedback loops

The stages are not a straight line. Four things send the work back:

| What happens | Go back to | Then |
|---|---|---|
| A defect is fixed | 5. Execute | Rerun the scenario that found it, and the scenarios closest to the fix |
| An exploratory session finds something | 6. Report or 3. Design | Report it as a defect, or write a scripted case for it |
| An expected result cannot be confirmed | 3. Design | Label it as an assumption; do not record a fail |
| A case is blocked | 5. Execute | Record the reason, and run the case when the block is removed |

## Where each stage starts

| Stage | Start from |
|---|---|
| 3. Design: website | [Gherkin test template](./gherkin-test-template.md) |
| 3. Design: API | [API test templates](./api-test-templates.md) |
| 4. Explore | An exploratory charter, such as the [standings charter](../05-exploratory-sessions/standings-charter.md) |
| 5. Execute | An execution record, such as [core tests run 01](../08-test-execution/core-tests-run-01.md) |
| 6. Report | The [bug report template](../04-bug-reports/bug-report-template.md) |

The [Real-World Application](../REAL-WORLD-APPLICATION/README.md) shows
every stage with its artefact and current status.

## Rules for every stage

### Traceability

Every scenario has an ID made of a prefix and a number. The plan, the
execution record, defect reports and the summary all refer to that ID.

### Result statuses

| Status | Meaning |
|---|---|
| Passed | The actual result matches the confirmed expected result |
| Failed | The actual result differs from the confirmed expected result |
| Blocked | The test cannot be completed; record the reason |
| Not applicable | The feature or test condition does not apply; record why |
| Not executed | The test has not been run |

### Environment record

Record these for every session:

- Date and time
- Browser and version
- Operating system and device
- Screen size or viewport, where relevant
- Page URL or request URL

### Changing data

When data changes over time, record what was selected, the source used for
comparison and the time of each observation.

### Entry and exit criteria

| Start testing when | Finish a session when |
|---|---|
| The pages or endpoints are accessible | Every selected case is executed, blocked or not applicable |
| The cases or charter are prepared | Results and evidence are recorded |
| The environment details are recorded | Suspected defects are documented |
| | Remaining risks and untested areas are noted |

### Safety

- Make read-only use of live public systems.
- Stop if access is denied or rate-limited; do not bypass restrictions.
- Run load, security and other disruptive tests only with permission.
- Remove personal data and credentials from evidence before sharing it.
