# Testing Best Practices

Practical habits that make test work trustworthy. Each one is a thing to
do, a thing to avoid and the reason. This page is part of the
[Testing Framework](./README.md): the ideas behind these habits are in
[Theory](./theory.md), and the process is in
[Testing Methodology](./methodology.md).

## The five that matter most

1. **Write the expected result, and its source, before you test.**
2. **Record what you saw, not what you concluded.**
3. **Never mark a test as passed unless you ran it.** "Not executed" is an
   honest status.
4. **Change one thing at a time.**
5. **Stop when the system says stop.**

## Planning

| Do | Avoid | Why |
|---|---|---|
| State what is out of scope as clearly as what is in scope | Leaving the limits unstated | Readers assume anything unmentioned was tested |
| Rank the risks and test the highest first | Testing in the order the pages appear | Time runs out before the important checks |
| Write one plan for each feature | One plan that covers everything | A short plan gets read and kept up to date |
| Set exit criteria before starting | Stopping when it feels finished | The stopping point stays the same under pressure |

## Writing test cases

| Do | Avoid | Why |
|---|---|---|
| Give every case a unique ID and never reuse one | Renumbering cases later | Results and defect reports refer to the ID |
| Check one behaviour in each case | Long cases that check many things | The first failure hides everything after it |
| Write an expected result that can be seen and answered yes or no | "Works correctly" or "loads properly" | Two testers should reach the same verdict |
| Make each case runnable on its own | Cases that depend on an earlier case | One blocked case should not block the rest |
| Label an unconfirmed expectation as an assumption | Presenting a guess as a requirement | A wrong expectation produces a false defect |

For scenario wording, see the
[Gherkin Test Template](./gherkin-test-template.md).

## Executing and recording

| Do | Avoid | Why |
|---|---|---|
| Record the environment before the first test | Filling it in afterwards | Details are forgotten, and the result cannot be repeated |
| Write the actual result in words, then the status | Recording only "Pass" or "Fail" | The words show what was really observed |
| Capture evidence at the moment: screenshot, address and time | Recreating evidence later | The data may have changed |
| Use Blocked and Not applicable when they apply | Recording a blocked test as failed | A fail claims a defect that may not exist |
| Note the source and time when comparing data that changes | Comparing with a figure seen earlier | The two observations may be from different moments |

## Reporting defects

| Do | Avoid | Why |
|---|---|---|
| Reproduce the issue before reporting it | Reporting from memory | An issue that cannot be reproduced is hard to fix |
| Write one report for each defect | Several problems in one report | Each can be fixed, retested and closed separately |
| Say what is wrong and where in the title | "Table broken" | "Product name cut off in the results table at 375 pixels wide" can be understood without opening the report |
| Give the fewest steps from a known starting point | A long history of everything tried | Shorter steps are easier to follow and repeat |
| Assess severity and priority separately | Treating them as the same thing | Impact and urgency are different questions |
| Describe the behaviour | Guessing the cause or assigning blame | The report stays factual and useful |
| Remove personal data and credentials from evidence | Sharing an uncropped screenshot | Evidence is often shared more widely than intended |

## Exploratory testing

| Do | Avoid | Why |
|---|---|---|
| Start with a mission and a time box | Clicking around without a goal | The session stays focused and can be reported |
| Take notes as you go | Relying on memory at the end | Small observations are the first to be lost |
| Debrief after every session | Ending when the time runs out | Findings become defect reports or new test cases |

## API testing

| Do | Avoid | Why |
|---|---|---|
| Read the documentation and confirm permission first | Testing an endpoint because it responds | A response is not permission |
| Check the body, structure and headers as well as the status | Stopping at "200" | A 200 can carry wrong or empty data |
| Test invalid input, changing one value at a time | Only testing the valid request | Most defects are in how errors are handled |
| Keep keys and tokens out of files and commits | Pasting a key into a collection or script | A committed secret stays in the history |
| Leave load and rate-limit tests to systems you own | Forcing a limit on someone else's service | It can disrupt the service for real users |

For what to cover, see
[Core Areas of API Testing](./core-areas-of-api-testing.md).

## Automation

| Do | Avoid | Why |
|---|---|---|
| Automate a check only after its expected result is confirmed by hand | Automating a draft scenario | The code repeats the wrong expectation every run |
| Name each automated test after its scenario ID | Names that only describe the code | A result can be traced back to the scenario |
| Find elements by what the user sees, such as a link's name | Relying on the page's internal structure | The test survives a redesign |
| Treat a skipped or blocked run as not tested | Reading "no failures" as a pass | A run that tested nothing also has no failures |
| Keep traffic low on a live site: no parallel runs, no automatic retries | Running at full speed | Automated traffic can look like, or become, abuse |

## Keeping the record honest

| Do | Avoid | Why |
|---|---|---|
| Keep the summary in step with the execution record | Updating one and not the other | Conflicting numbers undermine both |
| Date every observation | "Currently" or "at the moment" | The reader needs to know how old the fact is |
| Mark an example or sample as fictional | Leaving it to look like a real result | It may be read as a real defect |
| Say what was not tested | Reporting only what was | Untested areas are where the remaining risk is |
