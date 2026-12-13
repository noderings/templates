# BookStack

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/bookstack)

A wiki for teams, organised as shelves, books, chapters and pages. It has a WYSIWYG editor, a Markdown editor, search and role-based permissions.

- Upstream project: https://github.com/BookStackApp/BookStack
- LinuxServer.io BookStack image docs: https://docs.linuxserver.io/images/docker-bookstack/
- NodeRings app page: https://noderings.com/product/compute-instance/bookstack

## Suggested server size

1 vCPU, 2 GB RAM, 10 GB disk. These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 6875 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/bookstack
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for BookStack, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- Log in with admin@admin.com and the password "password", then change both straight away.
- APP_URL has to match the address you use in the browser. If you move to a domain name later, change it here.
- The first start takes a minute while the database is set up.
