# Uptime Kuma

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/uptime-kuma)

A self-hosted monitoring tool. It checks HTTP, TCP, ping and a few other things on a schedule and sends alerts to Telegram, email, Slack and many other places. It also serves public status pages.

- Upstream project: https://github.com/louislam/uptime-kuma
- Uptime Kuma wiki: https://github.com/louislam/uptime-kuma/wiki
- NodeRings app page: https://noderings.com/product/compute-instance/uptime-kuma

## Suggested server size

1 vCPU, 1 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 3001 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/uptime-kuma
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Uptime Kuma, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The first visit to the web UI asks you to create the admin account.
- Do not put the data volume on a network filesystem. Uptime Kuma uses SQLite and it does not like NFS.
