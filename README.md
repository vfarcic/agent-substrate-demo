# Agent Substrate demo

Companion repo for the DevOps Toolkit video on [Agent Substrate](https://github.com/agent-substrate/substrate).

- `Dockerfile`: the agent image, [opencode](https://opencode.ai) plus a tiny server that runs whatever command it's sent (Agent Substrate's `demos/sandbox` server, Apache-2.0, see `server/LICENSE`). Published as `ghcr.io/vfarcic/agent-substrate-demo:v0.0.1`.
- `agent-small.yaml`, `agent-large.yaml`: actor templates, one sized for writing code, one for builds. Substrate requires images pinned by digest.
- `egress-openai.yaml`: lets an agent reach OpenAI, with the API key injected by Substrate's egress gateway, so the agent never holds it.
- `devbox.json`: the CLI tools the demo uses.

The agent never sees the API key: the templates set `OPENAI_API_KEY` to a placeholder, and the gateway replaces the `Authorization` header with the key from a Kubernetes Secret.
