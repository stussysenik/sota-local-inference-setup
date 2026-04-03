# SOTA Inference Setup

Self-hosted coding-agent stack designed to get close to Claude Code / Codex workflow quality while cutting paid frontier usage hard.

This repo assumes:

- You have an Apple Silicon Mac available as the main inference host.
- You want low-friction terminal access from laptop and phone.
- You already know that prompts, MCPs, verification, and routing matter more than any single model.
- You want a hybrid stack, not a purity project.

## Table of Contents

- [Problem](#problem)
- [Target Outcome](#target-outcome)
- [Recommended Architecture](#recommended-architecture)
- [Model Strategy](#model-strategy)
- [Client Strategy](#client-strategy)
- [Repo Layout](#repo-layout)
- [Quick Start](#quick-start)
- [Termius and Phone Access](#termius-and-phone-access)
- [Cost Strategy](#cost-strategy)
- [What To Keep Paying For](#what-to-keep-paying-for)
- [Verification Loop](#verification-loop)
- [References](#references)

## Problem

If you pay for multiple premium AI subscriptions and still have friction, the issue is usually not "the wrong model".

The issue is usually:

- no local/private default path
- no central router
- no strict escalation policy
- no consistent verification loop
- no mobile-friendly remote access
- too much dependence on one vendor-specific client UX

That is exactly what this repo fixes.

## Target Outcome

This stack aims for:

- local/private coding help on your M1 with `Gemma 4`
- cheap hosted escalation to `GLM-5` and `Kimi K2.5`
- OpenAI-compatible routing through one base URL
- terminal-first workflow from laptop
- SSH/Termius access from phone
- strong prompts + verification so model choice matters less

The realistic target is not "100% Claude Code replacement".
The realistic target is "roughly 90% of the workflow value at much lower recurring cost and better control".

## Recommended Architecture

1. M1 Mac is the main inference host.
2. LM Studio runs the local model server on the M1.
3. LiteLLM runs as the gateway/router on the M1.
4. LiteLLM exposes one OpenAI-compatible endpoint.
5. Local aliases route to:
   - LM Studio for `Gemma 4`
   - Z.AI for `GLM-5`
   - Moonshot for `Kimi K2.5`
6. Laptop and phone reach the M1 through SSH or Tailscale.
7. Coding clients use the gateway, not the raw providers.

This gives you one stable surface area even when you change models.

See [architecture.md](/home/senik/Desktop/sota-inference-setup/docs/architecture.md).

## Model Strategy

Default stack:

- `local-fast`: Gemma 4 on LM Studio
- `remote-code`: GLM-5
- `remote-deep`: Kimi K2.5
- `review`: whichever of GLM-5 / Kimi K2.5 performs better on your benchmark set

Use local first for:

- repo exploration
- summarization
- draft implementation
- lightweight refactors
- writing tests

Escalate to hosted for:

- large multi-file edits
- deep debugging
- architecture decisions
- repeated failed verification loops
- hard reasoning over long context

See [providers.md](/home/senik/Desktop/sota-inference-setup/docs/providers.md).

## Client Strategy

The core rule is simple:

- clients should target the LiteLLM gateway
- the gateway should target providers

That means your clients do not need to know whether a task is using:

- LM Studio + Gemma 4
- Z.AI + GLM-5
- Moonshot + Kimi K2.5

This is how you avoid rebuilding your workflow every time you change providers.

See [clients.md](/home/senik/Desktop/sota-inference-setup/docs/clients.md).

## Repo Layout

```text
sota-inference-setup/
├── README.md
├── .env.example
├── .gitignore
├── docker-compose.yml
├── configs/
│   ├── litellm.config.yaml
│   └── model-aliases.md
├── docs/
│   ├── architecture.md
│   ├── clients.md
│   ├── providers.md
│   ├── cost-control.md
│   ├── operations.md
│   └── termius.md
├── prompts/
│   ├── router.md
│   ├── implementer.md
│   └── reviewer.md
├── scripts/
│   ├── start-litellm.sh
│   ├── test-stack.sh
│   └── ssh-tunnel-m1.sh
└── skills/
    └── README.md
```

## Quick Start

1. On the M1:
   - install LM Studio
   - load `Gemma 4`
   - enable the local server
   - keep it bound to localhost unless you explicitly need LAN access

2. On the M1:
   - install LiteLLM
   - copy `.env.example` to `.env`
   - set your `ZAI_API_KEY`, `MOONSHOT_API_KEY`, and `LITELLM_MASTER_KEY`
   - edit [litellm.config.yaml](/home/senik/Desktop/sota-inference-setup/configs/litellm.config.yaml) if your LM Studio port or model id differs

3. Start the gateway:

```bash
./scripts/start-litellm.sh
```

4. Test the stack:

```bash
./scripts/test-stack.sh
```

5. From your ThinkPad:

```bash
./scripts/ssh-tunnel-m1.sh your-user@your-m1-host
```

Then point any OpenAI-compatible client to:

```text
http://127.0.0.1:4000
```

## Termius and Phone Access

The clean mobile path is:

- enable SSH on the M1
- use Tailscale if you want remote access outside your LAN
- connect with Termius to the M1
- run the same terminal workflow there
- optionally forward the LiteLLM port if your client needs API access

This ThinkPad currently does **not** have `sshd` active, so the M1 should be treated as the always-on agent box.

See [termius.md](/home/senik/Desktop/sota-inference-setup/docs/termius.md).

## Cost Strategy

The whole point is to shrink premium usage, not cosplay infra.

Recommended policy:

- keep one strong paid frontier tier at most during transition
- use local `Gemma 4` for the majority of routine work
- use `GLM-5` and `Kimi K2.5` only when verification or task complexity justifies it
- drop duplicate premium subscriptions once your benchmark set is stable

See [cost-control.md](/home/senik/Desktop/sota-inference-setup/docs/cost-control.md).

## What To Keep Paying For

Short version:

- If this stack is new, keep one premium frontier subscription temporarily.
- If the stack proves reliable on your real tasks, drop to lower tiers or keep only one premium lane.
- Do not pay multiple top tiers just because their UX is smoother. Rebuild the UX around routing, prompts, and verification.

## Verification Loop

Every coding task should follow:

1. plan
2. inspect
3. patch
4. run checks
5. review diff
6. escalate model only if verification fails or ambiguity remains

That is where most of the quality gap gets closed.

See [operations.md](/home/senik/Desktop/sota-inference-setup/docs/operations.md) and [reviewer.md](/home/senik/Desktop/sota-inference-setup/prompts/reviewer.md).

## References

Official references used for this repo:

- LM Studio docs: https://lmstudio.ai/docs/
- LM Studio REST/OpenAI-compatible API: https://lmstudio.ai/docs/developer/rest
- LM Studio local server CLI: https://lmstudio.ai/docs/cli/serve/server-start
- Google Gemma docs: https://ai.google.dev/gemma
- Z.AI release notes for `GLM-5`: https://docs.z.ai/release-notes/new-released
- Z.AI OpenCode integration guide: https://docs.z.ai/devpack/tool/opencode
- Z.AI coding tool helper: https://docs.z.ai/devpack/extension/coding-tool-helper
- Kimi platform and pricing: https://platform.moonshot.ai/
- Kimi programming tool support: https://platform.moonshot.ai/docs/guide/agent-support.en-US
- Kimi thinking model guide: https://platform.moonshot.ai/docs/guide/use-kimi-k2-thinking-model.en-US
- LiteLLM docs: https://docs.litellm.ai/
