# t10 Quickstart

t10 is a platform for running AI agents for a team. Each person signs in to a **tenant**, chats with an agent in a browser, and the agent does real work for them, such as creating tasks, searching knowledge and answering by voice, with exactly the permissions of the person who asked.

This repository is the fastest way to see it:

- **[Try the hosted demo](#try-the-hosted-demo)**: nothing to install. Sign in and use it.
- **[Run it yourself](#run-it-yourself)**: the same platform on your machine with Docker Compose, in about five minutes.

| | Hosted demo | Light stack (`compose.yml`) | Full stack (`compose.all.yml`) |
| --- | --- | --- | --- |
| Install | Nothing | Docker | Docker |
| Model key needed | No | Yes | Yes |
| What you get | The whole platform, shared with other visitors | Workbench, sign-in, tasks and one agent | Every component: the platform console, `ai-gateway`, `agent-ti`, knowledge, automations and live calls |
| Platform console | No | No | Yes |

## What you can do with it

**On either stack:**

- **Let the agent work, and stay in charge.** Ask for a task and the agent creates it at once, listed under **Done for you** with **Undo** for 24 hours. Edits, comments, status changes and sends wait under **For you to confirm** until you say yes. If you'd rather not be asked, turn on **Let your assistant act without asking** in **Settings**.
- **Show it a picture.** Attach, paste or drop up to four images in a message and ask about them. The model has to be one that reads images.
- **Give work a route.** A **work group** can have a workflow: stages, who holds each one, and ways that branch, drawn as a flow with the open tasks on it.

**On the [full stack](#run-everything):**

- **Add agents to the team.** An **agent teammate** has its own place in the organization. People send it work as tasks, and it answers on the task. If its run stops, fails or ends without acting, the task says so, and you can resume it.
- **Answer from your own documents.** Upload them under **Knowledge** and ask the **Ti Assistant**. Word search needs no embedding model or vector database.
- **Talk to it.** Send a voice message and watch the words appear as you speak, or start a live call.
- **See and control model use.** Every model call is audited in the platform console, and a tenant can use its own model keys.

**Make it yours:** [t10-template](https://github.com/xiant10/t10-template) starts a project that adds your own business app, such as a CRM, on these images, with tools your agents can use under the same permissions.

**Paid add-on: operations and an SRE agent.** For platform administrators: health checks, playbooks and an SRE agent in the console that investigates problems such as a failed conversation or stalled agent work. Its tools only read, and coding agents such as Claude Code can use them over MCP. It isn't part of this repository: write to [hi@tacten.ai](mailto:hi@tacten.ai).

---

## Try the hosted demo

A hosted demo of the whole platform is up at <https://t10-workbench.platform.tacten.ai>. Sign in with any account below to chat with the agents, work on tasks, search knowledge, send a voice message, or start a live call.

| Sign-in name | Password | Role in tenant Acme | Stands for |
| :--- | :--- | :--- | :--- |
| `alice@platform.tacten.ai` | `f01097f5c486` | Tenant admin | manages members, roles and agent settings |
| `bob@platform.tacten.ai` | `35f33837c6a6` | Member | sales |
| `carol@platform.tacten.ai` | `93d81d624e30` | Member | support |
| `dave@platform.tacten.ai` | `9e5266e3927e` | Member | finance |
| `erin@platform.tacten.ai` | `799c934a1f7a` | Member | engineering |
| `frank@platform.tacten.ai` | `f292f01853d6` | Member | facilities |

- **Shared and public.** Everyone who reads this can use these accounts at once, and they all see the same tenant, **Acme**. Don't enter anything you want to keep private. Please don't change a password.
- **Not always on.** The demo runs on one machine and is up only while that machine is. It may be reset, and its passwords may change.
- **Language.** If the pages open in Chinese, press **English** on the account page. Every app follows it.
- **Voice.** Voice messages and live calls need a microphone, and your browser will ask for access.
- **Admin access isn't included.** The platform administrator and the console are not part of the shared demo. To see them, [run the full stack](#run-everything).

### What you'll see

**As a tenant admin** (`alice`): the workbench's Administration page, where an admin invites people, sets their roles and manages the tenant's agents, policies and knowledge.

![The workbench's Administration page for a tenant admin, on its People tab: the members of the tenant, with their roles](docs/images/tenant-admin.png)

**As a work group lead**: a work group's workflow. Each stage names who holds it and what they hand on, a stage can branch, and a stage can send work back. Every open task sits on the stage it's at.

![A work group's Workflow and charter tab: Triage branches to Approve for refunds over $500 or straight to Refund, Approve can send changes back to Triage, and each stage shows its holder, what it hands on and its open tasks](docs/images/work-group-workflow.png)

A task on that workflow shows the stage it's at and who holds it, what the last stage handed on, and buttons to pass it on or send it back.

![A task at the Approve stage: the flow with Approve marked, Bob's pass from Triage with the order and amount he handed on, and the buttons Pass to Refund and Send back to Triage](docs/images/task-workflow.png)

**As a platform administrator**: the platform console, where every tenant, user, agent pool and model call is managed. This is its Fleet page: the agent pools, how many replicas are ready, and the routing revision that is live. It comes with the [full stack](#run-everything).

![The t10 platform console, on its Fleet page: agent pools, ready replicas and the live routing revision](docs/images/platform-console.png)

**Want to talk it through, or see a guided demo?** Write to [hi@tacten.ai](mailto:hi@tacten.ai).

---

## Run it yourself

### What you need

- Docker with Compose 2.24.4 or later
- Ports `28081`, `28082`, `28083` and `29800` free
- An API key for an OpenAI-compatible model that supports tool calling. [Choose a model](#choose-a-model) lists providers.

### Start it

```sh
git clone https://github.com/xiant10/t10-quickstart.git
cd t10-quickstart
cp .env.example .env
```

Set your model provider credentials in `.env`, then start the stack:

```sh
docker compose up -d --wait
```

Docker Compose loads `compose.yml`, which pulls pre-built multi-architecture images from GitHub Container Registry (`ghcr.io`) and seeds the default admin account. Each image is pinned by the commit it was built from, and each [release tag](https://github.com/xiant10/t10-quickstart/tags) marks a set that was checked together.

The one-shot `seed` service exits after creating the sample tenant and administrator, which is expected.

### Sign in

Open <http://127.0.0.1:28083> (use `127.0.0.1`, not `localhost`) and sign in as the default administrator:

| Field | Value | Notes |
| :--- | :--- | :--- |
| **Workbench** | <http://127.0.0.1:28083> | Use `127.0.0.1`, not `localhost` |
| **Auth server** | <http://127.0.0.1:28081> | Identity and token minting |
| **Username** | `felix@acme.example` | The bootstrap administrator |
| **Password** | `change-me-enterprise-admin` | Set by `AUTHCTL_PASSWORD` |
| **Tenant** | `ten_acme` | Display name: `Acme` |
| **Roles** | Platform admin and tenant admin | Unrestricted access to all features |

This is a local stack with development secrets. Don't expose it to a network you don't trust.

### Things to try

Start a new conversation and send these one at a time:

1. `Create a task for me titled "Renew the Acme contract" with high priority.` The task is made at once. **Home** lists it under **Done for you**, where you can undo it.
2. `Which tasks do I have? Add a comment "checked" to the first one, then tell me what you did.` The comment is only a draft. Open **Home** and press **Confirm** under **For you to confirm**.
3. Paste a screenshot into the message box and ask what's in it.

Then check that it really happened, without trusting the agent's reply:

```sh
docker compose exec postgres psql -U t10 -d collab \
  -c "select kind, actor_grant_id, at from collab.events order by at"
```

Each row is a write. `actor_grant_id` shows the grant the agent ran under, and is empty for what you did yourself, such as confirming the comment.

Restart the harness, then reopen the conversation. It's still there.

```sh
docker compose restart agent-pi
```

### Stop

```sh
docker compose stop        # Keeps containers and data
docker compose down -v     # Deletes everything
```

### Run everything

To run the whole platform, with `ai-gateway`, `agent-ti`, the console, knowledge, memory, automations and live calls, use `compose.all.yml`:

```sh
docker compose -f compose.all.yml up -d --wait
```

> **Using `compose.all.yml`?** Add `-f compose.all.yml` to every `docker compose` command in this README. The ports it publishes are listed at the top of that file, and the platform console is at <http://127.0.0.1:28020>. Model calls go through `ai-gateway`, which keeps an audit of them in Postgres for the console's **Model calls** page. `FAST_MODEL_NAME` and `SMART_MODEL_NAME` in `.env` name your provider's models. Voice messages and live calls need speech keys as well: see [Voice](#voice-full-stack).

Then, signed in as the administrator:

1. **Add an agent teammate.** In **Administration** → **Agents**, open **Ti Assistant**, press **New agent teammate**, then send it a task.
2. **Ask your documents.** Upload one under **Knowledge**, start a conversation with **Ti Assistant** and ask about it.
3. **Look behind the reply.** Open **Model calls** in the console at <http://127.0.0.1:28020>.

The full stack runs every module but workspaces (`sandbox`), which you add by choice: see below.

### Choose what runs

Both Compose files are written by [t10-deploy](https://github.com/xiant10/t10-deploy) from `t10.light.yaml` and `t10.all.yaml`. To run your own choice of modules, let `./t10` write a `t10.yaml` for you, then check it, write it and start it. `./t10` downloads t10-deploy once (the version in `.t10-deploy-version`, checked against its checksums) into `~/.t10/bin/`, so you need nothing but Docker: no Go, no build.

```sh
./t10 init                     # asks a few questions, writes a commented t10.yaml
                               # (or: cp t10.example.yaml t10.yaml, and turn modules on or off)
./t10 doctor                   # Docker, ports, keys, disk: what to fix first
./t10 plan                     # what would run and why; starts nothing
./t10 up                       # writes .t10/compose.yml and starts it
./t10 status                   # what is running; ./t10 logs agent-ti; ./t10 down
./t10 upgrade                  # what moving to a newer release would change
```

A module that needs another turns it on, and `plan` says why: `ti` brings `gateway`. Keys stay in `.env`, written `${NAME}` in the config. `./t10 down`, `status` and `logs` manage the stack, and `docker compose -f .t10/compose.yml ...` works as on any Compose file. [t10-deploy's `docs/commands.md`](https://github.com/xiant10/t10-deploy/blob/main/docs/commands.md) lists every command; `T10_DEPLOY_IMAGE` runs a t10-deploy image instead of the binary.

| Module | What it adds |
| --- | --- |
| `core` | Always on: workbench, sign-in, tasks and the Pi Assistant |
| `gateway` | `ai-gateway`: voice messages, model aliases, provider fallback, quotas and model-call audit |
| `control` | `t10-agent-control`: per-tenant agent settings and model keys, agent teammates, routes that change without a deploy |
| `ti` | `agent-ti`: the Ti Assistant and agent teammates |
| `knowledge` | `t10-knowledge`: document upload and search |
| `memory` | `t10-memory`: what each person's, team's and the company's assistants remember |
| `automations` | `t10-automations`: work that runs on a schedule or an event, and what wakes agent teammates |
| `voice` | LiveKit and a voice worker: live calls. The **Call** button doesn't work without it |
| `console` | `t10-console`: the platform console |
| `sandbox` | `t10-sandbox`: a workspace for each conversation with Ti, where it writes files and runs code in a sandbox container. It drives your machine's Docker through its socket, which is root on that machine, so it needs `acknowledge: docker-socket`; run it only on your own machine. Internet access from workspaces is off unless `network: allowlist` or `public`. Sandboxes aren't Compose's own containers, so `down` leaves running ones: `docker rm -f $(docker ps -q --filter label=t10.sandbox/managed=true)` |
| `tools` | `ai-gateway-tools`: tenant connectors, tool policy and the tool audit |
| `external-agents` | Coding agents outside t10 as teammates that take tasks |

Every setting is in t10-deploy's [docs/modules.md](https://github.com/xiant10/t10-deploy/blob/main/docs/modules.md).

---

## How it works

```mermaid
flowchart LR
  you["You, in a browser"] --> workbench
  workbench -->|"/agent"| pi["agent-pi<br/>Agent loop and conversations"]
  workbench -->|sign-in| auth["auth-server<br/>Identity and grants"]
  pi -->|short token from a grant| auth
  pi -->|chat completions| model["Your model provider"]
  pi -->|"MCP tools, as you"| collab["t10-collab<br/>Tasks"]
```

| Service | Role | Address |
| --- | --- | --- |
| `workbench` | Web client | <http://127.0.0.1:28083> |
| `auth-server` | Users, tenants, tokens and agent grants | <http://127.0.0.1:28081> |
| `agent-pi` | The agent loop, and the conversations | <http://127.0.0.1:29800> |
| `t10-collab` | The agent's tools, an MCP server for tasks | <http://127.0.0.1:28082> |
| Postgres | Storage for `auth-server`, `workbench` and `t10-collab` | Not published |

`agent-pi` keeps conversations in SQLite on its own volume.

When the model calls a tool, `agent-pi` mints a short-lived token from a grant tied to your conversation. `t10-collab` refuses anything else, including your own sign-in token, so the agent can do no more than you can.

---

## Configure it

### Choose a model

Any endpoint that serves OpenAI-style `/chat/completions`, with streaming and tool calls, should work. `FAST_MODEL_ID` serves voice, which the light stack doesn't run, and `SMART_MODEL_ID` serves chat, so they can be the same model.

| Provider | `LLM_BASE_URL` | Tested |
| --- | --- | --- |
| Alibaba Cloud DashScope | `https://dashscope.aliyuncs.com/compatible-mode/v1` | Yes, with `qwen-flash` |
| OpenRouter | `https://openrouter.ai/api/v1` | Yes, on the full stack with `openai/gpt-4o-mini`, tool calls included |
| OpenAI | `https://api.openai.com/v1` | Yes, on both stacks with the defaults, `gpt-4o-mini` and `gpt-4o`, tool calls included |
| A local server such as Ollama | `http://host.docker.internal:11434/v1` | No. Set `LLM_API_KEY` to any value |

OpenRouter names models with a vendor prefix, so set both names with it:

```sh
LLM_BASE_URL=https://openrouter.ai/api/v1
LLM_API_KEY=sk-or-v1-...
FAST_MODEL_NAME=openai/gpt-4o-mini      # compose.all.yml
SMART_MODEL_NAME=openai/gpt-4o-mini
FAST_MODEL_ID=openai/gpt-4o-mini        # compose.yml
SMART_MODEL_ID=openai/gpt-4o-mini
```

OpenRouter holds back credit for the longest reply a request could get, so a low balance answers `402` ("maximum cost exceeds your available credits") for a dearer model even when a cheap one still works.

Multi-step requests depend on the model. A weak model may skip a step or stop to ask first: `gpt-4o-mini` often asks to confirm before it creates a task.

To have Claude answer chat on the full stack, through Anthropic or a service that speaks its Messages API, set these in `.env`. `LLM_BASE_URL` and `LLM_API_KEY` still serve the fast model.

```sh
SMART_PROVIDER=vendor-anthropic
SMART_MODEL_NAME=claude-sonnet-5-5
VENDOR_ANTHROPIC_BASE_URL=https://api.anthropic.com/v1
VENDOR_ANTHROPIC_API_KEY=sk-ant-...
```

There's no spending limit in this stack, so set one at your provider.

### Voice (full stack)

`compose.all.yml` has two kinds of voice, which take speech from different places:

| | Voice message (the microphone in the composer) | Live call (the **Call** button) |
| --- | --- | --- |
| Path | `workbench` → `ai-gateway-agent` → `ai-gateway-llm` → DashScope | `workbench` → LiveKit → the voice worker, `t10-livekit-agent` |
| Speech to text | DashScope realtime, with words shown as they're heard | `STT_PROVIDER`: `openai` (the default) or `qwen` |
| Text to speech | None: the reply is text | `TTS_PROVIDER`: `openai` (the default) or `qwen` |
| Key | `DASHSCOPE_API_KEY` | `OPENAI_SPEECH_API_KEY`, or `LLM_API_KEY` without it, for `openai`. `DASHSCOPE_API_KEY` for `qwen` |

Voice messages need `DASHSCOPE_API_KEY` whichever model provider you use. Live calls can use any of these, set in `.env`:

| Live-call speech | `.env` | Tested |
| --- | --- | --- |
| OpenAI | Nothing when `LLM_API_KEY` is an OpenAI key. Otherwise `OPENAI_SPEECH_API_KEY=sk-...` | Yes, with live captions, using the defaults `gpt-4o-mini-transcribe` and `gpt-4o-mini-tts` |
| DashScope | `STT_PROVIDER=qwen`, `TTS_PROVIDER=qwen`, `QWEN_TTS_VOICE=Cherry` | Yes, with live captions |
| OpenRouter | See below | Yes. No live captions, so the text shows once you stop speaking |

With OpenAI, a reply started 1.5 to 2 seconds after the caller stopped speaking: under a second each to hear, for the model and for the first audio. For live captions the worker sends speech in pieces of 1.5 to 4 seconds, so a word that spans two pieces can be misheard: "Renew the Acme contract" once became "Renew the ACT-ME contract".

```sh
# Live calls through OpenRouter: Whisper hears, Kokoro speaks
STT_PROVIDER=openai
TTS_PROVIDER=openai
OPENAI_SPEECH_BASE_URL=https://openrouter.ai/api/v1
OPENAI_STT_MODEL=openai/whisper-1
OPENAI_TTS_MODEL=hexgrad/kokoro-82m
QWEN_TTS_VOICE=af_alloy    # a Kokoro voice; OpenAI's alloy isn't one
TTS_TIMEOUT_MS=20000       # a sentence sometimes takes 8 seconds, past the default
```

With OpenRouter, a reply started about 4 seconds after the caller stopped speaking: about 2 seconds to hear, 1 for the model and 1 for the first audio. OpenRouter's speech API is batch only, so the worker can't show text while you're still speaking, but it hears each utterance whole.

A key set in the wrong place doesn't fail at start: the call connects, then the worker logs `401` for every utterance. Check with `docker compose -f compose.all.yml logs t10-livekit-agent`.

### Language

To give everyone one language, set `T10_LANGUAGES=zh-Hans` in `.env` (comma-separate several, the default first). Unset, people choose English or Simplified Chinese on their account page, and every app follows it.

---

### Partner sign-in

Another app that already signs people in, such as your own portal, can hand them to t10 without a second password. Set `T10_PARTNERS=on` in `.env` to turn it on; a tenant admin then registers the partner. To try it with no partner of your own, also set `T10_FAKE_OIDC=on`: it serves a fake OIDC provider at `http://localhost:28081/dev/fake-oidc` that signs in whoever `login_hint` names. Registering a partner needs the admin's own second factor from the last 15 minutes, so enroll one on the account page first. auth-server's `docs/guides/partner-setup.md` has the steps, and `docs/guides/partner-api.md` is for the partner's developers.

## Manage users

### Add a person

**In the workbench.** Sign in as an admin at <http://127.0.0.1:28083>, open **Administration** in the sidebar, then **People**. Choose **Member** or **Admin** under **Invite as**, press **Create an invitation link**, and send the link to the person, who sets their own password. On the same page each person has **Roles**, **Reset link** and **Remove**.

**From the command line.** `authctl add-user` creates a user directly in PostgreSQL:

```sh
docker compose exec auth-server authctl add-user \
  --username="bob@acme.example" \
  --tenant-id="ten_acme" \
  --role="member"
```

You are prompted for the password, or set `AUTHCTL_PASSWORD`.

### Sample accounts for testing roles

To create sample accounts across several tenants, so you can test different permission levels:

```sh
docker compose exec auth-server authctl samples-add
```

This creates the following accounts, which all share the password `t10-sample-password`:

| Username | Role & Scope | Password |
| :--- | :--- | :--- |
| `sample-platform` | Platform Admin (access across all tenants) | `t10-sample-password` |
| `sample-acme-admin` | Tenant Admin of `Sample Acme` (`ten_sample-acme`) | `t10-sample-password` |
| `sample-globex-admin` | Tenant Admin of `Sample Globex` (`ten_sample-globex`) | `t10-sample-password` |
| `sample-member` | Regular Member in `Sample Acme` (no admin rights) | `t10-sample-password` |
| `sample-multi` | Member of both `Sample Acme` and `Sample Globex` | `t10-sample-password` |

To remove them when you're finished:

```sh
docker compose exec auth-server authctl samples-remove
```

### Sign in from a script

To mint an OAuth2 bearer token directly, for scripts, tests or command-line tools:

```sh
curl -fsS http://127.0.0.1:28081/v1/token \
  -d grant_type=password \
  -d client_id=t10-mac-client \
  -d username=felix@acme.example \
  -d password=change-me-enterprise-admin \
  -d tenant=ten_acme
```

---

## Check it without a model key

`check.sh` starts a separate copy with a scripted model, sends one turn and one tool call, checks that no identity header reached the model, and removes that copy. `./check.sh scripted/t10.gateway.yaml` does the same for any config, rendered with `./t10`, through `ai-gateway-agent`. `DEV=1 ./check.sh` builds the light stack from sibling checkouts instead. Stop your own stack first if it is running, because both use the same ports:

```sh
docker compose stop
./check.sh
docker compose up -d
```

## Troubleshooting

| Symptom | Cause |
| --- | --- |
| `copy .env.example to .env and set it` | `.env` is missing, or a value in it is empty |
| Sign-in fails with a redirect error | Open `http://127.0.0.1:28083`, not `localhost` |
| `port is already allocated` | Something else holds one of the ports. For `check.sh`, stop your own stack first |
| The reply never arrives | Check `docker compose logs agent-pi` for an error from your provider |
| The agent says it did something, but no row appears | The model didn't call a tool. Try a stronger model |
| `402` from OpenRouter | Too little credit for the model's longest reply. Add credit or use a cheaper model |
| A voice message fails at once, and the workbench logs `404` for `/api/agents/…/voice` | The workbench's `AGENT_URLS` names a harness. In `compose.all.yml` every entry must be `ai-gateway-agent` |
| A voice message fails, though the workbench logs `200` for `/api/agents/…/voice` | `DASHSCOPE_API_KEY` is missing from `.env`, or its account can't pay for speech |
| A call connects, but the agent can't hear you or stays silent | The voice worker's speech key is wrong: `logs t10-livekit-agent` shows `401`. See [Voice](#voice-full-stack) |
| A live-call reply skips a sentence, with `tts failed … context deadline exceeded` | The speech provider is slow. Raise `TTS_TIMEOUT_MS` |

## Working on the services

To build from your own checkouts, put them beside this folder, using the repo names as folder names:

```sh
docker compose -f compose.yml -f compose.dev.yml up -d --build --wait
```

## Contact

Questions, feedback, a guided demo or commercial enquiries: [hi@tacten.ai](mailto:hi@tacten.ai).

## License

Apache License 2.0. See [LICENSE](LICENSE).
