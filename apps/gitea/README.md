# Gitea

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/gitea)

A lightweight self-hosted Git service. It has repositories, pull requests, issues, a package registry and built-in CI (Gitea Actions), and it runs on very little memory.

- Upstream project: https://github.com/go-gitea/gitea
- Gitea Docker docs: https://docs.gitea.com/installation/install-with-docker
- NodeRings app page: https://noderings.com/product/compute-instance/gitea

## Suggested server size

1 vCPU, 1 GB RAM, 20 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 3000 (web UI)
- 2222 (Git over SSH)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/gitea
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Gitea, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The first visit shows the install page. Check the values, create the admin account there, and you are done.
- This uses SQLite, which is fine for a small team. For a bigger instance, switch to PostgreSQL as described in the upstream docs.
- SSH is published on port 2222 so it does not clash with the server's own SSH. If you change GITEA_SSH_PORT in .env, the clone URLs shown in Gitea follow it.
