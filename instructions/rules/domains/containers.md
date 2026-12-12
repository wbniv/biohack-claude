---
paths:
  - "**/Dockerfile"
  - "**/Dockerfile.*"
  - "**/*.Dockerfile"
  - "**/docker-compose*.yml"
  - "**/docker-compose*.yaml"
  - "**/compose*.yml"
  - "**/compose*.yaml"
---
# Domain: containers

Docker images and long-running containers. Loaded when a Dockerfile or compose file under the working directory is read or written; for `docker build`, `docker run` and `docker compose up` the `convention-pointer.sh` hook names this file.

**Every Docker image and long-running container is listed in [`python-tui-lib/docs/container-registry.md`](../../../../../python-tui-lib/docs/container-registry.md).** Add an entry, pointing at its tracked Dockerfile or compose file, in the same commit that creates the image. Label containers with `org.wbniv.project`/`purpose`/`source` so `docker ps` traces back to an entry. Record a container in the registry's removal log, with how to recreate its work, before removing it (Will, 2026‑11‑12: "is there a central repository/catalogue/listing of these containers? there needs to be").
