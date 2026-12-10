# Agent Substrate demo

Companion repo for the DevOps Toolkit video on [Agent Substrate](https://github.com/agent-substrate/substrate).

- `Dockerfile`: the agent image, [opencode](https://opencode.ai) running as a server (`opencode serve`) on port 80, so we connect to it from a laptop through `kubectl ate proxy` with `opencode --server`. Published as `ghcr.io/vfarcic/agent-substrate-demo:v0.0.2`.
- `agent-small.yaml`, `agent-large.yaml`: actor templates, one sized for writing code, one for builds. Substrate requires images pinned by digest.
- `egress-openai.yaml`: lets an agent reach OpenAI, with the API key injected by Substrate's egress gateway, so the agent never holds it. `egress-openai-alpine.yaml` adds Alpine's package mirror.
- To use another provider, change the model in the templates' `OPENCODE_CONFIG_CONTENT`, the placeholder key's variable name, and the egress policy's host and header (for Anthropic: `api.anthropic.com`, header `x-api-key`, no prefix).
- `devbox.json`: the CLI tools the demo uses.

The agent never sees the API key: the templates set `OPENAI_API_KEY` to a placeholder, and the gateway replaces the `Authorization` header with the key from a Kubernetes Secret.
