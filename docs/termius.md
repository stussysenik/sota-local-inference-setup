# Termius

## Recommended setup

Use the M1 Mac as the SSH target for Termius.

Reasons:

- this ThinkPad is not your best always-on inference box
- `sshd` is currently inactive on this ThinkPad
- the M1 should host LM Studio and LiteLLM anyway

## Best access pattern

### LAN only

- enable SSH / Remote Login on the M1
- connect from Termius to the M1's LAN IP

### Outside home

Use Tailscale or another secure private network overlay.
Do not expose LiteLLM or LM Studio directly to the public internet.

## Useful commands

### Forward LiteLLM from phone or laptop

```bash
ssh -N -L 4000:127.0.0.1:4000 user@your-m1-host
```

### Forward LM Studio directly if needed

```bash
ssh -N -L 1234:127.0.0.1:1234 user@your-m1-host
```

## Security

- keep LM Studio bound to localhost unless you have a specific LAN need
- keep LiteLLM behind SSH or Tailscale
- use strong SSH keys
- avoid open WAN ports unless you are prepared to operate a public service
