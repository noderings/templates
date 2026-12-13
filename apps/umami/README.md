# Umami

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/umami)

A simple, privacy-friendly web analytics tool. It does not use cookies and gives you page views, referrers, events and a clean dashboard.

- Upstream project: https://github.com/umami-software/umami
- Umami install docs: https://umami.is/docs/install
- NodeRings app page: https://noderings.com/product/compute-instance/umami

## Suggested server size

1 vCPU, 1 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 3000 (web UI and tracking script)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/umami
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Umami, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The default login is admin with the password umami. Change it right after the first login.
- Add your site in the UI, then paste the tracking script it gives you into your site's head.
