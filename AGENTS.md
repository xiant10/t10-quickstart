# AGENTS.md

For coding agents working in this repo. The lightweight profile, published: auth-server, agent-pi, t10-collab and workbench in Compose (`compose.yml`), from images pinned by commit; `compose.all.yml` runs every component but workspaces the same way. Both are rendered by t10-deploy, which `./t10` finds at the version in `.t10-deploy-version` and runs, from `t10.light.yaml` and `t10.all.yaml`.

## Build and test

```bash
make lint                 # every Compose file parses
make render               # compose.yml, compose.all.yml and config/ from t10.light.yaml and t10.all.yaml
make fresh                # they're what the configs render; T10_DEPLOY_IMAGE or T10_DEPLOY_BIN runs another renderer
make test                 # ./check.sh on light and through the gateway, against the pinned images; stop your own stack first
make ci                   # what a change needs before it's pushed
make light-smoke          # from the workspace: against the checkouts beside it
```

## Read first

- `README.md`

## Rules

- Everything here is public: only public images and placeholder secrets.
- Never edit `compose.yml`, `compose.all.yml` or `config/` by hand: they're rendered (`make render`), and `make fresh` fails on a hand edit. Change the configs, or the module files in t10-deploy.
- Pins live in t10-deploy's `releases/` (its `docs/releases.md`). Move them there, point `release:` in `t10.light.yaml`, `t10.all.yaml`, `t10.example.yaml` and `scripted/t10.gateway.yaml` at the new release and `.t10-deploy-version` at a t10-deploy tool tag that has the commands and settings the configs use (the workspace's `make check` fails when repos disagree), `make render`, run `make ci` and bring `compose.all.yml` up, then tag the commit with the release's name.
- A route change updates `docs/api.md` (and `docs/openapi.yaml` where there is one) in the same change.
- Every doc under `docs/` starts with front matter: `title`, `audience` (consumer, contributor or operator), `kind` (guide, reference, design or record), `status` and `summary`. Plans, reviews and validation logs go in `docs/records/`. The workspace's `make check` (`scripts/check-docs.py`) holds this and checks relative links.
- This repo is its own project inside the t10 workspace: it builds with nothing from the workspace. The workspace's `ARCHITECTURE.md` is the high-level design, and wins where they disagree.
- This repo is public: check what you add before it's pushed.
