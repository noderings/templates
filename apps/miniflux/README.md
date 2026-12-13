# Miniflux

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/miniflux)

A minimalist RSS and Atom feed reader. It is fast, has no fancy extras, and ships as a single Go binary with a PostgreSQL database behind it.

- Upstream project: https://github.com/miniflux/v2
- Miniflux Docker docs: https://miniflux.app/docs/docker.html
- NodeRings app page: https://noderings.com/product/compute-instance/miniflux

## Suggested server size

1 vCPU, 1 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 8080 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/miniflux
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Miniflux, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The admin user is created on the first start. CREATE_ADMIN only does something when the user does not exist yet, so it is safe to leave in.
- The admin password needs at least 6 characters.
