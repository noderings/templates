# ntfy

[![Deploy on NodeRings](https://noderings.com/badges/deploy-on-noderings.svg)](https://noderings.com/deploy/ntfy)

The cloud-init that NodeRings uses to install ntfy is in [`cloud-init.yaml`](cloud-init.yaml). It is the template as stored in the NodeRings backend, so it still has the `{{ ... }}` and `{% ... %}` placeholders that get filled in with the server's hostname, SSH keys and IP when a server is created.

ntfy is a simple HTTP-based pub/sub notification service. You send a message to a topic with a plain HTTP request, and the phone app, the web app or a script subscribed to that topic gets it as a push notification.

- Upstream project: https://github.com/binwiederhier/ntfy
- ntfy Docker install docs: https://docs.ntfy.sh/install/
- NodeRings app page: https://noderings.com/product/compute-instance/ntfy

## Suggested server size

1 vCPU, 1 GB RAM, 20 GB disk. These are rough numbers for a small, single-user or small-team setup. More topics, more subscribers or stored attachments need more.

## Ports

- 80 (web UI and API)

## Cloud-init

[`cloud-init.yaml`](cloud-init.yaml) is what a NodeRings ntfy server runs on first boot. It installs Docker from Docker's apt repo, writes `/opt/noderings/ntfy/docker-compose.yml`, generates a random admin password, starts ntfy on port 80 with `NTFY_AUTH_DEFAULT_ACCESS=deny-all` and login required, creates the `admin` user, checks that anonymous publishing gets a 403, and writes the admin login to `/root/.noderings_password`. A systemd unit starts the stack again after a reboot.

The `docker-compose.yml` in this folder is a separate, plain Docker Compose setup for running ntfy yourself. It uses the same ntfy settings (passed as `environment` instead of an `env_file`), but it does not create the admin user for you (see Notes).

## Run it yourself

You need a server with Docker and the Docker Compose plugin.

```sh
git clone https://github.com/noderings/templates.git
cd templates/apps/ntfy
cp .env.example .env
# edit .env: set NTFY_BASE_URL to your server's URL
docker compose up -d
```

The button above opens the NodeRings deploy page for ntfy, where you pick a region, a provider and a plan. The files in this folder are a separate, plain Docker Compose setup that works on any server with Docker.

## Notes

- With `deny-all`, nobody can publish or subscribe until you add a user or grant access. Create an admin user with:

  ```sh
  docker compose exec ntfy ntfy user add --role=admin admin
  ```

- There is no default account.
- This setup serves plain HTTP. Put a reverse proxy with HTTPS in front before you expose it to the internet, and set `NTFY_BASE_URL` to the https URL.
