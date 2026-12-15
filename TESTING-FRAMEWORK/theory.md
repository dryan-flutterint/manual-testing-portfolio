# Theory

The ideas behind how I test. They apply to any product; the
[Real-World Application](../REAL-WORLD-APPLICATION/README.md) shows them
in use.

## Principles

1. **A test result is an observation.** It says what happened in one
   environment at one time. Nothing is claimed until it is recorded.
2. **Every expectation needs a source.** That source is a requirement,
   documentation or confirmed behaviour. Without one, the expectation is
   an assumption and is labelled as one.
3. **Risk decides priority.** Test first where a failure would hurt users
   most.
4. **Scripts and exploration find different things.** Scripted cases
   repeat known checks; exploratory sessions look for what the scripts
   miss.
5. **Evidence makes a result repeatable.** Record the environment, the
   data and the time.
6. **Do no harm.** Use a live system only in ways its owner permits. Stop
   when blocked; do not work around a restriction.
7. **Automation repeats checks; it does not replace judgement.** A run
   that skips every test has tested nothing.

## Test documents

| Document | Question it answers | Covers |
|---|---|---|
| Test strategy | What is tested, what is not, and why? | The whole project |
| Test plan | How will one feature be tested? | One feature |
| Test case | What exactly is checked, and what should happen? | One check |
| Exploratory charter | What will a time-boxed session explore? | One session |
| Execution record | What happened when the cases were run? | One run |
| Defect report | What is wrong, and how is it reproduced? | One defect |
| Test summary | What was tested, what was found, what remains? | The whole project |

## Types of testing

| Type | What it is | Best for |
|---|---|---|
| Scripted manual | Following written steps and expected results | Repeatable checks of known behaviour |
| Exploratory | A time-boxed session guided by a mission, not steps | Usability and unexpected behaviour |
| API | Checking requests and responses without the user interface | The data and rules behind the pages |
| Automated | Code that performs a check and reports the result | Stable checks that are run often |

API testing has its own 12 areas. See
[Core Areas of API Testing](./core-areas-of-api-testing.md).

## Test design techniques

| Technique | Idea | Example |
|---|---|---|
| Equivalence partitioning | Inputs that should behave the same form a group; test one from each group | One valid page number and one invalid one |
| Boundary value analysis | Defects cluster at the edges of a range | Page 0, page 1, the last page, the last page plus one |
| Negative testing | Invalid input should fail clearly, not silently | An ID that does not exist |
| One change at a time | Change a single input so the cause of a difference is clear | Same request, different season only |
| Given / When / Then | State the starting point, the action and the expected outcome | Given I am on the page, When I select a link, Then the destination is shown |

## Severity and priority

- **Severity** is how badly a defect affects the user or the product.
- **Priority** is how soon it should be fixed.

They are assessed separately. A spelling mistake in a main heading is low
severity but may be high priority; a crash in a rarely used screen is high
severity but may be lower priority. The
[Bug Classification Guide](./bug-classification-guide.md) defines each
level.

## Suspected and confirmed defects

A difference between expected and actual is only a **suspected** defect.
It becomes **confirmed** after it has been reproduced and the expected
behaviour has been checked against a source.
