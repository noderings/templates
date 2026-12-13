# linkding

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/linkding)

A bookmark manager that stays out of your way. It supports tags, full-text search, archiving of pages, a browser extension and a REST API.

- Upstream project: https://github.com/sissbruecker/linkding
- linkding installation docs: https://linkding.link/installation/
- NodeRings app page: https://noderings.com/product/compute-instance/linkding

## Suggested server size

1 vCPU, 512 MB RAM, 5 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 9090 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/linkding
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for linkding, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The superuser is created on the first start from the two LD_SUPERUSER variables.
- All bookmarks live in a SQLite file in the data volume. Back that volume up.
