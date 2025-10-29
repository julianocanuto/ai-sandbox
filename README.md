# Claude Code Container Testbed

Run and test AI tooling fully inside a Docker container — no local installs required. This repo builds an Ubuntu-based image with Node.js, Python, Git, build tools, and the Claude Code CLI preinstalled, and mounts a host folder (`./cyberdeck`) for your working files.

## Contents

- `docker-compose.yml` — Defines service `claude-code-lab`, mounts `./cyberdeck` to `/opt/cyberdeck`, and opens an interactive shell.
- `Dockerfile` — Ubuntu base; installs Python, Git, build tools, Node/npm; installs `@anthropic-ai/claude-code` globally; sets `WORKDIR /opt/cyberdeck`.
- `instructions.txt` — Minimal command sequence for build/up/exec.

## Prerequisites

- Docker with Compose v2 (Docker Desktop on Windows/macOS, or Docker Engine + Compose plugin on Linux).
- ~2–3 GB free disk space.
- A `cyberdeck` folder in the repo root (created automatically on first run if your Docker/OS creates bind targets; otherwise create it manually).

## Quick Start

Using modern Compose syntax (`docker compose ...`):

1. Build the image:
   ```sh
   docker compose build
   ```
2. Start the container (detached):
   ```sh
   docker compose up -d
   ```
3. Enter the running container shell:
   ```sh
   docker compose exec claude-code-lab bash
   ```
4. Launch Claude Code inside the container:
   ```sh
   claude
   ```

Legacy commands using `docker-compose` also work (see `instructions.txt`).

## Workflow

- Edit files on your host in `./cyberdeck` with your IDE.
- Inside the container, your workspace is `/opt/cyberdeck` (bind-mounted from `./cyberdeck`).
- Use the Claude Code CLI and other tools from the container for a consistent, isolated environment.

Common operations:

- Stop the service:
  ```sh
  docker compose stop
  ```
- Remove container and network:
  ```sh
  docker compose down
  ```

## Customization

- System packages: add to the `apt-get install -y` block in the `Dockerfile`.
- Global npm tools: add to the `npm install -g ...` line(s).
- Rebuild after changes:
  ```sh
  docker compose build --no-cache
  ```

## Troubleshooting

- Windows + WSL2: Use Docker Desktop with the WSL backend; keep the repo on a fast local filesystem (e.g., under `C:\Users\...`).
- Permissions/ownership: Files created in `./cyberdeck` reflect the container user (root by default). If needed, adjust with `chown` locally or extend the Dockerfile to create a matching user.
- Proxies/firewalls: If behind a corporate proxy, configure `APT` and `npm` proxy settings in the Dockerfile or via Compose `environment` entries.
- Stale builds: If changes aren’t taking effect, rebuild with `--no-cache`.

## Notes

- Service name: `claude-code-lab` (container name `claude-code-testbed`).
- Workdir: `/opt/cyberdeck` (mapped from `./cyberdeck`).
- Entry shell: The service starts with `/bin/bash` to let you run tools interactively.

## Reference

Equivalent legacy commands (Compose v1):

```sh
docker-compose build
docker-compose up -d
docker-compose exec claude-code-lab bash
claude
```

That’s it — you can now test AI tooling inside an isolated container without installing it locally.

