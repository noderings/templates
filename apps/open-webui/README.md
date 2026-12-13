# Open WebUI

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/open-webui)

A self-hosted chat interface for language models. This template pairs it with Ollama so you can pull a model and chat with it on your own server. It can also talk to any OpenAI-compatible API.

- Upstream project: https://github.com/open-webui/open-webui
- Open WebUI docs: https://docs.openwebui.com/getting-started/
- NodeRings app page: https://noderings.com/product/compute-instance/open-webui

## Suggested server size

4 vCPU, 8 GB RAM, 40 GB disk (CPU only, small models). These are rough numbers for a small, single-user or small-team setup. Bigger data or more users need more.

## Ports

- 3000 (web UI, mapped to 8080 in the container)

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/open-webui
cp .env.example .env
# edit .env: set the passwords and keys
docker compose up -d
```

The button above opens the NodeRings deploy page for Open WebUI, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- The first account you register becomes the admin.
- After the stack is up, pull a model: docker compose exec ollama ollama pull llama3.2:1b
- Without a GPU, stick to small models (1B to 4B parameters). Anything bigger will be slow on a normal VPS.
