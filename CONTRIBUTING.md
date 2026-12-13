# Contributing

Thanks for wanting to add a template. This is how it works.

## What fits here

- A self-hosted app that is open source, or at least has an official Docker image.
- A setup that starts with `docker compose up -d` and a filled-in `.env`.
- Based on the app's official docs. Link the docs in the README.

Please skip apps that only make sense on a specific cloud, and anything that needs paid licences to run.

## Add a template

1. Copy `_template` to `apps/<slug>`. The slug should match the app's slug on NodeRings, which is the last part of its app page URL: `https://noderings.com/product/compute-instance/<slug>`.
2. Fill in the README: what the app is, the suggested server size, the ports, and any first-login details.
3. Replace the Deploy button's `<slug>` with the real slug. The deploy URL has the form `https://noderings.com/deploy/<slug>`. Open both URLs in a browser first. If the app is not on NodeRings yet, you can still send the template, just leave the button out and say so in the PR.
4. Write `docker-compose.yml` and `.env.example`.
5. Add the app to the table in the root README.
6. Run the checks (below) and open a pull request.

## Rules for the compose file

- No `version:` key, no `container_name` clashes with other templates in the same folder.
- Pin a major version tag where upstream publishes one. `latest` is fine if upstream only has that or recommends it.
- No real passwords or keys. Required secrets use `${VAR:?message}` so compose stops with a clear error when one is missing, and `.env.example` has a `change-me` placeholder for each.
- Use named volumes unless you need to edit the files by hand.
- Keep it small. One app, plus the database or cache it needs.

## Rules for text

- Plain and practical. Say what the app does and what to watch out for.
- Link to the app's own project and docs. Do not link to hosting companies or other services that are not part of the stack.

## Run the checks

The CI runs the same script:

```sh
pip install yamllint
yamllint .
./scripts/check-templates.sh
```

The script needs Docker with the Compose plugin. It checks that every app folder has the required files, that the README has the right deploy and app page links, that the app is in the root table, and that `docker compose config` accepts the file with `.env.example` as its environment.

CI cannot start the containers, so please run `docker compose up -d` yourself and say in the PR that it worked.
