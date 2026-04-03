# Providers

## LM Studio + Gemma 4

Best use:

- local/private default lane
- laptop + phone friendly through one M1 host
- cheap repeated use

Why it belongs in the stack:

- official docs state LM Studio serves local models through OpenAI-like endpoints
- official docs also state it can run entirely offline once models are downloaded

Recommendation:

- use Gemma 4 as the baseline local model
- keep its role constrained to work where it is cost-effective and "good enough"

## Z.AI + GLM-5

Best use:

- complex engineering
- backend architecture
- stubborn bugs
- coding-agent tasks

Why it belongs in the stack:

- Z.AI positions `GLM-5` specifically for "complex system engineering and long-range Agent tasks"
- Z.AI also ships direct integrations for OpenCode and other coding tools

Recommendation:

- make `GLM-5` the primary hosted coding lane
- use it when local verification fails or task complexity is high

## Moonshot + Kimi K2.5

Best use:

- hard reasoning
- long context work
- agentic tasks
- deep second-pass review

Why it belongs in the stack:

- Moonshot positions `kimi-k2.5` as its most intelligent model
- official docs also show direct use with programming tools and OpenAI SDK style calls

Recommendation:

- use Kimi K2.5 as the expensive but strong escalation lane
- do not route routine coding traffic here by default

## Recommended Default Mapping

- `local-fast` -> Gemma 4
- `remote-code` -> GLM-5
- `remote-deep` -> Kimi K2.5
- `review` -> GLM-5 first, compare against Kimi K2.5 on real tasks
