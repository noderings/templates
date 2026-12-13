# Mealie

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/mealie)

A recipe manager and meal planner. You can import recipes from a URL, build weekly meal plans, make shopping lists and share a recipe collection with the family.

- Upstream project: https://github.com/mealie-recipes/mealie
- Mealie install docs: https://docs.mealie.io/documentation/getting-started/installation/sqlite/
- NodeRings app page: https://noderings.com/product/compute-instance/mealie

## Suggested server size

1 vCPU, 1 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 9925 (web UI, mapped to 9000 in the container)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/mealie
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Mealie, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The default login is changeme@example.com with the password MyPassword. Change both after you sign in.
- Mealie runs fine on 1 GB of RAM when MAX_WORKERS and WEB_CONCURRENCY are 1, as they are here.
