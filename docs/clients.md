# Clients

## Principle

Make every client speak OpenAI-compatible API to one gateway.

That gives you:

- one `base_url`
- one auth scheme
- one place to change models
- one place to enforce spending and routing

## Client categories

### Terminal coding clients

Examples:

- OpenCode
- Codex-style CLI clients
- your own shell scripts

Pattern:

- set `base_url` to LiteLLM
- set the chosen model alias
- keep provider-specific keys out of the client

### Editor clients

Examples:

- VS Code style chat/completion tools
- editor plugins that support OpenAI-compatible endpoints

Pattern:

- point them at LiteLLM
- keep prompt roles outside the plugin when possible

### Mobile clients

Examples:

- Termius
- simple OpenAI-compatible mobile apps

Pattern:

- connect to the M1 through SSH or Tailscale
- forward port `4000`
- call the gateway locally on the phone session if needed

## Why this matters

Vendor-native apps feel smooth because they bundle:

- routing
- prompt defaults
- tools
- memory
- retry behavior

You need to rebuild those layers once, in your own stack, instead of paying for them repeatedly in separate products.
