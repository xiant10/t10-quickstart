# The targets every t10 sub project has (the workspace's proposals/dev-loop.md).
# This repo has no CI of its own; make ci is what a change needs before it's pushed.
# make test starts whole stacks from the pinned images, on the ports yours uses:
# stop yours first.
#
# compose.yml and compose.all.yml are rendered from t10.light.yaml and
# t10.all.yaml by ./t10, which runs the t10-deploy version in .t10-deploy-version,
# downloaded on first use (T10_DEPLOY_IMAGE or T10_DEPLOY_BIN for another).
# Edit the configs, then make render. fresh also proves ./t10 works with only
# Docker on the machine: no Go, and no t10-deploy image.

.PHONY: lint render fresh test ci

# Every Compose file still parses, the way the README and check.sh use it.
lint:
	docker compose -f compose.yml config -q
	docker compose -f compose.yml -f compose.dev.yml config -q
	docker compose -f compose.yml -f scripted/compose.yml config -q
	docker compose -f compose.all.yml config -q

render:
	./t10 render t10.light.yaml --out . --file compose.yml
	./t10 render t10.all.yaml --out . --file compose.all.yml

# The committed Compose files are what the configs render.
fresh:
	./t10 render t10.light.yaml --out . --file compose.yml --check
	./t10 render t10.all.yaml --out . --file compose.all.yml --check
	./t10 plan t10.example.yaml >/dev/null

# The light stack, then a stack through the gateway, each with a scripted model.
test:
	./check.sh
	./check.sh scripted/t10.gateway.yaml

ci: lint fresh test
