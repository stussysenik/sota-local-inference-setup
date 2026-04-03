# Cost Control

## The mistake to avoid

Do not replace two premium subscriptions with a monthly GPU box before you have routing discipline.

That just swaps one leak for another.

## Practical policy

### Use local by default

Default to Gemma 4 for:

- low-risk tasks
- first-pass drafts
- repo understanding
- simple fixes

### Use hosted only on triggers

Escalate to GLM-5 or Kimi K2.5 only if:

- the diff spans many files
- the first attempt fails verification
- architecture is ambiguous
- the task needs deep reasoning

### Keep one premium frontier tier only during transition

Use it as the fallback of last resort while you gather benchmark data.
Then cut down to one lower tier or one premium lane.

## Benchmarking rule

Track performance against your actual tasks:

- bug fix success
- test pass rate
- diff quality
- time to completion
- number of retries

Cut spend only after the stack proves itself on that benchmark set.
