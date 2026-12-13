# n8n

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/n8n)

A workflow automation tool with a visual editor. You connect apps and APIs with nodes, run flows on a schedule or from webhooks, and can still drop into code when a node is not enough.

- Upstream project: https://github.com/n8n-io/n8n
- n8n Docker install docs: https://docs.n8n.io/hosting/installation/docker/
- NodeRings app page: https://noderings.com/product/compute-instance/n8n

## Suggested server size

1 vCPU, 2 GB RAM, 20 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 5678 (web UI and webhooks)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/n8n
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for n8n, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- On the first visit n8n asks you to create the owner account.
- n8n creates its encryption key inside the data volume on first start. Back the volume up, because without the key the saved credentials cannot be decrypted.
- Put a reverse proxy with HTTPS in front before you use webhooks from the public internet.
