# Model Aliases

- `local-fast`: default local/private coding lane
- `remote-code`: default hosted implementation lane
- `remote-deep`: hardest reasoning / debugging lane
- `review`: second-pass diff review lane

Recommended defaults:

- `local-fast` -> Gemma 4 on LM Studio
- `remote-code` -> GLM-5
- `remote-deep` -> Kimi K2.5
- `review` -> GLM-5 first, then compare with Kimi K2.5 on your benchmark set
