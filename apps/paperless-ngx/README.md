# Paperless-ngx

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/paperless-ngx)

A document management system. You drop scans and PDFs into a folder or upload them, it runs OCR, and you can search, tag and file everything from the web UI.

- Upstream project: https://github.com/paperless-ngx/paperless-ngx
- Paperless-ngx setup docs: https://docs.paperless-ngx.com/setup/
- NodeRings app page: https://noderings.com/product/compute-instance/paperless-ngx

## Suggested server size

2 vCPU, 2 GB RAM, 20 GB disk (more for the documents themselves). These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 8000 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/paperless-ngx
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Paperless-ngx, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The admin account is created on the first start from PAPERLESS_ADMIN_USER and PAPERLESS_ADMIN_PASSWORD.
- Files you put in ./consume are imported automatically. If you use a domain name, change PAPERLESS_URL to match it.
