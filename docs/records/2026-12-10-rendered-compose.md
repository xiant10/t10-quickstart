---
title: Rendered Compose files, compared and run
audience: contributor
kind: record
status: record
summary: How compose.yml and compose.all.yml, now rendered by t10-deploy from t10.light.yaml and t10.all.yaml, differ from the hand-written files they replaced, and what was run against them.
---

# Rendered Compose files, compared and run

On 2026-12-10 `compose.yml` and `compose.all.yml` became files t10-deploy renders from `t10.light.yaml` and `t10.all.yaml` (workspace change `add-deploy-config`). The rendered files were compared with the hand-written ones through `docker compose config`, so formatting and key order don't count.

## Differences, light (`compose.yml`)

- A `databases` one-shot creates the databases, instead of Postgres's `initdb.d` mount, so a volume made before a module was added still gets its database.
- Seed retries until Postgres answers and waits on `databases`.
- auth-server and workbench have no `LIVEKIT_*`: the light stack has no calls, and auth-server takes none.
- Every long-running service has `restart: unless-stopped`, and auth-server `AUTH_TRUST_PROXY=false`, its default, explicitly.
- postgres is pinned by digest; workbench also waits on t10-collab.
- The rendered files moved to `config/t10-quickstart/`. `clients.yaml` has the mobile client too; the workbench client is named Workbench, needs a tenant, and lists only the published callback.

## Differences, all (`compose.all.yml`)

- The sandbox is off; `t10.example.yaml` shows how to turn it on, with `acknowledge: docker-socket`. With it go `T10_SANDBOX_SECRET`, `WORKSPACE_MCP_URL`, `workspace:use`, `t10-sandbox` in Ti's grant and control's `WORKSPACE_NETWORK_CEILING`.
- LiveKit is pinned (`v1.14.0` by digest), published on `127.0.0.1`, runs without `--dev` with its keys given, and its healthcheck can fail.
- agent-pi gets knowledge's URL, which its grant already named, and its grant and runtime add memory, which it reaches through the tool gateway where one runs, as on the cluster. It also gets control's tenant-configuration address, and the voice worker control's address.
- The runtimes have no `tool_audience` and there are no `exchangers` while the tool gateway is off; auth setup gets no `AI_GATEWAY_TOOLS_SECRET`.
- `t10-ops-mcp` and `agent-sre` left `clients.yaml`: they come with the t10-ops add-on's module.
- ai-gateway-agent waits on `agent-routes`, so `up --wait` passes without the console too. Knowledge, automations and ai-gateway-llm also wait on auth-server.
- agent-pi gets `extra_hosts` for a local model server, as light has. The routes import's reason reads `t10-deploy routes`.
- The rendered files moved to `config/t10-all/`.

## What was run

- `make ci`: both files current, `check.sh` on the light stack (one turn and one granted tool call straight at the harness, no identity sent to the model) and on `scripted/t10.gateway.yaml` (the same through ai-gateway-agent, with control and Ti). Both passed.
- `docker compose -f compose.all.yml up -d --wait`: every service healthy, LiveKit included. The OpenAI key in this machine's `.env` had expired (401 through the gateway), so the model calls used DashScope's OpenAI-compatible endpoint, `qwen-plus` for smart:
  - Ti answered a chat through ai-gateway-agent.
  - A document uploaded to knowledge was found by Ti's knowledge tools, under the grant the renderer built.
  - The gateway's audit counted every call for `ten_acme` (`/audit/usage`); the console's sign-in reached auth-server's sign-in page with the rendered callback, and an unknown callback was refused.
  - With `sandbox: {acknowledge: docker-socket}` added, Ti wrote and ran a file in a workspace container and reported its output.
- Not run: a live call. LiveKit and the voice worker started healthy; placing a call needs a browser.

## Found on the way

Changing a running local stack can recreate auth-server, whose dev signing key dies with the process, so services holding tokens get `401` until they restart (`docker compose restart`, or `down` and `up`). This predates the change; production keeps its signing key in the state directory.
