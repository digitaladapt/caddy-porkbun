# AGENTS.md — caddy-porkbun

This repo builds the **`digitaladapt/caddy-porkbun`** image: the official
`caddy` image with two extra modules compiled in — nothing else.

## Rules

- **No secrets in this repo or image.** The Caddyfile, Porkbun API keys and
  site configs live in the deployment repo (`docker/caddy`). This repo has no
  config files at all.
- **Image tags mirror official Caddy versions** (`v2.11.9` → `:2.11.9` and
  `:latest`). Do not invent version numbers; tag only after upstream Caddy has
  released that version.
- **The module list is the contract**:
  - `github.com/caddyserver/replace-response`
  - `github.com/caddy-dns/porkbun`
  If you add/remove a module, note it in the PR and in the commit message; the
  deployed Caddyfile depends on them (Porkbun DNS-01 for wildcard certs).
  Pin module versions (`--with path@vX.Y.Z`) when a bump needs to be
  reproducible — otherwise xcaddy pulls the latest at build time.

## Releasing a new Caddy version

1. Upstream cuts `vX.Y.Z` (https://github.com/caddyserver/caddy/releases).
2. Tag this repo with the matching `vX.Y.Z` and push the tag.
3. CI (`.gitea/workflows/docker.yaml`, shared `private/ci` bake workflow) builds
   `linux/amd64` + `linux/arm64` and pushes
   `digitaladapt/caddy-porkbun:X.Y.Z` + `:latest`.
4. Resolve the digest and open the pin PR in `docker/caddy` (manage-updates
   flow): `image: digitaladapt/caddy-porkbun:X.Y.Z@sha256:…`.
5. After merge, deploy; confirm Caddy boots and TLS/DNS-01 works.
6. There is no `update-caddy-binary.sh` any more, and `docker/caddy` no longer
   mounts a compiled binary — the image provides `/usr/bin/caddy`.

## Local build

```bash
docker buildx bake --print
docker buildx bake --set CADDY_VERSION=2.11.9 --set PLATFORMS=linux/amd64
# or directly:
docker build --build-arg CADDY_VERSION=2.11.9 -t digitaladapt/caddy-porkbun:test .
```

## What NOT to put here

Host env files, `Caddyfile`, `Caddyfile.new`, cert stores (`data/`), any
`PORKBUN_*`/API tokens. The image is public.
