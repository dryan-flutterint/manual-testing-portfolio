# Bug Classification Guide

How to classify a defect: its type, severity, priority, reproducibility
and status. Use it with the
[bug report template](../04-bug-reports/bug-report-template.md). This page
is part of the [Testing Framework](./README.md).

## Before classifying

Classify only a **confirmed** defect: one that has been reproduced, and
whose expected behaviour has been checked against a source. Until then it
is a suspected defect. See
[Suspected and confirmed defects](./theory.md#suspected-and-confirmed-defects).

## The five questions

| Question | Field | Values |
|---|---|---|
| What kind of problem is it? | Type | Functional, Data, Visual, Usability, Accessibility, Compatibility, Performance, Security |
| How badly does it affect the user? | Severity | Critical, High, Medium, Low |
| How soon should it be fixed? | Priority | High, Medium, Low |
| How often does it happen? | Reproducibility | Always, Sometimes, Once |
| Where is it now? | Status | Suspected, Confirmed, Reported, Fixed, Closed |

## 1. Type

| Type | The problem | Example |
|---|---|---|
| Functional | A feature does the wrong thing, or nothing | A filter shows items that do not match the selection |
| Data | Information is wrong, missing or inconsistent | A score differs between the list and the details page |
| Visual | The appearance is wrong: overlapping, cut off or misaligned | A name is cut off in a table |
| Usability | It works and looks right, but is hard to understand or use | A control gives no sign of what it does |
| Accessibility | It cannot be used with a keyboard or assistive technology | The focused element has no visible focus indicator |
| Compatibility | It is correct in one browser or device and wrong in another | A menu opens in one browser but not in another |
| Performance | It is too slow or stops responding | A page takes more than ten seconds to show its content |
| Security | It exposes data, or allows something it should not | An error message shows server details |

If a defect fits two types, choose the more specific one and mention the
other in the report's notes.

Report a security defect privately to the owner of the system. Do not
publish it, and do not test further to see how far it goes.

## 2. Severity

Severity is the effect on the user. It does not change with deadlines.

| Level | Meaning | Example |
|---|---|---|
| Critical | The main purpose cannot be used and there is no workaround; or data is lost or exposed | The site does not load |
| High | A main feature fails or shows wrong information; any workaround is difficult | A results page shows an incorrect score |
| Medium | A feature partly fails or is hard to use, and a workaround exists | A name cannot be read in full on a narrow screen |
| Low | Appearance only; the feature can still be used normally | A spelling mistake, or a slightly misaligned icon |

Ask these in order and stop at the first "yes":

1. Is the user unable to complete the main task, with no workaround? **Critical**
2. Does a main feature fail, or show wrong information? **High**
3. Is the problem limited to part of a feature, or is there a workaround? **Medium**
4. Is it only about appearance? **Low**

## 3. Priority

Priority is how soon the defect should be fixed. It depends on severity,
the number of users affected, how visible the defect is, whether a
workaround exists, and timing.

| Level | Meaning |
|---|---|
| High | Fix before other work |
| Medium | Fix in the normal order of work |
| Low | Fix when time allows |

A tester proposes a priority; the owner of the product decides it.

Severity and priority are assessed separately:

| | High priority | Low priority |
|---|---|---|
| **High severity** | Wrong information on a main page | A crash in a rarely used screen |
| **Low severity** | A spelling mistake in a main heading | A slightly misaligned icon in the footer |

## 4. Reproducibility

| Value | Meaning | Record |
|---|---|---|
| Always | Happens on every attempt | The number of attempts |
| Sometimes | Happens on some attempts | How many times out of how many, and any pattern noticed |
| Once | Could not be repeated | Keep the defect as suspected |

Record this under **Additional notes** in the bug report.

## 5. Status

```text
Suspected --> Confirmed --> Reported --> Fixed --> Closed
```

| Status | Meaning | Next step |
|---|---|---|
| Suspected | Actual differs from expected, not yet reproduced or checked | Reproduce it and check the expected behaviour |
| Confirmed | Reproduced, and the expected behaviour has a source | Write the report |
| Reported | The report has been sent to the owner | Wait for a response |
| Fixed | The owner says it is fixed | Rerun the scenario that found it |
| Closed | The rerun scenario passed | None |

A defect can also end as **Not a defect** (the behaviour is intended),
**Duplicate** (already reported) or **Cannot reproduce**. If a rerun
scenario still fails, the status returns to Confirmed. See
[Feedback loops](./methodology.md#feedback-loops).

A fictional example is marked **Example only**, so that it is never read
as a real defect.

## Worked example

The portfolio's
[sample bug](../04-bug-reports/sample-mobile-display-bug.md) is fictional.
Classified with this guide:

| Field | Value | Reason |
|---|---|---|
| Type | Visual | A club name is cut off |
| Severity | Medium | Part of the table is hard to read, on a narrow screen only |
| Priority | Medium | Proposed; no deadline or wide impact is known |
| Reproducibility | Not recorded | The example was never run |
| Status | Example only | It is not a real defect |

## Limitations

These levels are the ones used in this framework. Teams define their own
scales, so check the scheme in use before classifying a defect for
someone else.
