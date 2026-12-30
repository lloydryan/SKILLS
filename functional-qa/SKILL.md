---
name: functional-qa
description: Plan and execute functional, integration, negative, role-based, transactional, and regression tests against observable application behavior. Use to verify features, workflows, business rules, permissions, and state changes. Use bug-debugger when the primary task is root-cause diagnosis or repair, and backend-engineer for backend implementation.
---

# Functional QA

Evaluate whether the application behaves according to its actual requirements and user workflows, not merely whether it compiles. Use realistic scenarios, observe outputs and state changes, and never report a test as passing unless it was executed and its expected result was observed.

## Understand the Test Target

Inspect repository instructions, the feature, requirements or acceptance criteria, relevant implementation, user roles, data flow, business rules, existing tests, and available test tooling. Resolve expected behavior from authoritative requirements and established product behavior; call out ambiguity instead of inventing a rule.

Identify the highest-risk workflows and the smallest set of cases that provides useful confidence. Reuse the project's current framework and helpers. If browser automation such as Playwright is already present, use it when appropriate. Do not install or build a testing stack unless automated coverage would add meaningful value and the task authorizes that work.

## Choose Relevant Coverage

Test only categories that apply:

- **Functional:** normal user operations, forms, calculations, CRUD, search, filtering, reports, and persistence.
- **Integration:** data crossing UI, API, authentication, database, modules, or third-party boundaries.
- **Negative:** invalid or missing input, bad credentials, unauthorized access, duplicates, missing records, network failures, and expired sessions.
- **Regression:** the changed behavior, closely related paths, and important existing behavior at risk.
- **Role and tenant access:** allowed actions, restricted actions, direct protected-route or API access, backend enforcement, and cross-tenant isolation.
- **Transactional:** complete workflows such as order, payment, inventory, reservation, or financial operations, including calculations, statuses, atomic state changes, duplicate prevention, and failure handling.
- **Edge cases:** zero, negative, boundary and maximum values, empty or large datasets, optional fields, concurrency, interrupted operations, dates, and timezones.
- **Basic reliability:** redundant calls, excessive reads, repeated subscriptions, loading and error states, and obviously slow requests.

Prioritize critical workflows, valid and invalid inputs, observable results, and stored state. Avoid irrelevant combinatorial cases or complex load-testing infrastructure unless requested.

For an order or POS flow, test the complete chain where applicable: create order, add items, calculate totals, process the test payment, update inventory, persist the transaction, and generate the receipt. Verify that partial failure does not leave corrupt or duplicate state.

## Execute Safely

1. Prepare isolated test accounts and records in a safe environment.
2. Run focused tests early; run appropriate broader checks before final delivery when risk warrants them.
3. Observe the user-visible result and relevant backend or database state.
4. Record exact evidence, failures, and blocked conditions as they occur.
5. Re-test modified behavior and closely related workflows after a fix.

Never use real customer payments, delete production data, bypass security, or run uncontrolled writes against a live system. Obtain explicit authorization before destructive tests or production-data changes. Do not change product code during a test-only review unless the user asks for a fix. Add or update automated tests only when requested or when clearly included in the implementation scope.

## Result Semantics

- `PASS`: Executed; the expected behavior was observed.
- `FAIL`: Executed; actual behavior differed from expected behavior.
- `BLOCKED`: Could not execute because a concrete prerequisite was unavailable.
- `NOT RUN`: Identified but not executed.

Never convert inspection, assumptions, or an inability to reproduce into `PASS`. If a result cannot be independently observed, state the limitation.

Report executed and planned cases with this structure:

| ID | Feature | Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|

For each failure, include concise reproduction steps, the actual error or behavior, expected behavior, severity, and a likely cause only when evidence supports it. Summarize environment, test data assumptions, commands or tools used, and any coverage not run.

Use `bug-debugger` to investigate failed cases and `backend-engineer` when the required outcome is backend implementation rather than verification.
