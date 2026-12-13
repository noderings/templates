# Memos

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/memos)

A lightweight, self-hosted note-taking tool. It works like a private timeline of short Markdown notes with tags, attachments and an API.

- Upstream project: https://github.com/usememos/memos
- Memos docs: https://www.usememos.com/docs
- NodeRings app page: https://noderings.com/product/compute-instance/memos

## Suggested server size

1 vCPU, 512 MB RAM, 5 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 5230 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/memos
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Memos, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The first account you create becomes the host (admin) account.
- Data is stored in a SQLite database in the volume.
