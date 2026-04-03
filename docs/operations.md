# Operations

## Standard coding loop

1. classify the task
2. pick the cheapest likely-sufficient model
3. inspect repo
4. propose patch or apply patch
5. run checks
6. review diff
7. escalate only if needed

## Escalation rules

Move from `local-fast` to `remote-code` when:

- two attempts fail
- multi-file complexity rises
- tool output shows uncertainty

Move from `remote-code` to `remote-deep` when:

- reasoning is the actual bottleneck
- the bug crosses architecture boundaries
- review catches subtle behavioral regressions

## Verification rules

Every task should include some combination of:

- formatter
- linter
- type checker
- tests
- targeted smoke run
- human diff review

## Prompt discipline

Separate prompt roles:

- router
- implementer
- reviewer

Do not use one giant prompt for everything.
