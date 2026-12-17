# NodeRings templates

Ready-to-run Docker Compose setups for popular self-hosted apps, each with a short README and a Deploy on NodeRings button.

[NodeRings](https://noderings.com) is a marketplace for VPS providers, founded in 2025. You compare plans from different providers, pick a region and deploy an app on the server you choose. NodeRings is not a hosting company itself.

This repo is for people who want to see what an app needs before they pick a server, or who just want a working `docker-compose.yml` to start from. Everything here is MIT licensed, so copy what you need.

## Templates

| App | Suggested minimum | Deploy |
| --- | --- | --- |
| [Uptime Kuma](apps/uptime-kuma) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/uptime-kuma) |
| [Vaultwarden](apps/vaultwarden) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/vaultwarden) |
| [n8n](apps/n8n) | 1 vCPU, 2 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/n8n) |
| [Paperless-ngx](apps/paperless-ngx) | 2 vCPU, 2 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/paperless-ngx) |
| [BookStack](apps/bookstack) | 1 vCPU, 2 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/bookstack) |
| [Umami](apps/umami) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/umami) |
| [Miniflux](apps/miniflux) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/miniflux) |
| [linkding](apps/linkding) | 1 vCPU, 512 MB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/linkding) |
| [Gitea](apps/gitea) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/gitea) |
| [ntfy](apps/ntfy) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/ntfy) |
| [Memos](apps/memos) | 1 vCPU, 512 MB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/memos) |
| [Mealie](apps/mealie) | 1 vCPU, 1 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/mealie) |
| [Stirling PDF](apps/stirling-pdf) | 2 vCPU, 2 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/stirling-pdf) |
| [Open WebUI](apps/open-webui) | 4 vCPU, 8 GB RAM | [![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/open-webui) |

The size column is a rough starting point for a small setup, not a hard requirement.

## How to use a template

1. Pick an app folder under [`apps/`](apps).
2. Copy `.env.example` to `.env` and set the passwords and keys.
3. Run `docker compose up -d`.

Each folder's README lists the ports, the default login if the app has one, and anything you should know before you expose it to the internet.

If you would rather not set up the server yourself, the Deploy on NodeRings button opens the deploy page for that app on [noderings.com](https://noderings.com). You choose a region, a provider and a plan there. The full app list is at https://noderings.com/product/compute-instance/apps.

## Add your own

New templates are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) explains the folder layout and what the CI checks. Start from the [`_template`](_template) folder.

## License

[MIT](LICENSE). Made by the NodeRings team.
