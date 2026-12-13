# Vaultwarden

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/vaultwarden)

A small, Bitwarden-compatible password manager server written in Rust. The official Bitwarden apps and browser extensions work with it.

- Upstream project: https://github.com/dani-garcia/vaultwarden
- Vaultwarden wiki: https://github.com/dani-garcia/vaultwarden/wiki
- NodeRings app page: https://noderings.com/product/compute-instance/vaultwarden

## Suggested server size

1 vCPU, 1 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 80 and 443 (Caddy, HTTPS)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/vaultwarden
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Vaultwarden, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The Bitwarden clients and the web vault need HTTPS, so this template ships a Caddy container. Point an A record for your domain at the server before you start it, otherwise Caddy cannot get a certificate.
- Set SIGNUPS_ALLOWED=false once your own account exists.
