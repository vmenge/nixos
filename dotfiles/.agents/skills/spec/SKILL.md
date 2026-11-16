---
name: spec
description: Transform user-supplied information about intended software behavior into precise rules and named test cases with systematic coverage. Activate only when the user explicitly invokes $spec.
---

# Spec

Turn the specification the user describes into behavioral rules and test cases that could later be translated into code.

## Establish the specification

- Use the information the user supplies or asks you to inspect as the source of intended behavior. Existing code is authoritative only when the user designates it as part of that specification.
- Identify scope, actors, operations, explicit inputs, implicit inputs, and observable outcomes. Implicit inputs include relevant database contents, files, configuration, time, permissions, and dependency responses.
- When supplied information conflicts, ask the user to resolve it before finalizing affected rules or expected results. Continue with independent, unambiguous behavior.
- Ask about missing details when different answers would change behavior or test expectations. Use concrete examples and the user's terminology. Do not invent defaults, validation rules, limits, or error handling.
- Distinguish confirmed rules from unresolved questions. Do not present an inference as a requirement.

## Describe the rules

- Give each rule an ID. State one independently testable requirement per rule, including its conditions and observable outcome.
- Capture relevant invariants, state changes, side effects, ordering, and failure behavior from the supplied specification.
- Make each rule traceable to the supplied information. Cite source locations when available; a single source statement may support several rules.
- Use decision tables or state transitions when they make combinations or sequences clearer.

## Derive the tests

- Give every test a descriptive name suitable for translation into code, and list the rule IDs it verifies.
- Describe concrete starting conditions under Arrange, operations under Act, and observable expected results under Assert. Include relevant implicit inputs and resulting state.
- Allow repeated Act/Assert phases when a sequence is needed to verify behavior over time. Keep unrelated scenarios separate.
- Cover normal behavior, equivalence classes, boundaries, invalid inputs, decision combinations, and state transitions where relevant to the specification.
- Include failure, retry, recovery, authorization, concurrency, and dependency scenarios when the described system makes them relevant. Ask about undefined behavior rather than prescribing it.
- Enumerate all feasible cases for small finite decision or state spaces. For larger spaces, use representative partitions, boundary cases, property-based tests, or interaction coverage, and explain the remaining limits.
- Specify a precise expected result for each assertion. When that depends on an unanswered question, mark the affected test as blocked and identify the question.
- Check both directions: every rule has tests, and every expected result follows from a confirmed rule. Identify uncovered rules and unsupported expectations.

## Present the result

Return the specification in the conversation unless the user requests another destination. Producing a specification does not authorize implementing the system or writing executable tests.

Include scope and sources, rules, relevant inputs and state, named test cases, unresolved questions, and coverage limits. Adapt the structure to the task; use tables for compact cases and expanded steps for sequences.

Aim for coverage close to exhaustive within the stated scope. Explain which combinations or transitions are fully covered and which remain sampled, blocked, or unspecified. Do not equate a long test list with proof of correctness.

## Example

### Supplied information

> Users can save a display name. Names must contain 1–50 characters, inclusive. Saving a valid name replaces the stored name. An invalid name produces a validation error and preserves the stored name. Reading the display name returns the stored value.

### Rules

Source for R1–R5: the supplied description above.

| ID | Rule |
|---|---|
| R1 | A valid display name contains 1–50 characters, inclusive. |
| R2 | Saving a valid name replaces the user's stored name. |
| R3 | Saving an invalid name produces a validation error. |
| R4 | Saving an invalid name preserves the user's stored name. |
| R5 | Reading a display name returns the user's stored name. |

### Inputs and state

- Explicit input: the proposed display name.
- Implicit input: the user's existing database record.
- Observable outcomes: validation errors, stored names, and returned names.

### Test: invalid_save_preserves_last_successfully_saved_name

Covers R2, R3, R4, and R5. Exact validation-error assertions remain blocked by Q2 below.

```text
Arrange
  A user exists with the stored display name "Alice".

Act
  Save "Bob" as the user's display name.

Assert
  The stored display name is "Bob".

Act
  Save an empty string as the user's display name.

Assert
  A validation error is reported.
  The stored display name remains "Bob".

Act
  Read the user's display name.

Assert
  The returned display name is "Bob".
```

### Additional named cases

Each row is an independent test. Names use ASCII letters so their length is unambiguous under the character-counting choices raised below.

| Test name | Rules | Arrange | Act | Assert |
|---|---|---|---|---|
| accepts_one_character_name | R1, R2 | Stored name "Alice" | Save "A" | Stored name is "A" |
| accepts_fifty_character_name | R1, R2 | Stored name "Alice" | Save "A" repeated 50 times | Stored name is exactly "A" repeated 50 times |
| rejects_fifty_one_character_name | R1, R3, R4 | Stored name "Alice" | Save "A" repeated 51 times | Validation error (exact assertion blocked by Q2); stored name remains "Alice" |

### Unresolved questions

- Q1: How should characters be counted? For example, should an emoji made from multiple Unicode code points count as one character? Tests whose results depend on that choice are blocked by Q1.
- Q2: How does the caller receive a validation error? The failure signal is required, but its precise representation needs clarification before executable assertions can be written.

### Coverage and limits

- R1–R5 have associated tests.
- Name lengths 0, 1, 50, and 51 cover the lower and upper boundaries for ASCII names.
- The sequence checks that a failed save preserves the most recently saved value and that a subsequent read returns it.
- Unicode boundary cases remain blocked by Q1. Exact error assertions remain blocked by Q2.
- Behavior for a nonexistent user, concurrent saves, and database failures is unspecified. This example makes no claims about those outcomes.
