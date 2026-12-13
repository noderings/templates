# App name

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/<slug>)

One or two sentences: what the app is and what people use it for.

- Upstream project: <link to the project>
- Docs: <link to the official install docs>
- NodeRings app page: https://noderings.com/product/compute-instance/<slug>

## Suggested server size

For example: 1 vCPU, 1 GB RAM, 10 GB disk. Say what this is based on.

## Ports

- 8080 (web UI)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/<slug>
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for this app, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- First login details, if the app has a default account.
- Anything to do before exposing it to the internet.
