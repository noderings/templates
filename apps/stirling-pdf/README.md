# Stirling PDF

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/stirling-pdf)

A web tool for working with PDFs. Merge, split, rotate, compress, convert, add OCR, sign and redact, all from the browser and without sending files to a third party.

- Upstream project: https://github.com/Stirling-Tools/Stirling-PDF
- Stirling PDF docs: https://docs.stirlingpdf.com/
- NodeRings app page: https://noderings.com/product/compute-instance/stirling-pdf

## Suggested server size

2 vCPU, 2 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 8080 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/stirling-pdf
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Stirling PDF, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- This setup has no login. Anyone who can reach the port can use it, so keep it behind a firewall, a VPN or a reverse proxy with authentication.
- Files are processed in the container and are not kept after the request is done.
