# Architecture

## Goal

Get most of the practical value of Claude Code / Codex while reducing dependency on premium frontier subscriptions.

## Design

### 1. Inference host: M1 Mac

The M1 should be the stable machine for:

- LM Studio
- LiteLLM
- SSH access
- always-on project tools

Why:

- stronger local inference than the ThinkPad
- better place for persistent model files
- better target for mobile access through Termius

### 2. Local model server: LM Studio

Use LM Studio because it already:

- serves local models on OpenAI-like endpoints
- supports Apple Silicon well
- can run fully offline
- supports model management without custom infra

Use it for:

- Gemma 4 local inference
- private/default prompts
- lightweight coding agent tasks

### 3. Gateway/router: LiteLLM

Use LiteLLM to create a single stable API for all clients.

Benefits:

- one base URL
- consistent OpenAI-compatible interface
- provider swapping without client rewrites
- central auth and cost control
- easy fallback policy

### 4. Hosted escalation providers

Use:

- Z.AI `GLM-5`
- Moonshot `Kimi K2.5`

These are not the default lane.
They are the escalation lane.

### 5. Clients

Use any OpenAI-compatible client:

- your own scripts
- OpenCode
- Codex-compatible tools
- editor extensions
- mobile scripts

The client should talk to LiteLLM, not directly to model vendors.

## Routing Policy

### Local first

Send these to `local-fast`:

- repo map generation
- code explanation
- simple edits
- boilerplate
- tests
- summarization

### Hosted escalation

Send these to `remote-code` or `remote-deep`:

- multi-file implementation
- bug fixing across modules
- large diffs
- repeated failed test loops
- architecture decisions
- tasks where output quality matters more than cost

## Quality System

The quality moat is:

- prompts
- MCP/tool access
- repo memory
- verification steps
- escalation rules

Not the model alone.
